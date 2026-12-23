import 'package:ads_mah_mobile/app/core/network/mock/mock_database.dart';
import 'package:ads_mah_mobile/app/core/network/mock/mock_graphql_link.dart';
import 'package:ads_mah_mobile/app/features/ads/domain/entities/ad.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/features/chat/domain/entities/chat.dart';
import 'package:ads_mah_mobile/app/features/users/domain/entities/user_info.dart';
import 'package:ads_mah_mobile/app/graph_ql/ads/graph_ql_ads_queries.dart';
import 'package:ads_mah_mobile/app/graph_ql/categories/graph_ql_categories_queries.dart';
import 'package:ads_mah_mobile/app/graph_ql/chat/graph_ql_chat_mutations.dart';
import 'package:ads_mah_mobile/app/graph_ql/chat/graph_ql_chat_queries.dart';
import 'package:ads_mah_mobile/app/graph_ql/locations/graph_ql_locations_queries.dart';
import 'package:ads_mah_mobile/app/graph_ql/notifications/graph_ql_notifications_queries.dart';
import 'package:ads_mah_mobile/app/graph_ql/users/graph_ql_users_queries.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:graphql/client.dart';

void main() {
  late MockGraphQLLink link;

  setUp(() {
    MockDatabase.reset();
    MockDatabase.instance.loggedInUserId = MockDatabase.currentUserId;
    link = MockGraphQLLink(latency: Duration.zero);
  });

  Map<String, dynamic> run(String query, [Map<String, dynamic> variables = const {}]) {
    final response = link.execute(document: gql(query), variables: variables);
    expect(response.errors, isNull);
    return response.data!;
  }

  test('homeAds returns grouped lists that parse into Ads', () {
    final data = run(GraphQLAdsQueries.homeAds(allFields: true));
    final groups = (data['homeAds'] as List).cast<List>();
    expect(groups.length, greaterThan(4));
    final ads = groups.expand((g) => g).map((m) => Ad.fromJson(m as Map<String, dynamic>)).toList();
    expect(ads, isNotEmpty);
    expect(ads.every((a) => a.title != null && a.category?.title != null), isTrue);
    expect(ads.any((a) => (a.boosts?.isNotEmpty ?? false)), isTrue);
  });

  test('ad details include owner, specs and relevant ads', () {
    final data = run(GraphQLAdsQueries.ad(allFields: true), {'id': 1});
    final ad = Ad.fromJson((data['ad'] as List).first as Map<String, dynamic>);
    expect(ad.user?.username, isNotEmpty);
    expect(ad.specs, isNotEmpty);
    expect(ad.relevantAds, isNotEmpty);
    expect(ad.images!.first.uri, startsWith('cover:'));
  });

  test('filteredAds pages, filters by category and searches by title', () {
    final all = run(GraphQLAdsQueries.filteredAds(allFields: true), {'offset': 0})['filteredAds'] as Map;
    expect(int.parse(all['totalCount'] as String), greaterThan(8));
    expect((all['ads'] as List).length, 8);

    final cars = run(GraphQLAdsQueries.filteredAds(allFields: true), {'offset': 0, 'categoryId': 1})['filteredAds'] as Map;
    final carAds = (cars['ads'] as List).map((m) => Ad.fromJson(m as Map<String, dynamic>));
    expect(carAds, isNotEmpty);

    final search = run(GraphQLAdsQueries.filteredAds(allFields: true), {'offset': 0, 'title': 'آيفون'})['filteredAds'] as Map;
    expect((search['ads'] as List).length, greaterThanOrEqualTo(1));
  });

  test('favorites, my ads (all statuses) and user profile', () {
    final favorites = run(GraphQLAdsQueries.favoritedAds(allFields: true), {'userId': 1})['favoritedAds'] as List;
    expect(favorites, isNotEmpty);
    expect(favorites.map((m) => Ad.fromJson(m as Map<String, dynamic>)).every((a) => a.isFavorited == true), isTrue);

    final mine = run(GraphQLAdsQueries.ads(allFields: true, userIdParameter: true), {'userId': 1})['ads'] as List;
    final statuses = mine.map((m) => Ad.fromJson(m as Map<String, dynamic>).status?.key).toSet();
    expect(statuses, containsAll(['published', 'paused', 'draft']));

    final user = UserInfo.fromJson(run(GraphQLUsersQueries.user(allFields: true, allParameters: true), {'id': 3})['user'] as Map<String, dynamic>);
    expect(user.postedAds, isNotEmpty);
    expect(user.reviews, isNotEmpty);
  });

  test('categories tree with specs parses', () {
    final data = run(GraphQLCategoriesQueries.categories(allFields: true, allParameters: true), {'enabled': true});
    final categories = (data['categories'] as List).map((m) => Category.fromJson(m as Map<String, dynamic>)).toList();
    expect(categories.length, 8);
    expect(categories.first.children, isNotEmpty);
    expect(categories.first.children!.first.specs, isNotEmpty);
  });

  test('governorates and announcements', () {
    expect((run(GraphQLLocationsQueries.fetchGovernorates())['governorates'] as List), isNotEmpty);
    expect((run(GraphQLNotificationsQueries.announcements())['announcements'] as List), isNotEmpty);
  });

  test('chats parse newest message first and sending adds a message', () {
    final data = run(GraphQLChatQueries.fetchChats, {'offset': 0});
    final chats = (data['chats'] as List).map((m) => Chat.fromGraphQL(m as Map<String, dynamic>, 1)).toList();
    expect(chats.length, greaterThanOrEqualTo(3));
    final first = chats.first;
    expect(first.lastMessage, isNotNull);

    final sent = run(GraphQLChatMutations.createChatMessage, {'chatId': first.id, 'senderId': 1, 'type': 'text', 'content': 'هل السعر نهائي؟'});
    expect((sent['createChatMessage'] as Map)['status'], 'success');
    final again = run(GraphQLChatQueries.fetchChats, {'offset': 0});
    final updated = Chat.fromGraphQL((again['chats'] as List).first as Map<String, dynamic>, 1);
    expect(updated.lastMessage?.content, 'هل السعر نهائي؟');
  });

  test('toggling a favorite flips isFavorited', () {
    run(r'mutation t($userId: Int!, $adId: Int!) { toggleAdAsFavorite(userId: $userId, adId: $adId) { status message } }', {'userId': 1, 'adId': 2});
    final ad = Ad.fromJson((run(GraphQLAdsQueries.ad(allFields: true), {'id': 2})['ad'] as List).first as Map<String, dynamic>);
    expect(ad.isFavorited, isTrue);
  });

  test('tolerant parsing: fractional ratings, string ids and unknown enums do not throw', () {
    final ad = Ad.fromJson({
      'id': '12',
      'price': 1500.0,
      'status': 'pending_review',
      'type': 'on_offer',
      'boosts': [
        {'type': 'super_new_boost'},
        {'type': 'urgent'},
      ],
      'user': {'id': '3', 'aggregateRating': 4.5, 'isOnline': true, 'postedAdCount': '7'},
      'category': {'id': '5', 'title': 'x', 'hierarchyRank': '1'},
      'images': [
        {'uri': 'a.webp'},
      ],
    });
    expect(ad.id, 12);
    expect(ad.status, isNull);
    expect(ad.boosts?.length, 1);
    expect(ad.user?.aggregateRating, 5);
    expect(ad.images!.first.uri, endsWith('/images/640x320/a.webp'));
  });
}
