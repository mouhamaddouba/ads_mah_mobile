import 'dart:convert';
import 'dart:math' as math;

/// In-memory data for the mock backend.
///
/// Objects are stored with every field the app ever asks for (GraphQL camelCase).
/// The GraphQL mock link projects them onto the selection set of each query,
/// so the same object answers `homeAds`, `ad`, `filteredAds`, `user`... correctly.
class MockDatabase {
  MockDatabase._() {
    _seed();
  }

  static MockDatabase? _instance;

  static MockDatabase get instance => _instance ??= MockDatabase._();

  /// Fresh data (used by tests).
  static void reset() => _instance = MockDatabase._();

  static const currentUserId = 1;

  /// Logged in user id (null = guest). Set by the REST mock on login, cleared on logout.
  int? loggedInUserId;

  final users = <int, Map<String, dynamic>>{};
  final governorates = <Map<String, dynamic>>[];
  final rootCategories = <Map<String, dynamic>>[];
  final categoriesById = <int, Map<String, dynamic>>{};
  final specsById = <int, Map<String, dynamic>>{};
  final ads = <int, Map<String, dynamic>>{};
  final favorites = <int, Set<int>>{}; // userId -> adIds
  final follows = <int, Set<int>>{}; // followerId -> followedIds
  final chats = <int, Map<String, dynamic>>{};
  final announcements = <Map<String, dynamic>>[];
  final complaintReasons = <Map<String, dynamic>>[];
  final settingsPages = <String, String>{};

  int _nextAdId = 500;
  int _nextChatId = 900;
  int _nextMessageId = 5000;

  ///region Helpers

  static String formatDate(DateTime dateTime) {
    String two(int v) => v.toString().padLeft(2, '0');
    return '${dateTime.year}-${two(dateTime.month)}-${two(dateTime.day)} ${two(dateTime.hour)}:${two(dateTime.minute)}:${two(dateTime.second)}';
  }

  static String timeAgoArabic(DateTime dateTime) {
    final diff = DateTime.now().difference(dateTime);
    if (diff.inMinutes < 1) return 'الآن';
    if (diff.inMinutes < 60) {
      final m = diff.inMinutes;
      return m == 1 ? 'منذ دقيقة' : (m == 2 ? 'منذ دقيقتين' : 'منذ $m دقيقة');
    }
    if (diff.inHours < 24) {
      final h = diff.inHours;
      return h == 1 ? 'منذ ساعة' : (h == 2 ? 'منذ ساعتين' : 'منذ $h ساعات');
    }
    final d = diff.inDays;
    if (d == 1) return 'منذ يوم';
    if (d == 2) return 'منذ يومين';
    if (d < 11) return 'منذ $d أيام';
    return 'منذ $d يوماً';
  }

  static String timeOfDay(DateTime dateTime) {
    final h = dateTime.hour % 12 == 0 ? 12 : dateTime.hour % 12;
    final m = dateTime.minute.toString().padLeft(2, '0');
    return '$h:$m ${dateTime.hour < 12 ? 'ص' : 'م'}';
  }

  static String dayLabel(DateTime dateTime) {
    final now = DateTime.now();
    final days = DateTime(now.year, now.month, now.day).difference(DateTime(dateTime.year, dateTime.month, dateTime.day)).inDays;
    if (days == 0) return 'اليوم';
    if (days == 1) return 'أمس';
    return '${dateTime.year}/${dateTime.month}/${dateTime.day}';
  }

  Map<String, dynamic> _location(int governorateId, int cityId, int areaId) {
    final governorate = governorates.firstWhere((g) => g['id'] == governorateId);
    final city = (governorate['cities'] as List).cast<Map<String, dynamic>>().firstWhere((c) => c['id'] == cityId);
    final area = (city['areas'] as List).cast<Map<String, dynamic>>().firstWhere(
          (a) => a['id'] == areaId,
          orElse: () => (city['areas'] as List).first as Map<String, dynamic>,
        );
    return {
      'governorate': {'id': governorate['id'], 'name': governorate['name']},
      'city': {'id': city['id'], 'name': city['name']},
      'area': {'id': area['id'], 'name': area['name']},
      'address': '${governorate['name']}، ${city['name']}',
    };
  }

  ///endregion Helpers

  ///region Seed

  void _seed() {
    _seedLocations();
    _seedUsers();
    _seedCategories();
    _seedAds();
    _seedSocial();
    _seedChats();
    _seedMisc();
  }

  void _seedLocations() {
    Map<String, dynamic> city(int id, String name, List<String> areas) => {
          'id': id,
          'name': name,
          'areas': [
            for (var i = 0; i < areas.length; i++) {'id': id * 10 + i + 1, 'name': areas[i]},
          ],
        };

    governorates.addAll([
      {
        'id': 1,
        'name': 'دمشق',
        'cities': [
          city(11, 'المزة', ['فيلات غربية', 'المزة 86', 'الشيخ سعد']),
          city(12, 'كفرسوسة', ['البلد', 'المتحلق الجنوبي']),
          city(13, 'المالكي', ['أبو رمانة', 'الجسر الأبيض']),
          city(14, 'باب توما', ['القصاع', 'باب شرقي']),
        ],
      },
      {
        'id': 2,
        'name': 'حلب',
        'cities': [
          city(21, 'الفرقان', ['الفرقان الشمالي', 'حلب الجديدة']),
          city(22, 'الشهباء', ['الشهباء الجديدة', 'شارع النيل']),
          city(23, 'العزيزية', ['السليمانية', 'الجميلية']),
        ],
      },
      {
        'id': 3,
        'name': 'حمص',
        'cities': [
          city(31, 'الإنشاءات', ['شارع الحضارة', 'الغوطة']),
          city(32, 'الوعر', ['الوعر القديم', 'الجزيرة السابعة']),
        ],
      },
      {
        'id': 4,
        'name': 'اللاذقية',
        'cities': [
          city(41, 'الزراعة', ['حي الزراعة', 'المشروع العاشر']),
          city(42, 'الشاطئ الأزرق', ['الكورنيش', 'شاطئ وادي قنديل']),
        ],
      },
      {
        'id': 5,
        'name': 'طرطوس',
        'cities': [
          city(51, 'المشروع السادس', ['الكورنيش البحري', 'الحمرات']),
        ],
      },
      {
        'id': 6,
        'name': 'حماة',
        'cities': [
          city(61, 'طريق حلب', ['حي البعث', 'الضاحية']),
        ],
      },
    ]);
  }

