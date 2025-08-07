// typedef BindingCreator<S extends Bindings> = S Function();
//
// abstract class BaseWidget<Binding extends Bindings, Controller> extends StatelessWidget {
//   final BindingCreator<Binding>? bindingCreator;
//
//   const BaseWidget({
//     super.key,
//     required this.bindingCreator,
//   });
//
//   Widget views(BuildContext context);
//
//   @override
//   @nonVirtual
//   Widget build(BuildContext context) {
//     _createBinding();
//     return views(context);
//   }
//
//   void _createBinding() {
//     Binding? binding = bindingCreator?.call();
//     binding?.dependencies();
//   }
// }
