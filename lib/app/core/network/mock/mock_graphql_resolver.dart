import 'dart:convert';

import 'app_mock_config.dart';
import 'mock_database.dart';
import 'mock_realtime_bus.dart';

class MockGraphQLError implements Exception {
  final String message;
  final String? category;

  const MockGraphQLError(
    this.message, {
    this.category,
  });

  @override
  String toString() => message;
}

/// Resolves root GraphQL fields of the talabakhon API against [MockDatabase].
///
/// Returns full objects; the link projects them onto the query selection set.
class MockGraphQLResolver {
  final MockDatabase db;

  MockGraphQLResolver({
    MockDatabase? db,
  }) : db = db ?? MockDatabase.instance;

  static const _ok = {'status': 'success', 'message': 'تمت العملية بنجاح'};

  int? _int(dynamic v) => v is int ? v : (v is num ? v.toInt() : int.tryParse(v?.toString() ?? ''));

  int get _viewer => db.viewerId ?? MockDatabase.currentUserId;

  dynamic resolve(
    String field,
    Map<String, dynamic> args, {
    required bool isMutation,
  }) {
    switch (field) {
      ///region Ads
      case 'homeAds':
        return db.homeAds();
      case 'ads':
        final status = args['status']?.toString();
        final categoryId = _int(args['categoryId']);
        final userId = _int(args['userId']);
        return db.ads.values
            .where((a) {
              if (userId != null && a['userId'] != userId) return false;
              if (userId == null && a['status'] != 'published') return false;
              if (status != null && a['status'] != status) return false;
              if (categoryId != null && !_inCategory(a, categoryId)) return false;
              return true;
            })
            .map((a) => db.adView(a['id'] as int, deep: false))
            .toList()
          ..sort((a, b) => (b['publishedAt'] as String).compareTo(a['publishedAt'] as String));
      case 'ad':
        final id = _int(args['id']);
        if (id == null || !db.ads.containsKey(id)) {
          throw const MockGraphQLError('الإعلان غير موجود');
        }
        // The real API returns `ad` as a one-item list
        return [db.adView(id)];
      case 'favoritedAds':
        final userId = _int(args['userId']) ?? _viewer;
        final ids = db.favorites[userId] ?? <int>{};
        return [
          for (final id in ids)
            if (db.ads.containsKey(id)) db.adView(id, deep: false),
        ];
      case 'filteredAds':
        return _filteredAds(args);
      case 'createAd':
      case 'updateAd':
        final userId = _int(args['userId']) ?? _viewer;
        if (field == 'updateAd') {
          final id = _int(args['id']);
          if (id != null && db.ads.containsKey(id)) {
            final ad = db.ads[id]!;
            for (final key in ['title', 'description', 'status', 'type']) {
              if (args[key] != null) ad[key] = args[key].toString();
            }
            if (args['price'] != null) ad['price'] = int.tryParse(args['price'].toString()) ?? ad['price'];
            return _ok;
          }
        }
        db.createAd(userId: userId, input: args);
        return _ok;
      case 'toggleAdAsFavorite':
        final adId = _int(args['adId']) ?? _int(args['id']);
        if (adId != null) db.toggleFavorite(_int(args['userId']) ?? _viewer, adId);
        return _ok;
      case 'updateAdStatus':
        final id = _int(args['id']) ?? _int(args['adId']);
        if (id != null && db.ads.containsKey(id) && args['status'] != null) {
          db.ads[id]!['status'] = args['status'].toString();
        }
        return _ok;
      case 'deleteAd':
        final id = _int(args['id']) ?? _int(args['adId']);
        db.ads.remove(id);
        return _ok;
      case 'updateAdViews':
        final id = _int(args['id']) ?? _int(args['adId']);
        if (id != null && db.ads.containsKey(id)) {
          db.ads[id]!['views'] = ((db.ads[id]!['views'] as int?) ?? 0) + 1;
        }
        return _ok;
      case 'createAdBoost':
        final id = _int(args['adId']) ?? _int(args['id']);
        final type = args['type']?.toString() ?? 'special';
        if (id != null && db.ads.containsKey(id)) {
          final types = (db.ads[id]!['boostTypes'] as List).cast<String>();
          if (!types.contains(type)) db.ads[id]!['boostTypes'] = [...types, type];
        }
        return _ok;

      ///endregion Ads

      ///region Categories & locations
      case 'categories':
        final id = _int(args['id']);
        if (id != null) {
          final c = db.categoriesById[id];
          return c == null ? <Map<String, dynamic>>[] : [c];
        }
        final parentId = _int(args['parentCategoryId']);
        if (parentId != null) {
          final parent = db.categoriesById[parentId];
          return ((parent?['descendantCategories'] as List?) ?? const []).cast<Map<String, dynamic>>();
        }
        return db.rootCategories;
      case 'governorates':
        return db.governorates;

      ///endregion Categories & locations

      ///region Users
      case 'user':
        final id = _int(args['id']) ?? _viewer;
        if (!db.users.containsKey(id)) throw const MockGraphQLError('المستخدم غير موجود');
        return db.userView(id);
      case 'followedUsers':
        final followerId = _int(args['followerId']) ?? _viewer;
        return [
          for (final id in db.follows[followerId] ?? <int>{})
            if (db.users.containsKey(id)) db.userView(id),
        ];
      case 'checkUserPassword':
        final ok = args['password']?.toString() == AppMockConfig.demoPassword;
        return {'status': 'resultsPositive', 'message': ok ? 'passwordMatches' : 'passwordDoesNotMatch'};
      case 'toggleFollowUser':
        final followee = _int(args['followeeId']);
        if (followee != null) db.toggleFollow(_int(args['followerId']) ?? _viewer, followee);
        return _ok;
      case 'updateUser':
        final id = _int(args['id']) ?? _viewer;
        final user = db.users[id];
        if (user != null) {
          for (final key in ['username', 'bio', 'address']) {
            if (args[key] != null) user[key] = args[key].toString();
          }
          if (args['mfaRequired'] is bool) user['mfaRequired'] = args['mfaRequired'];
        }
        return _ok;
      case 'deleteProfilePic':
      case 'updateProfilePic':
      case 'updateUserEmail':
      case 'updateUserPassword':
      case 'deleteConnectedDevice':
      case 'updateLastSeenStatus':
      case 'deleteUser':
        return _ok;

      ///endregion Users

      ///region Chats
      case 'chats':
        final offset = _int(args['offset']) ?? 0;
        return db.chatsForViewer().skip(offset).toList();
      case 'chatMessages':
        final chatId = _int(args['chatId']);
        final lastMessageId = _int(args['lastMessageId']) ?? 0;
        final chat = db.chats[chatId];
        if (chat == null) return <Map<String, dynamic>>[];
        final messages = (chat['messages'] as List).cast<Map<String, dynamic>>();
        return [
          for (final m in messages.reversed)
            if (lastMessageId == 0 || (m['id'] as int) < lastMessageId) db.messageView(m),
        ];
      case 'createChat':
      case 'createChatMessage':
        final senderId = _int(args['senderId']) ?? _viewer;
        final content = args['content']?.toString() ?? '';
        final sent = db.addMessage(
          chatId: _int(args['chatId']),
          adId: _int(args['adId']),
          senderId: senderId,
          content: content,
          type: args['type']?.toString() ?? 'text',
        );
        MockRealtimeBus.emit({
          'event': 'messageSent',
          'chatId': sent['chatId'],
          'senderId': senderId,
          'content': content,
        });
        return _ok;
      case 'updateChatAsRead':
        final chat = db.chats[_int(args['id'])];
        if (chat != null) {
          for (final m in (chat['messages'] as List).cast<Map<String, dynamic>>()) {
            if (m['senderId'] != _viewer) m['readAt'] ??= MockDatabase.formatDate(DateTime.now());
          }
        }
        return _ok;
      case 'deleteChats':
        final ids = (args['ids'] as List?)?.map(_int).whereType<int>() ?? const <int>[];
        for (final id in ids) {
          db.chats.remove(id);
        }
        return _ok;

      ///endregion Chats

      ///region Misc
      case 'announcements':
        return db.announcements;
      case 'complaintReasons':
        final parentId = _int(args['parentReasonId']);
        if (parentId == null) return db.complaintReasons;
        final parent = db.complaintReasons.where((r) => r['id'] == parentId);
        return parent.isEmpty ? <Map<String, dynamic>>[] : (parent.first['descendantReasons'] as List);
      case 'settings':
        final key = args['settingKey']?.toString() ?? '';
        final value = switch (key) {
          'aboutUsText' => db.settingsPages['about'],
          'termsConditionsText' => db.settingsPages['terms'],
          'privacyPolicyText' => db.settingsPages['privacy'],
          _ => '',
        };
        return [
          {'settingKey': key, 'settingValue': value},
        ];

      ///endregion Misc
    }

    // Any other mutation (typing, reviews, block list, complaints...) just succeeds.
    if (isMutation) return _ok;
    return null;
  }

