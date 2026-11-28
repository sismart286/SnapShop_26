import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:snapshop/Config/Colors.dart';
import 'package:snapshop/Controllers/SearchResultController.dart';

class HomeSearchBar extends StatefulWidget {
  final Color? barColor;
  const HomeSearchBar({super.key, this.barColor = extraLightGrey});

  @override
  State<HomeSearchBar> createState() => _HomeSearchBarState();
}

class _HomeSearchBarState extends State<HomeSearchBar> {
  late final SearchController _searchController;
  late final SearchResultController _searchResultController;

  @override
  void initState() {
    super.initState();
    _searchController = SearchController();
    _searchResultController = Get.isRegistered<SearchResultController>()
        ? Get.find<SearchResultController>()
        : Get.put(SearchResultController(), permanent: true);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: SearchAnchor(
        searchController: _searchController,
        textInputAction: TextInputAction.search,
        viewHintText: "Search products",
        viewBackgroundColor: white,
        viewOnSubmitted: (String value) {
          if (value.trim().isEmpty) return;
          if (_searchController.isOpen) {
            _searchController.closeView(value);
          }
          _searchResultController.onSearchSubmitted(value);
        },
        builder: (BuildContext context, SearchController controller) {
          return Container(
            height: 45,
            width: 335,
            decoration: BoxDecoration(
              color: widget.barColor,
              borderRadius: BorderRadius.circular(17),
            ),
            child: TextField(
              controller: controller,
              readOnly: true,
              onTap: controller.openView,
              decoration: InputDecoration(
                hintText: "Search products",
                hintStyle: const TextStyle(fontFamily: "Outfit"),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8.0,
                ),
                suffixIcon: IconButton(
                  onPressed: controller.openView,
                  icon: const Icon(Icons.search_sharp),
                ),
              ),
            ),
          );
        },
        suggestionsBuilder:
            (BuildContext context, SearchController controller) {
              final query = controller.text.trim().toLowerCase();

              final matchingRecent = _searchResultController.recentSearches
                  .where((item) => item.toLowerCase().contains(query))
                  .toList();

              final matchingProducts = _searchResultController
                  .getSuggestions(query)
                  .where(
                    (item) => !matchingRecent.any(
                      (recent) => recent.toLowerCase() == item.toLowerCase(),
                    ),
                  )
                  .toList();

              if (matchingRecent.isEmpty && matchingProducts.isEmpty) {
                return [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      query.isEmpty
                          ? "Type to search products..."
                          : "Press search to find \"$query\"",
                      style: const TextStyle(
                        fontFamily: "Outfit",
                        fontSize: 16,
                        color: greyBlack,
                      ),
                    ),
                  ),
                ];
              }

              return [
                ...matchingRecent.map(
                  (recentItem) => ListTile(
                    leading: const Icon(Icons.history, color: greyBlack),
                    title: Text(
                      recentItem,
                      style: const TextStyle(
                        fontFamily: "Outfit",
                        fontSize: 18,
                        color: black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    onTap: () {
                      controller.closeView(recentItem);
                      _searchResultController.onSearchSubmitted(recentItem);
                    },
                  ),
                ),
                ...matchingProducts.map(
                  (item) => ListTile(
                    leading: const Icon(Icons.search_sharp),
                    title: Text(
                      item,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: "Outfit",
                        fontSize: 18,
                        color: black,
                      ),
                    ),
                    onTap: () {
                      controller.closeView(item);
                      _searchResultController.onSearchSubmitted(item);
                    },
                  ),
                ),
              ];
            },
      ),
    );
  }
}
