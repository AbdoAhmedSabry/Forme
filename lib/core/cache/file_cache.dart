import 'package:flutter_cache_manager/flutter_cache_manager.dart';

final fileCache = CacheManager(
  Config('forme_files', stalePeriod: const Duration(days: 365), maxNrOfCacheObjects: 300),
);