  void _seedUsers() {
    final now = DateTime.now();

    Map<String, dynamic> user({
      required int id,
      required String username,
      required String bio,
      required String address,
      required int rating,
      required String memberSince,
      required Duration lastSeen,
      bool isOnline = false,
      String? email,
    }) =>
        {
          'id': id,
          'username': username,
          'email': email ?? 'user$id@adsmah.app',
          'bio': bio,
          'profilePic': null,
          'address': address,
          'isOnline': isOnline ? '1' : '0',
          'lastSeenAt': formatDate(now.subtract(lastSeen)),
          'memberSince': memberSince,
          'aggregateRating': rating,
          'blockedCurrentUser': false,
          'mfaRequired': false,
        };

    for (final u in [
      user(
        id: 1,
        username: 'محمد الحلبي',
        email: 'demo@adsmah.app',
        bio: 'أحب البيع والشراء بشكل مرتب وواضح. أرد خلال ساعة.',
        address: 'حلب، الفرقان',
        rating: 5,
        memberSince: '2023',
        lastSeen: Duration.zero,
        isOnline: true,
      ),
      user(
        id: 2,
        username: 'سارة الخطيب',
        bio: 'أبيع أغراض البيت الزائدة بحالة ممتازة.',
        address: 'دمشق، المزة',
        rating: 5,
        memberSince: '2022',
        lastSeen: const Duration(minutes: 3),
        isOnline: true,
      ),
      user(
        id: 3,
        username: 'معرض النور للسيارات',
        bio: 'معرض سيارات مستعملة مكفولة، فحص كامل قبل البيع.',
        address: 'دمشق، كفرسوسة',
        rating: 4,
        memberSince: '2021',
        lastSeen: const Duration(hours: 2),
      ),
      user(
        id: 4,
        username: 'عقارات الياسمين',
        bio: 'مكتب عقاري مرخص، بيع وإيجار في دمشق واللاذقية.',
        address: 'دمشق، المالكي',
        rating: 4,
        memberSince: '2020',
        lastSeen: const Duration(minutes: 40),
      ),
      user(
        id: 5,
        username: 'خالد العمر',
        bio: 'هاوي إلكترونيات، كل الأجهزة مفحوصة.',
        address: 'حمص، الإنشاءات',
        rating: 3,
        memberSince: '2024',
        lastSeen: const Duration(days: 1),
      ),
      user(
        id: 6,
        username: 'ليلى حداد',
        bio: 'أزياء وإكسسوارات يدوية الصنع.',
        address: 'اللاذقية، الزراعة',
        rating: 5,
        memberSince: '2023',
        lastSeen: const Duration(minutes: 12),
        isOnline: true,
      ),
      user(
        id: 7,
        username: 'تك زون',
        bio: 'متجر موبايلات ولابتوبات بكفالة.',
        address: 'حلب، الشهباء',
        rating: 4,
        memberSince: '2022',
        lastSeen: const Duration(hours: 5),
      ),
    ]) {
      users[u['id'] as int] = u;
    }
  }

  int _specId = 1000;

  Map<String, dynamic> _selectable(String title, List<String> values, {bool featured = false, bool multiple = false, bool required = true}) {
    final id = _specId++;
    final spec = {
      'id': id,
      'title': title,
      'featuredAsChildCategory': featured,
      'adTypes': jsonEncode(['on_offer', 'wanted']),
      'valueType': multiple ? 'multiple' : 'selectable',
      'valueList': jsonEncode([
        for (var i = 0; i < values.length; i++) {'id': id * 100 + i + 1, 'value': values[i]},
      ]),
      'valueConstraints': null,
      'measurementUnit': null,
      'isRequired': required,
    };
    specsById[id] = spec;
    return spec;
  }

  Map<String, dynamic> _quantitative(String title, String unit, int min, int max, {bool required = false}) {
    final id = _specId++;
    final spec = {
      'id': id,
      'title': title,
      'featuredAsChildCategory': false,
      'adTypes': jsonEncode(['on_offer']),
      'valueType': 'quantitative',
      'valueList': null,
      'valueConstraints': jsonEncode({'min': min, 'max': max}),
      'measurementUnit': unit,
      'isRequired': required,
    };
    specsById[id] = spec;
    return spec;
  }