  bool _inCategory(Map<String, dynamic> ad, int categoryId) {
    final adCategoryId = ad['categoryId'] as int;
    if (adCategoryId == categoryId) return true;
    return db.categoriesById[adCategoryId]?['parentCategoryId'] == categoryId;
  }

  Map<String, dynamic> _filteredAds(Map<String, dynamic> args) {
    final offset = _int(args['offset']) ?? 0;
    final categoryId = _int(args['categoryId']);
    final governorateId = _int(args['governorateId']);
    final cityId = _int(args['cityId']);
    final areaId = _int(args['areaId']);
    final title = args['title']?.toString().trim().toLowerCase();

    int? minPrice;
    int? maxPrice;
    var orderBy = 'newest';
    String? type;
    try {
      final defaults = (jsonDecode(args['defaultFilters']?.toString() ?? '[]') as List).cast<Map<String, dynamic>>();
      for (final f in defaults) {
        switch (f['name']) {
          case 'price':
            for (final c in (f['valueConstraints'] as List? ?? const []).cast<Map<String, dynamic>>()) {
              if (c['name'] == 'min') minPrice = int.tryParse(c['value']?.toString() ?? '');
              if (c['name'] == 'max') maxPrice = int.tryParse(c['value']?.toString() ?? '');
            }
          case 'orderBy':
            orderBy = (f['selectedValue'] as Map?)?['name']?.toString() ?? orderBy;
          case 'type':
            type = (f['selectedValue'] as Map?)?['name']?.toString();
        }
      }
    } catch (_) {}

    List<Map<String, dynamic>> customFilters = const [];
    try {
      customFilters = (jsonDecode(args['customFilters']?.toString() ?? '[]') as List).cast<Map<String, dynamic>>();
    } catch (_) {}

    bool matchesCustom(Map<String, dynamic> ad) {
      final specs = (ad['specs'] as List).cast<Map<String, dynamic>>();
      String? valueOf(int specId) {
        for (final s in specs) {
          if (s['categorySpecId'] == specId) return s['value'] as String?;
        }
        return null;
      }

      for (final f in customFilters) {
        final specId = _int(f['id']);
        if (specId == null) continue;
        final value = valueOf(specId);
        switch (f['type']) {
          case 'selectable':
            final selected = (f['selectedValue'] as Map?)?['value']?.toString() ?? '';
            if (selected.isNotEmpty && value != selected) return false;
          case 'multiple':
            final selected = (f['valueList'] as List? ?? const [])
                .cast<Map<String, dynamic>>()
                .where((v) => v['selected'] == true)
                .map((v) => v['value'].toString())
                .toSet();
            if (selected.isNotEmpty && !selected.contains(value)) return false;
          case 'quantitative':
            final number = int.tryParse(value ?? '');
            for (final c in (f['valueConstraints'] as List? ?? const []).cast<Map<String, dynamic>>()) {
              final limit = int.tryParse(c['value']?.toString() ?? '');
              if (limit == null) continue;
              if (number == null) return false;
              if (c['name'] == 'min' && number < limit) return false;
              if (c['name'] == 'max' && number > limit) return false;
            }
        }
      }
      return true;
    }

    var list = db.publishedAds().where((a) {
      if (categoryId != null && !_inCategory(a, categoryId)) return false;
      if (governorateId != null && (a['governorate'] as Map)['id'] != governorateId) return false;
      if (cityId != null && (a['city'] as Map)['id'] != cityId) return false;
      if (areaId != null && (a['area'] as Map)['id'] != areaId) return false;
      if (title != null && title.isNotEmpty) {
        final haystack = '${a['title']} ${a['description']}'.toLowerCase();
        if (!haystack.contains(title)) return false;
      }
      final price = a['price'] as int;
      if (minPrice != null && price < minPrice) return false;
      if (maxPrice != null && price > maxPrice) return false;
      if (type != null && type.isNotEmpty && a['type'] != type) return false;
      return matchesCustom(a);
    }).toList();

    switch (orderBy) {
      case 'oldest':
        list.sort((a, b) => (a['publishedAtDate'] as DateTime).compareTo(b['publishedAtDate'] as DateTime));
      case 'priceAsc':
        list.sort((a, b) => (a['price'] as int).compareTo(b['price'] as int));
      case 'priceDesc':
        list.sort((a, b) => (b['price'] as int).compareTo(a['price'] as int));
      case 'popular':
        list.sort((a, b) => (b['views'] as int).compareTo(a['views'] as int));
      default:
        break; // publishedAds() is already boost + newest ordered
    }

    final total = list.length;
    list = list.skip(offset).take(8).toList();
    return {
      'totalCount': total.toString(), // String on the real API
      'ads': [for (final a in list) db.adView(a['id'] as int, deep: false)],
    };
  }
}
