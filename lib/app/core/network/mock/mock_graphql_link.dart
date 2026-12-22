import 'dart:async';

import 'package:gql/ast.dart';
import 'package:graphql/client.dart';

import 'app_mock_config.dart';
import 'mock_graphql_resolver.dart';

/// A GraphQL [Link] that answers every operation locally from [MockGraphQLResolver].
///
/// Results are projected onto the exact selection set of the query (missing fields become `null`),
/// so the graphql cache never reports partial data and the models parse exactly as with the real API.
class MockGraphQLLink extends Link {
  final MockGraphQLResolver resolver;
  final Duration latency;

  MockGraphQLLink({
    MockGraphQLResolver? resolver,
    this.latency = AppMockConfig.latency,
  }) : resolver = resolver ?? MockGraphQLResolver();

  @override
  Stream<Response> request(
    Request request, [
    NextLink? forward,
  ]) async* {
    if (latency > Duration.zero) {
      await Future<void>.delayed(latency);
    }
    yield execute(
      document: request.operation.document,
      operationName: request.operation.operationName,
      variables: request.variables,
    );
  }

  /// Runs an operation synchronously (also used by the REST mock for multipart GraphQL uploads).
  Response execute({
    required DocumentNode document,
    String? operationName,
    Map<String, dynamic> variables = const {},
  }) {
    final operations = document.definitions.whereType<OperationDefinitionNode>().toList();
    final operation = operations.firstWhere(
      (o) => operationName == null || o.name?.value == operationName,
      orElse: () => operations.first,
    );
    final fragments = {
      for (final f in document.definitions.whereType<FragmentDefinitionNode>()) f.name.value: f,
    };

    final data = <String, dynamic>{};
    final errors = <GraphQLError>[];
    for (final selection in _flatten(operation.selectionSet, fragments)) {
      final key = selection.alias?.value ?? selection.name.value;
      if (selection.name.value == '__typename') {
        data[key] = operation.type == OperationType.mutation ? 'Mutation' : 'Query';
        continue;
      }
      try {
        final args = {
          for (final a in selection.arguments) a.name.value: _value(a.value, variables),
        };
        final raw = resolver.resolve(
          selection.name.value,
          args,
          isMutation: operation.type == OperationType.mutation,
        );
        data[key] = _project(raw, selection.selectionSet, fragments, variables);
      } on MockGraphQLError catch (e) {
        data[key] = null;
        errors.add(
          GraphQLError(
            message: e.message,
            path: [key],
            extensions: e.category == null ? null : {'category': e.category},
          ),
        );
      }
    }

    return Response(
      data: data,
      errors: errors.isEmpty ? null : errors,
      response: {'data': data},
      context: const Context().withEntry(
        HttpLinkResponseContext(
          statusCode: 200,
          headers: {},
        ),
      ),
    );
  }

  /// Same as [execute] but returns the JSON body a real server would send.
  Map<String, dynamic> executeToJson({
    required String query,
    String? operationName,
    Map<String, dynamic> variables = const {},
  }) {
    final response = execute(
      document: gql(query),
      operationName: operationName,
      variables: variables,
    );
    return {
      'data': response.data,
      if (response.errors != null) 'errors': [for (final e in response.errors!) {'message': e.message}],
    };
  }

  Iterable<FieldNode> _flatten(
    SelectionSetNode? set,
    Map<String, FragmentDefinitionNode> fragments,
  ) sync* {
    if (set == null) return;
    for (final s in set.selections) {
      if (s is FieldNode) {
        yield s;
      } else if (s is InlineFragmentNode) {
        yield* _flatten(s.selectionSet, fragments);
      } else if (s is FragmentSpreadNode) {
        yield* _flatten(fragments[s.name.value]?.selectionSet, fragments);
      }
    }
  }

  dynamic _project(
    dynamic value,
    SelectionSetNode? set,
    Map<String, FragmentDefinitionNode> fragments,
    Map<String, dynamic> variables,
  ) {
    if (value == null) return null;
    if (value is List) {
      return [for (final item in value) _project(item, set, fragments, variables)];
    }
    if (set == null) {
      // Leaf: never leak a nested object into a scalar field.
      if (value is Map) return null;
      if (value is DateTime) return value.toIso8601String();
      return value;
    }
    if (value is! Map) return null;
    final result = <String, dynamic>{};
    for (final field in _flatten(set, fragments)) {
      final key = field.alias?.value ?? field.name.value;
      if (field.name.value == '__typename') {
        result[key] = value['__typename'];
        continue;
      }
      result[key] = _project(value[field.name.value], field.selectionSet, fragments, variables);
    }
    return result;
  }

  dynamic _value(
    ValueNode node,
    Map<String, dynamic> variables,
  ) {
    return switch (node) {
      VariableNode() => variables[node.name.value],
      IntValueNode() => int.tryParse(node.value),
      FloatValueNode() => double.tryParse(node.value),
      StringValueNode() => node.value,
      BooleanValueNode() => node.value,
      NullValueNode() => null,
      EnumValueNode() => node.name.value,
      ListValueNode() => [for (final v in node.values) _value(v, variables)],
      ObjectValueNode() => {for (final f in node.fields) f.name.value: _value(f.value, variables)},
      _ => null,
    };
  }
}