  void _seedCategories() {
    Map<String, dynamic> child(int id, int parentId, String title, List<Map<String, dynamic>> specs) => {
          'id': id,
          'parentCategoryId': parentId,
          'title': title,
          'imageUrl': null,
          'hierarchyRank': 2,
          'categorySpecs': specs,
        };

    final carBrand = _selectable('الماركة', ['تويوتا', 'هيونداي', 'كيا', 'مرسيدس', 'BMW', 'نيسان'], featured: true);
    final carYear = _quantitative('سنة الصنع', '', 1980, 2026, required: true);
    final carKm = _quantitative('المسافة المقطوعة', 'كم', 0, 900000);
    final gear = _selectable('ناقل الحركة', ['أوتوماتيك', 'عادي']);
    final fuel = _selectable('الوقود', ['بنزين', 'ديزل', 'هايبرد', 'كهرباء'], required: false);
    final bikeBrand = _selectable('الماركة', ['ياماها', 'هوندا', 'سوزوكي', 'كاواساكي'], featured: true);
    final partType = _selectable('نوع القطعة', ['محرك', 'إطارات', 'إضاءة', 'داخلية'], featured: true);

    final rooms = _selectable('عدد الغرف', ['1', '2', '3', '4', '5+'], featured: true);
    final area = _quantitative('المساحة', 'م²', 20, 2000, required: true);
    final floor = _selectable('الطابق', ['أرضي', 'أول', 'ثاني', 'ثالث', 'رابع وما فوق'], required: false);
    final furnished = _selectable('مفروشة', ['نعم', 'لا']);
    final rentRooms = _selectable('عدد الغرف', ['1', '2', '3', '4', '5+'], featured: true);
    final rentArea = _quantitative('المساحة', 'م²', 20, 2000);
    final landArea = _quantitative('المساحة', 'م²', 50, 100000, required: true);
    final landType = _selectable('نوع الأرض', ['زراعية', 'سكنية', 'تجارية'], featured: true);

    final phoneBrand = _selectable('الماركة', ['آبل', 'سامسونج', 'شاومي', 'هواوي', 'أوبو'], featured: true);
    final storage = _selectable('السعة', ['64 GB', '128 GB', '256 GB', '512 GB', '1 TB']);
    final condition = _selectable('الحالة', ['جديد', 'مستعمل كالجديد', 'مستعمل']);
    final laptopBrand = _selectable('الماركة', ['آبل', 'ديل', 'لينوفو', 'HP', 'أسوس'], featured: true);
    final ram = _selectable('الذاكرة', ['8 GB', '16 GB', '32 GB']);
    final laptopCondition = _selectable('الحالة', ['جديد', 'مستعمل كالجديد', 'مستعمل']);
    final consoleType = _selectable('النوع', ['بلايستيشن', 'إكس بوكس', 'نينتندو'], featured: true);

    final furnitureCondition = _selectable('الحالة', ['جديد', 'مستعمل كالجديد', 'مستعمل']);
    final furnitureMaterial = _selectable('الخامة', ['خشب زان', 'MDF', 'معدن', 'قماش'], required: false);
    final kitchenCondition = _selectable('الحالة', ['جديد', 'مستعمل']);
    final appliancesCondition = _selectable('الحالة', ['جديد', 'مستعمل كالجديد', 'مستعمل']);

    final menSize = _selectable('المقاس', ['S', 'M', 'L', 'XL', 'XXL']);
    final womenSize = _selectable('المقاس', ['S', 'M', 'L', 'XL']);
    final kidsAge = _selectable('العمر', ['0-2', '3-5', '6-9', '10-14'], featured: true);

    final jobType = _selectable('نوع الدوام', ['دوام كامل', 'دوام جزئي', 'عن بعد'], featured: true);
    final experience = _selectable('الخبرة', ['بدون خبرة', '1-3 سنوات', '+3 سنوات']);
    final serviceType = _selectable('نوع الخدمة', ['صيانة', 'نقل', 'تنظيف', 'دروس'], featured: true);
    final petType = _selectable('النوع', ['قطط', 'كلاب', 'طيور', 'أسماك'], featured: true);
    final petAge = _quantitative('العمر', 'شهر', 1, 240);

    final roots = <Map<String, dynamic>>[
      {
        'id': 1,
        'title': 'سيارات ومركبات',
        'children': [
          child(101, 1, 'سيارات للبيع', [carBrand, carYear, carKm, gear, fuel]),
          child(102, 1, 'دراجات نارية', [bikeBrand, carYear, carKm]),
          child(103, 1, 'قطع غيار', [partType, condition]),
        ],
      },
      {
        'id': 2,
        'title': 'عقارات',
        'children': [
          child(201, 2, 'شقق للبيع', [rooms, area, floor, furnished]),
          child(202, 2, 'شقق للإيجار', [rentRooms, rentArea, furnished]),
          child(203, 2, 'أراضي', [landType, landArea]),
        ],
      },
      {
        'id': 3,
        'title': 'موبايلات وإلكترونيات',
        'children': [
          child(301, 3, 'موبايلات', [phoneBrand, storage, condition]),
          child(302, 3, 'لابتوبات', [laptopBrand, ram, laptopCondition]),
          child(303, 3, 'ألعاب فيديو', [consoleType, condition]),
        ],
      },
      {
        'id': 4,
        'title': 'المنزل والأثاث',
        'children': [
          child(401, 4, 'أثاث', [furnitureCondition, furnitureMaterial]),
          child(402, 4, 'أدوات مطبخ', [kitchenCondition]),
          child(403, 4, 'أجهزة منزلية', [appliancesCondition]),
        ],
      },
      {
        'id': 5,
        'title': 'أزياء وموضة',
        'children': [
          child(501, 5, 'ملابس رجالية', [menSize, condition]),
          child(502, 5, 'ملابس نسائية', [womenSize, condition]),
          child(503, 5, 'أطفال', [kidsAge]),
        ],
      },
      {
        'id': 6,
        'title': 'وظائف',
        'children': [
          child(601, 6, 'وظائف شاغرة', [jobType, experience]),
        ],
      },
      {
        'id': 7,
        'title': 'خدمات',
        'children': [
          child(701, 7, 'خدمات عامة', [serviceType]),
        ],
      },
      {
        'id': 8,
        'title': 'حيوانات أليفة',
        'children': [
          child(801, 8, 'حيوانات أليفة', [petType, petAge]),
        ],
      },
    ];

    for (final root in roots) {
      final children = (root.remove('children') as List).cast<Map<String, dynamic>>();
      final category = {
        ...root,
        'imageUrl': null,
        'hierarchyRank': 1,
        'parentCategoryId': null,
        'descendantCategories': children,
      };
      rootCategories.add(category);
      categoriesById[category['id'] as int] = category;
      for (final c in children) {
        c['parentCategory'] = {'id': category['id'], 'title': category['title']};
        categoriesById[c['id'] as int] = c;
      }
    }
  }

