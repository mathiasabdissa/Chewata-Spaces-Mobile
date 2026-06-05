// lib/search/views/search_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';
import '../../../utils/app_theme_colors.dart';
import '../../home/views/ground_deatils_screen.dart';
import '../../home/views/filter_bottom_sheet.dart';
import '../../home/model/popular_ground_model.dart';
import '../../home/controller/home_controller.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final HomeController homeController = Get.find<HomeController>();
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  // You can persist this later using shared_preferences or hive
  List<String> recentSearches = ['Mega Arena', 'Elite Padel'];

  // Popular suggestion seeds — can be static or fetched
  final List<String> suggestionSeeds = [
    'Cricket ground',
    'Mega Arena',
    'Elite Padel',
    'Football ground',
    'Padel court',
  ];

  List<PopularGroundsModel> searchResults = [];
  bool showResults = false;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {}); // just rebuild for suggestions
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  void _performSearch(String query) {
    if (query.trim().isEmpty) return;

    // Add to recent (avoid perfect duplicates)
    if (!recentSearches.contains(query)) {
      setState(() {
        recentSearches.insert(0, query);
        if (recentSearches.length > 8) recentSearches.removeLast();
      });
    }

    final allGrounds = homeController.popularGroundsList;

    setState(() {
      searchResults = allGrounds.where((g) {
        final q = query.toLowerCase();
        return (g.name?.toLowerCase().contains(q) ?? false) ||
            (g.location.toLowerCase().contains(q)) ||
            g.sportTypes.any((s) => s.toLowerCase().contains(q));
      }).toList();

      showResults = true;
    });

    _searchFocusNode.unfocus();
  }

  void _clearRecent() {
    setState(() => recentSearches.clear());
  }

  List<String> get currentSuggestions {
    final q = _searchController.text.trim().toLowerCase();
    if (q.isEmpty) return [];
    return suggestionSeeds
        .where((s) => s.toLowerCase().contains(q))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final query = _searchController.text.trim();
    final hasQuery = query.isNotEmpty;

    return Scaffold(
      backgroundColor: colors.bgColor,
      appBar: AppBar(
        backgroundColor: colors.bgColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_rounded, color: colors.iconPrimary),
          onPressed: () => Get.back(),
        ),
        title: Text(
          showResults ? 'Search result' : 'Search',
          style: AppTextStyle.bold20(context),
        ),
      ),
      body: Column(
        children: [
          // ── Search Bar ───────────────────────────────────────────────
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    decoration: BoxDecoration(
                      color: colors.surface,
                      borderRadius: BorderRadius.circular(12.r),
                      boxShadow: colors.cardShadow,
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.search_rounded,
                            color: colors.iconSecondary, size: 20.sp),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            focusNode: _searchFocusNode,
                            style: AppTextStyle.regular16(context),
                            decoration: InputDecoration(
                              fillColor: colors.surface,
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              disabledBorder: InputBorder.none,
                              filled: true,
                              hintText: 'Search grounds...',
                              hintStyle: AppTextStyle.regularSecondary16(context),
                              contentPadding: EdgeInsets.symmetric(vertical: 14.h),
                            ),
                            onSubmitted: _performSearch,
                          ),
                        ),
                        if (hasQuery)
                          GestureDetector(
                            onTap: () {
                              _searchController.clear();
                              setState(() => showResults = false);
                            },
                            child: Icon(Icons.close,
                                color: colors.iconSecondary, size: 20.sp),
                          ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                GestureDetector(
                  onTap: () => showModalBottomSheet(
                    context: context,
                    backgroundColor: Colors.transparent,
                    isScrollControlled: true,
                    builder: (_) => const FilterBottomSheet(),
                  ),
                  child: Container(
                    padding: EdgeInsets.all(14.w),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Icon(Icons.tune_rounded, color: Colors.white, size: 24.sp),
                  ),
                ),
              ],
            ),
          ),

          // ── Main Content ─────────────────────────────────────────────
          Expanded(
            child: showResults
                ? _buildSearchResults(colors)
                : hasQuery
                ? _buildSuggestions(colors)
                : recentSearches.isEmpty
                ? _buildEmptySearchState(colors)
                : _buildRecentSearches(colors),
          ),
        ],
      ),
    );
  }

  // 1. Recent Searches
  Widget _buildRecentSearches(AppThemeColors colors) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Recent', style: AppTextStyle.bold20(context)),
          SizedBox(height: 16.h),
          ...recentSearches.map((txt) => _RecentItem(
            text: txt,
            onTap: () {
              _searchController.text = txt;
              _performSearch(txt);
            },
            onRemove: () => setState(() => recentSearches.remove(txt)),
            colors: colors,
          )),
          SizedBox(height: 24.h),
          Center(
            child: GestureDetector(
              onTap: _clearRecent,
              child: Text(
                'Clear all',
                style: AppTextStyle.regular16(context).copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _RecentItem({
    required String text,
    required VoidCallback onTap,
    required VoidCallback onRemove,
    required AppThemeColors colors,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: GestureDetector(
        onTap: onTap,
        child: Row(
          children: [
            Icon(Icons.search_rounded, color: colors.iconSecondary, size: 24.sp),
            SizedBox(width: 16.w),
            Expanded(child: Text(text, style: AppTextStyle.regular16(context))),
            GestureDetector(
              onTap: onRemove,
              child: Icon(Icons.close, color: colors.iconSecondary, size: 22.sp),
            ),
          ],
        ),
      ),
    );
  }

  // 2. Suggestions while typing
  Widget _buildSuggestions(AppThemeColors colors) {
    final suggestions = currentSuggestions;

    if (suggestions.isEmpty) {
      return Center(
        child: Text(
          "No suggestions found",
          style: AppTextStyle.regularSecondary16(context),
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
      itemCount: suggestions.length,
      itemBuilder: (context, i) {
        final sug = suggestions[i];
        return _RecentItem(
          text: sug,
          onTap: () {
            _searchController.text = sug;
            _performSearch(sug);
          },
          onRemove: () {}, // no remove on suggestions
          colors: colors,
        );
      },
    );
  }

  // 3. Search Results (main screen like screenshot)
  Widget _buildSearchResults(AppThemeColors colors) {
    if (searchResults.isEmpty) {
      return _buildNoResultsFound(colors);
    }

    return ListView.separated(
      padding: EdgeInsets.all(20.w),
      itemCount: searchResults.length,
      separatorBuilder: (_, __) => SizedBox(height: 20.h),
      itemBuilder: (context, index) {
        final ground = searchResults[index];
        // Fake distance like screenshot (8-12 km range)
        final distance = 8 + (index % 5) * 1; // 8,9,10,11,12,...

        return GestureDetector(
          onTap: () => Get.to(
                () => GroundDetailsScreen(groundId: ground.id.toString()),
            transition: Transition.rightToLeft,
          ),
          child: Container(
            decoration: BoxDecoration(
              color: colors.surface,
              borderRadius: BorderRadius.circular(16.r),
              boxShadow: colors.cardShadow,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image + Distance badge
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
                      child: Image.network(
                        ground.imageUrl,
                        height: 200.h,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          height: 200.h,
                          width: double.infinity,
                          color: colors.shimmerBase,
                          child: Icon(Icons.sports_cricket,
                              size: 60.sp, color: colors.iconSecondary),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 12.h,
                      right: 12.w,
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Text(
                          '$distance KM',
                          style: AppTextStyle.bold14(context),
                        ),
                      ),
                    ),
                  ],
                ),

                // Info
                Padding(
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        ground.name ?? '',
                        style: AppTextStyle.bold18(context),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 8.h),
                      Row(
                        children: [
                          Icon(Icons.location_on_rounded,
                              size: 16.sp, color: colors.iconSecondary),
                          SizedBox(width: 6.w),
                          Expanded(
                            child: Text(
                              ground.location,
                              style: AppTextStyle.regularSecondary14(context),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // 4. Beautiful No Results screen (like screenshot)
  Widget _buildNoResultsFound(AppThemeColors colors) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120.w,
            height: 120.w,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.search_off_rounded,
              color: AppColors.primary,
              size: 60.sp,
            ),
          ),
          SizedBox(height: 24.h),
          Text(
            'No results found',
            style: AppTextStyle.bold20(context),
          ),
          SizedBox(height: 12.h),
          Text(
            'Sorry result not found please search\nanother key word',
            style: AppTextStyle.regularSecondary14(context),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // 5. Initial empty state when no recent & no query
  Widget _buildEmptySearchState(AppThemeColors colors) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_rounded,
            size: 80.sp,
            color: colors.iconSecondary,
          ),
          SizedBox(height: 24.h),
          Text(
            'Search for grounds',
            style: AppTextStyle.bold20(context),
          ),
          SizedBox(height: 12.h),
          Text(
            'Find box cricket, football,\nopen grounds & more',
            style: AppTextStyle.regularSecondary16(context),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}