  String _specValue(int specId, int index) {
    final spec = specsById[specId]!;
    final list = (jsonDecode(spec['valueList'] as String) as List).cast<Map<String, dynamic>>();
    return list[index % list.length]['value'] as String;
  }

  List<Map<String, dynamic>> _categorySpecs(int categoryId) =>
      ((categoriesById[categoryId]!['categorySpecs'] as List?) ?? const []).cast<Map<String, dynamic>>();

  void _seedAds() {
    final now = DateTime.now();

    // (categoryId, title, price, description, ownerId, gov, city, area, minutesAgo, boosts, specValues (index or quantity))
    final seeds = <List<Object?>>[
      [101, 'تويوتا كامري 2019 فل كامل', 285000000, 'سيارة نظيفة جداً، صيانة دورية في الوكالة، فحص كامل، لون لؤلؤي.\nفتحة سقف، حساسات، كاميرا خلفية.', 3, 1, 12, 121, 35, ['special'], [0, 2019, 64000, 0, 0]],
      [101, 'هيونداي توسان 2021 بحالة الوكالة', 340000000, 'ممشى قليل، دهان أصلي بالكامل، مالك أول.', 3, 1, 11, 111, 180, ['prioritized', 'urgent'], [1, 2021, 38000, 0, 2]],
      [101, 'كيا ريو 2015 اقتصادية', 98000000, 'سيارة اقتصادية بالبنزين، مناسبة للمدينة، مكيف شغال.', 5, 3, 31, 311, 60 * 26, <String>[], [2, 2015, 140000, 1, 0]],
      [101, 'مرسيدس C200 موديل 2017', 410000000, 'لون أسود، داخلية جلد بيج، صيانة وكالة، سعر قابل للتفاوض.', 3, 1, 13, 131, 60 * 5, ['special'], [3, 2017, 92000, 0, 0]],
      [102, 'ياماها R15 للبيع بداعي السفر', 26000000, 'دراجة رياضية، ماشية 12 ألف كم، مع خوذة هدية.', 5, 3, 32, 321, 60 * 50, ['urgent'], [0, 2022, 12000]],
      [103, 'طقم جنوط 18 إنش مع إطارات', 7500000, 'جنوط أصلية مع إطارات ميشلان استعمال خفيف.', 3, 1, 12, 122, 60 * 72, <String>[], [1, 1]],
      [201, 'شقة 3 غرف إطلالة مفتوحة في المزة', 1250000000, 'شقة مكسوة سوبر ديلوكس، طابق ثالث مع مصعد، إطلالة على الجبل، تدفئة مركزية.', 4, 1, 11, 111, 90, ['prioritized'], [2, 165, 3, 1]],
      [201, 'شقة صغيرة للبيع قرب الجامعة', 420000000, 'غرفتين وصالون، مناسبة للاستثمار أو السكن.', 4, 2, 21, 211, 60 * 30, <String>[], [1, 85, 1, 1]],
      [202, 'شقة مفروشة للإيجار الشهري', 3500000, 'فرش كامل حديث، أدوات كهربائية، قريبة من الكورنيش.', 4, 4, 42, 421, 45, ['urgent'], [1, 110, 0]],
      [202, 'استوديو للإيجار طلاب', 1200000, 'غرفة ومطبخ وحمام، قرب الجامعة، يفضل طالبات.', 2, 1, 12, 121, 60 * 8, <String>[], [0, 40, 0]],
      [203, 'أرض زراعية مشجرة زيتون', 650000000, 'أرض 4 دونم مشجرة زيتون مثمر، مع بئر ماء.', 4, 5, 51, 512, 60 * 96, <String>[], [0, 4000]],
      [301, 'آيفون 15 برو ماكس 256 تيتانيوم', 16500000, 'استعمال 3 أشهر، بطارية 100%، مع العلبة والشاحن الأصلي.', 7, 2, 22, 221, 12, ['special', 'prioritized'], [0, 2, 1]],
      [301, 'سامسونج S24 ألترا جديد بالكرتونة', 14200000, 'جهاز جديد غير مفتوح، كفالة سنة.', 7, 2, 22, 222, 60 * 3, ['prioritized'], [1, 3, 0]],
      [301, 'شاومي ريدمي نوت 13', 3900000, 'نظيف جداً، مع كفر وسكرين.', 5, 3, 31, 312, 60 * 20, <String>[], [2, 1, 2]],
      [302, 'ماك بوك إير M2 بحالة ممتازة', 18000000, 'شاشة 13.6 إنش، ذاكرة 8 جيجا، تخزين 256، دورة شحن 80 فقط.', 7, 2, 23, 231, 60 * 2, ['special'], [0, 0, 1]],
      [302, 'لابتوب ديل للألعاب RTX', 21000000, 'معالج i7 جيل 12، كرت RTX 3060، شاشة 165 هرتز.', 5, 3, 32, 322, 60 * 40, <String>[], [1, 1, 2]],
      [303, 'بلايستيشن 5 مع يدتين و3 ألعاب', 9800000, 'نسخة القرص، مع FIFA وSpider-Man وGT7.', 5, 3, 31, 311, 60 * 10, ['urgent'], [0, 1]],
      [401, 'غرفة نوم خشب زان كاملة', 12500000, 'سرير مزدوج، خزانة 6 أبواب، تسريحة وكومودينات.', 2, 1, 11, 112, 60 * 6, <String>[], [1, 0]],
      [401, 'كنبة زاوية رمادية مريحة', 6800000, 'كنبة على شكل L، قماش مقاوم للبقع، استعمال سنة.', 2, 1, 11, 111, 60 * 28, ['prioritized'], [1, 3]],
      [402, 'طقم أواني جرانيت 12 قطعة', 1350000, 'جديد بالكرتونة، ماركة ألمانية.', 6, 4, 41, 411, 60 * 55, <String>[], [0]],
      [403, 'غسالة أوتوماتيك 9 كيلو', 5400000, 'غسالة فل أوتوماتيك، توفير طاقة A+++، كفالة سارية.', 2, 1, 14, 141, 60 * 4, <String>[], [1]],
      [403, 'براد سامسونج إنفرتر 18 قدم', 9200000, 'لون فضي، نوفروست، يعمل بشكل ممتاز.', 6, 4, 42, 422, 60 * 70, ['urgent'], [2]],
      [501, 'جاكيت جلد طبيعي رجالي', 950000, 'جلد طبيعي 100%، مقاس L، لبسة واحدة.', 6, 4, 41, 412, 60 * 15, <String>[], [2, 1]],
      [502, 'فستان سهرة مطرز يدوياً', 1800000, 'تطريز يدوي، مقاس M، يناسب المناسبات.', 6, 4, 41, 411, 60 * 9, ['special'], [1, 0]],
      [503, 'عربة أطفال قابلة للطي', 1100000, 'عربة خفيفة مع مظلة وسلة تخزين.', 2, 1, 12, 122, 60 * 36, <String>[], [0]],
      [601, 'مطلوب مصمم واجهات UI/UX', 0, 'شركة ناشئة في دمشق تبحث عن مصمم واجهات، خبرة Figma، العمل هجين.', 4, 1, 13, 132, 60 * 7, ['prioritized'], [2, 1]],
      [601, 'مطلوب مطور Flutter', 0, 'خبرة سنتين على الأقل، Riverpod وGraphQL ميزة إضافية.', 7, 2, 21, 212, 60 * 11, ['special'], [0, 1]],
      [701, 'صيانة مكيفات وبرادات بالمنزل', 150000, 'خدمة سريعة خلال نفس اليوم، كفالة على الصيانة.', 5, 3, 31, 311, 60 * 19, <String>[], [0]],
      [701, 'نقل عفش داخل حلب', 400000, 'سيارة مغلقة، فك وتركيب، عمال محترفين.', 7, 2, 23, 232, 60 * 33, ['urgent'], [1]],
      [801, 'قطط شيرازي عمر شهرين', 750000, 'قطط مدربة على الرمل، ملقحة.', 6, 4, 42, 421, 60 * 13, <String>[], [0, 2]],
      [801, 'عصافير كناري مغردة', 120000, 'زوج كناري مع القفص.', 5, 6, 61, 611, 60 * 45, <String>[], [2, 8]],
      // Current user's ads (for "My ads")
      [302, 'لابتوب لينوفو ثينك باد للبيع', 7400000, 'مناسب للبرمجة والدراسة، بطارية ممتازة.', 1, 2, 21, 211, 60 * 20, ['prioritized'], [2, 1, 2]],
      [401, 'مكتب دراسة مع كرسي', 900000, 'مكتب خشب مع كرسي دوار مريح.', 1, 2, 21, 212, 60 * 50, <String>[], [2, 0]],
      [301, 'آيفون 12 للبيع أو المبادلة', 5200000, 'ذاكرة 128، بطارية 86%، بدون خدوش.', 1, 2, 22, 221, 60 * 3, <String>[], [0, 1, 2]],
    ];

    var id = 1;
    for (final s in seeds) {
      final categoryId = s[0] as int;
      final ownerId = s[4] as int;
      final minutesAgo = s[8] as int;
      final boosts = (s[9] as List).cast<String>();
      final specInputs = (s[10] as List).cast<int>();
      final publishedAt = now.subtract(Duration(minutes: minutesAgo));
      final location = _location(s[5] as int, s[6] as int, s[7] as int);

      final specs = <Map<String, dynamic>>[];
      final categorySpecs = _categorySpecs(categoryId);
      for (var i = 0; i < categorySpecs.length && i < specInputs.length; i++) {
        final spec = categorySpecs[i];
        final isQuantitative = spec['valueType'] == 'quantitative';
        final value = isQuantitative ? specInputs[i].toString() : _specValue(spec['id'] as int, specInputs[i]);
        specs.add({
          'value': value,
          'categorySpecId': spec['id'],
          'categorySpec': spec,
        });
      }

      // Status variety for current user's ads
      var status = 'published';
      if (ownerId == currentUserId && s[1] == 'مكتب دراسة مع كرسي') status = 'paused';
      if (ownerId == currentUserId && s[1] == 'آيفون 12 للبيع أو المبادلة') status = 'draft';

      final imageCount = 1 + (id % 4);
      ads[id] = {
        'id': id,
        'title': s[1],
        'price': s[2],
        'description': s[3],
        'status': status,
        'type': categoryId == 601 ? 'wanted' : 'on_offer',
        'favoritesCount': (id * 7) % 23,
        'views': 40 + (id * 37) % 900,
        'categoryId': categoryId,
        'userId': ownerId,
        'publishedAtDate': publishedAt,
        'createdAtDate': publishedAt.subtract(const Duration(minutes: 20)),
        'boostTypes': boosts,
        'images': [
          for (var i = 0; i < imageCount; i++) {'uri': 'cover:$categoryId:${id * 10 + i}'},
        ],
        'specs': specs,
        ...location,
      };
      id++;
    }
    _nextAdId = id + 100;
  }

  void _seedSocial() {
    favorites[currentUserId] = {1, 7, 12, 15, 19, 24};
    follows[currentUserId] = {3, 7};
    follows[2] = {currentUserId};
    follows[6] = {currentUserId, 2};
  }

  void _seedChats() {
    final now = DateTime.now();

    Map<String, dynamic> message(int senderId, String content, Duration ago, {bool read = true}) {
      final at = now.subtract(ago);
      return {
        'id': _nextMessageId++,
        'senderId': senderId,
        'type': 'text',
        'content': content,
        'readAt': read ? formatDate(at.add(const Duration(minutes: 1))) : null,
        'createdAtDate': at,
      };
    }

    void chat(int adId, int initiatorId, List<Map<String, dynamic>> messages) {
      final chatId = _nextChatId++;
      chats[chatId] = {
        'id': chatId,
        'adId': adId,
        'initiatorId': initiatorId,
        'messages': messages,
        'adPosterHasReviewedAlready': false,
        'chatInitiatorRequestedAReview': false,
        'adPosterRequestedAReview': false,
        'chatInitiatorHasReviewedAlready': false,
      };
    }

    chat(12, currentUserId, [
      message(currentUserId, 'مرحبا، الآيفون لسا متوفر؟', const Duration(hours: 3)),
      message(7, 'أهلين، إيه متوفر', const Duration(hours: 2, minutes: 55)),
      message(currentUserId, 'في مجال للتفاوض؟', const Duration(hours: 2, minutes: 50)),
      message(7, 'شي بسيط، بتقدر تمر لتشوفه اليوم', const Duration(minutes: 18), read: false),
    ]);
    chat(1, currentUserId, [
      message(currentUserId, 'السلام عليكم، ممكن صور إضافية للداخلية؟', const Duration(days: 1, hours: 2)),
      message(3, 'وعليكم السلام، أكيد بعتلك هلأ', const Duration(days: 1, hours: 1)),
      message(3, 'السيارة مفحوصة بالكامل', const Duration(days: 1)),
    ]);
    chat(32, 2, [
      message(2, 'مرحبا، اللابتوب بيشتغل برامج تصميم؟', const Duration(minutes: 50)),
      message(currentUserId, 'أهلا، إيه بيشغل فوتوشوب وفيغما بدون مشاكل', const Duration(minutes: 45)),
      message(2, 'تمام، بكرا بمر عليك', const Duration(minutes: 6), read: false),
    ]);
    chat(19, currentUserId, [
      message(currentUserId, 'الكنبة مع توصيل؟', const Duration(days: 3)),
      message(2, 'التوصيل داخل دمشق مجاني', const Duration(days: 3)),
    ]);
  }

  void _seedMisc() {
    announcements.addAll([
      {
        'id': 1,
        'title': 'روّج إعلانك بنصف السعر',
        'description': 'هذا الأسبوع فقط: الترويج المميز بخصم 50% على كل الأقسام.',
        'actionUrl': null,
        'imageUrl': null,
        'createdAt': formatDate(DateTime.now().subtract(const Duration(hours: 4))),
      },
      {
        'id': 2,
        'title': 'نصيحة أمان',
        'description': 'لا تحوّل أي مبلغ قبل معاينة الغرض شخصياً، والتقِ دائماً في مكان عام.',
        'actionUrl': null,
        'imageUrl': null,
        'createdAt': formatDate(DateTime.now().subtract(const Duration(days: 1))),
      },
      {
        'id': 3,
        'title': 'ميزة جديدة: مؤشر السعر',
        'description': 'بصفحة كل إعلان صار فيك تشوف إذا سعره أقل أو أعلى من الإعلانات المشابهة.',
        'actionUrl': null,
        'imageUrl': null,
        'createdAt': formatDate(DateTime.now().subtract(const Duration(days: 2))),
      },
    ]);

    complaintReasons.addAll([
      {
        'id': 1,
        'title': 'محتوى مخالف',
        'description': 'الإعلان يحتوي على محتوى غير لائق',
        'parentReasonId': null,
        'descendantReasons': [
          {'id': 11, 'title': 'صور غير لائقة', 'description': '', 'parentReasonId': 1},
          {'id': 12, 'title': 'كلام مسيء', 'description': '', 'parentReasonId': 1},
        ],
      },
      {
        'id': 2,
        'title': 'احتيال',
        'description': 'أشك أن الإعلان وهمي',
        'parentReasonId': null,
        'descendantReasons': [
          {'id': 21, 'title': 'سعر غير منطقي', 'description': '', 'parentReasonId': 2},
          {'id': 22, 'title': 'طلب تحويل مسبق', 'description': '', 'parentReasonId': 2},
        ],
      },
      {
        'id': 3,
        'title': 'إعلان مكرر',
        'description': 'نفس الإعلان منشور أكثر من مرة',
        'parentReasonId': null,
        'descendantReasons': <Map<String, dynamic>>[],
      },
    ]);

    settingsPages.addAll({
      'about': '<h3>عن التطبيق</h3><p>سوق إعلانات مبوّبة سريع وبسيط: انشر إعلانك خلال دقيقة، وتواصل مع البائعين مباشرة عبر المحادثات.</p>',
      'terms': '<h3>الشروط والأحكام</h3><p>يلتزم المستخدم بنشر إعلانات صحيحة وعدم نشر أي محتوى مخالف.</p>',
      'privacy': '<h3>سياسة الخصوصية</h3><p>نحفظ بياناتك بشكل آمن ولا نشاركها مع أي جهة.</p>',
    });
  }

  ///endregion Seed

  ///region Views (full objects; the link projects them)

  int? get viewerId => loggedInUserId;

  Map<String, dynamic> userView(int userId, {bool deep = true}) {
    final u = users[userId]!;
    final postedAds = ads.values.where((a) => a['userId'] == userId && a['status'] == 'published').toList();
    final followerIds = follows.entries.where((e) => e.value.contains(userId)).map((e) => e.key).toList();
    final reviews = _reviewsFor(userId);
    return {
      ...u,
      'postedAdCount': postedAds.length,
      'reviewsCount': reviews.length,
      'followers': [
        for (final id in followerIds) {'id': id, 'username': users[id]?['username']},
      ],
      'othersReviews': reviews,
      if (deep) 'postedAds': [for (final a in postedAds) adView(a['id'] as int, deep: false)],
      'connectedDevices': userId == currentUserId
          ? [
              {'id': 1, 'deviceType': 'android', 'sessionTitle': 'Samsung - SM-S918B', 'additionalInfo': 'حلب • الآن', 'isCurrent': true},
              {'id': 2, 'deviceType': 'ios', 'sessionTitle': 'Apple - iPad Air', 'additionalInfo': 'دمشق • منذ 3 أيام', 'isCurrent': false},
            ]
          : <Map<String, dynamic>>[],
    };
  }

  List<Map<String, dynamic>> _reviewsFor(int userId) {
    final texts = [
      'تعامل راقي ومصداقية بالوصف',
      'سريع بالرد والغرض متل الصور تماماً',
      'أنصح بالتعامل معه',
      'البيعة تمت بسلاسة',
    ];
    final authors = users.keys.where((id) => id != userId).toList();
    final count = 1 + userId % 3;
    return [
      for (var i = 0; i < count; i++)
        {
          'rating': 5 - ((userId + i) % 2),
          'text': texts[(userId + i) % texts.length],
          'createdAt': formatDate(DateTime.now().subtract(Duration(days: 3 + i * 9))),
          'user': {'id': authors[(userId + i) % authors.length], 'username': users[authors[(userId + i) % authors.length]]!['username']},
        },
    ];
  }

  Map<String, dynamic> categoryView(int categoryId) {
    final c = categoriesById[categoryId]!;
    return {
      ...c,
      'parentCategory': c['parentCategory'],
    };
  }

  Map<String, dynamic> adView(int adId, {bool deep = true}) {
    final a = ads[adId]!;
    final viewer = viewerId;
    final publishedAt = a['publishedAtDate'] as DateTime;
    final createdAt = a['createdAtDate'] as DateTime;
    final images = (a['images'] as List).cast<Map<String, dynamic>>();
    final boosts = (a['boostTypes'] as List).cast<String>();
    final existingChat = viewer == null
        ? null
        : chats.values.where((c) => c['adId'] == adId && c['initiatorId'] == viewer).map((c) => c['id']).firstOrNullValue;

    final owner = users[a['userId']]!;
    final view = <String, dynamic>{
      ...a,
      'isFavorited': viewer != null && (favorites[viewer]?.contains(adId) ?? false),
      'publishedAt': formatDate(publishedAt),
      'formattedPublishedAt': timeAgoArabic(publishedAt),
      'createdAt': formatDate(createdAt),
      'formattedCreatedAt': timeAgoArabic(createdAt),
      'existingChatId': existingChat,
      'image': images.isEmpty ? null : images.first,
      'boosts': [
        for (final type in boosts)
          {
            'type': type,
            'timeout': formatDate(publishedAt.add(const Duration(days: 7))),
            'enabled': true,
            'createdAt': formatDate(publishedAt),
          },
      ],
      'category': categoryView(a['categoryId'] as int),
      'user': deep ? userView(owner['id'] as int, deep: false) : {...owner, 'id': owner['id']},
    };
    if (deep) {
      final relevant = ads.values
          .where((o) => o['id'] != adId && o['categoryId'] == a['categoryId'] && o['status'] == 'published')
          .followedBy(ads.values.where((o) =>
              o['id'] != adId &&
              o['categoryId'] != a['categoryId'] &&
              (categoriesById[o['categoryId']]!['parentCategoryId'] == categoriesById[a['categoryId']]!['parentCategoryId']) &&
              o['status'] == 'published'))
          .take(8)
          .map((o) => adView(o['id'] as int, deep: false))
          .toList();
      view['relevantAds'] = relevant;
    }
    return view;
  }

  List<Map<String, dynamic>> publishedAds() {
    final list = ads.values.where((a) => a['status'] == 'published').toList();
    list.sort((a, b) {
      int rank(Map<String, dynamic> ad) {
        final types = (ad['boostTypes'] as List).cast<String>();
        if (types.contains('special')) return 3;
        if (types.contains('prioritized')) return 2;
        if (types.contains('urgent')) return 1;
        return 0;
      }

      final byBoost = rank(b).compareTo(rank(a));
      if (byBoost != 0) return byBoost;
      return (b['publishedAtDate'] as DateTime).compareTo(a['publishedAtDate'] as DateTime);
    });
    return list;
  }

  /// Home ads grouped by root category (each group is a list), like the real `homeAds`.
  List<List<Map<String, dynamic>>> homeAds() {
    final groups = <int, List<Map<String, dynamic>>>{};
    for (final ad in publishedAds()) {
      final rootId = categoriesById[ad['categoryId']]!['parentCategoryId'] as int? ?? ad['categoryId'] as int;
      groups.putIfAbsent(rootId, () => []).add(ad);
    }
    return groups.values.map((list) => list.take(8).map((a) => adView(a['id'] as int, deep: false)).toList()).toList();
  }

  ///endregion Views

  ///region Chats

  Map<String, dynamic> chatView(int chatId) {
    final c = chats[chatId]!;
    final ad = ads[c['adId']]!;
    final initiator = users[c['initiatorId']]!;
    final adOwner = users[ad['userId']]!;
    Map<String, dynamic> member(Map<String, dynamic> u) => {
          'id': u['id'],
          'username': u['username'],
          'profilePic': u['profilePic'],
          'memberSince': u['memberSince'],
          'lastSeenAt': u['lastSeenAt'],
          'isOnline': u['isOnline'],
          'blockedCurrentUser': false,
        };
    final images = (ad['images'] as List).cast<Map<String, dynamic>>();
    return {
      'id': chatId,
      'sender': member(initiator),
      'ad': {
        'id': ad['id'],
        'user': member(adOwner),
        'title': ad['title'],
        'description': ad['description'],
        'price': ad['price'],
        'specs': ad['specs'],
        'image': images.isEmpty ? null : images.first,
        'address': ad['address'],
      },
      // Newest first, like the real API (the app reads chatMessages.first as the last message)
      'chatMessages': [for (final m in (c['messages'] as List).cast<Map<String, dynamic>>().reversed) messageView(m)],
      'adPosterHasReviewedAlready': c['adPosterHasReviewedAlready'],
      'chatInitiatorRequestedAReview': c['chatInitiatorRequestedAReview'],
      'adPosterRequestedAReview': c['adPosterRequestedAReview'],
      'chatInitiatorHasReviewedAlready': c['chatInitiatorHasReviewedAlready'],
    };
  }

  Map<String, dynamic> messageView(Map<String, dynamic> m) {
    final at = m['createdAtDate'] as DateTime;
    return {
      'id': m['id'],
      'sender': {'id': m['senderId'], 'username': users[m['senderId']]?['username']},
      'type': m['type'],
      'content': m['content'],
      'readAt': m['readAt'],
      'createdAt': formatDate(at),
      'formattedCreatedAtTime': timeOfDay(at),
      'formattedCreatedAtDate': dayLabel(at),
    };
  }

  List<Map<String, dynamic>> chatsForViewer() {
    final viewer = viewerId ?? currentUserId;
    final list = chats.values.where((c) {
      final ad = ads[c['adId']]!;
      return c['initiatorId'] == viewer || ad['userId'] == viewer;
    }).toList();
    list.sort((a, b) {
      DateTime last(Map<String, dynamic> c) {
        final messages = (c['messages'] as List).cast<Map<String, dynamic>>();
        return messages.isEmpty ? DateTime(2000) : messages.last['createdAtDate'] as DateTime;
      }

      return last(b).compareTo(last(a));
    });
    return list.map((c) => chatView(c['id'] as int)).toList();
  }

  Map<String, dynamic> addMessage({
    int? chatId,
    int? adId,
    required int senderId,
    required String content,
    String type = 'text',
  }) {
    var id = chatId;
    if (id == null || !chats.containsKey(id)) {
      final existing = chats.values.where((c) => c['adId'] == adId && c['initiatorId'] == senderId).map((c) => c['id'] as int).firstOrNullValue;
      id = existing;
      if (id == null) {
        id = _nextChatId++;
        chats[id] = {
          'id': id,
          'adId': adId,
          'initiatorId': senderId,
          'messages': <Map<String, dynamic>>[],
          'adPosterHasReviewedAlready': false,
          'chatInitiatorRequestedAReview': false,
          'adPosterRequestedAReview': false,
          'chatInitiatorHasReviewedAlready': false,
        };
      }
    }
    final message = {
      'id': _nextMessageId++,
      'senderId': senderId,
      'type': type,
      'content': content,
      'readAt': null,
      'createdAtDate': DateTime.now(),
    };
    (chats[id]!['messages'] as List).add(message);
    return {'chatId': id, 'message': messageView(message)};
  }

  ///endregion Chats

  ///region Mutations

  int createAd({
    required int userId,
    required Map<String, dynamic> input,
  }) {
    final id = _nextAdId++;
    final categoryId = (input['categoryId'] as num?)?.toInt() ?? 301;
    final governorateId = (input['governorateId'] as num?)?.toInt() ?? 1;
    final gov = governorates.firstWhere((g) => g['id'] == governorateId, orElse: () => governorates.first);
    final city = ((gov['cities'] as List).first as Map<String, dynamic>);
    final cityId = (input['cityId'] as num?)?.toInt() ?? city['id'] as int;
    final areaId = (input['areaId'] as num?)?.toInt() ?? ((city['areas'] as List).first as Map)['id'] as int;
    Map<String, dynamic> location;
    try {
      location = _location(governorateId, cityId, areaId);
    } catch (_) {
      location = _location(1, 11, 111);
    }
    final now = DateTime.now();
    ads[id] = {
      'id': id,
      'title': input['title']?.toString() ?? 'إعلان جديد',
      'price': (input['price'] is num) ? (input['price'] as num).toInt() : int.tryParse(input['price']?.toString() ?? '') ?? 0,
      'description': input['description']?.toString() ?? '',
      'status': input['status']?.toString() ?? 'published',
      'type': input['type']?.toString() ?? 'on_offer',
      'favoritesCount': 0,
      'views': 0,
      'categoryId': categoriesById.containsKey(categoryId) ? categoryId : 301,
      'userId': userId,
      'publishedAtDate': now,
      'createdAtDate': now,
      'boostTypes': <String>[],
      'images': [
        {'uri': 'cover:$categoryId:${id * 10}'},
      ],
      'specs': <Map<String, dynamic>>[],
      ...location,
    };
    return id;
  }

  bool toggleFavorite(int userId, int adId) {
    final set = favorites.putIfAbsent(userId, () => <int>{});
    if (set.remove(adId)) {
      ads[adId]?['favoritesCount'] = math.max(0, ((ads[adId]?['favoritesCount'] as int?) ?? 1) - 1);
      return false;
    }
    set.add(adId);
    ads[adId]?['favoritesCount'] = ((ads[adId]?['favoritesCount'] as int?) ?? 0) + 1;
    return true;
  }

  bool toggleFollow(int followerId, int followedId) {
    final set = follows.putIfAbsent(followerId, () => <int>{});
    if (set.remove(followedId)) return false;
    set.add(followedId);
    return true;
  }

  ///endregion Mutations
}

extension _FirstOrNull<T> on Iterable<T> {
  T? get firstOrNullValue => isEmpty ? null : first;
}
