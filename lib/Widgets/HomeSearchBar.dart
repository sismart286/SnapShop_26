import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:snapshop/Config/Colors.dart';
import 'package:snapshop/Controllers/SearchResultController.dart';

class HomeSearchBar extends StatelessWidget {
  final Color? barColor;
  const HomeSearchBar({super.key, this.barColor = extraLightGrey});

  static const List<String> _products = [];

  @override
  Widget build(BuildContext context) {
    final SearchResultController searchResultController = Get.put(
      SearchResultController(),
      permanent: true,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: SearchAnchor(
        // CHANGED: Removed searchController property so each SearchAnchor attaches & manages its own controller
        textInputAction: TextInputAction.search,
        viewHintText: "Search products",
        viewBackgroundColor: white,
        viewOnSubmitted: (String value) {
          // CHANGED: Close the active SearchAnchor route overlay before navigating/searching
          Navigator.of(context).pop();
          searchResultController.onSearchSubmitted(value);
        },
        builder: (BuildContext context, SearchController controller) {
          return Container(
            height: 45,
            width: 335,
            decoration: BoxDecoration(
              color: barColor,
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

              final matchingRecent = searchResultController.recentSearches
                  .where((item) => item.toLowerCase().contains(query))
                  .toList();

              final matchingProducts = _products
                  .where(
                    (item) =>
                        item.toLowerCase().contains(query) &&
                        !matchingRecent.any(
                          (recent) =>
                              recent.toLowerCase() == item.toLowerCase(),
                        ),
                  )
                  .toList();

              if (matchingRecent.isEmpty && matchingProducts.isEmpty) {
                return [
                  const Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      "No products found",
                      style: TextStyle(fontFamily: "Outfit", fontSize: 16),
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
                      style: TextStyle(
                        fontFamily: "Outfit",
                        fontSize: 18,
                        color: black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    // CHANGED: Close using the local 'controller' from suggestionsBuilder
                    onTap: () {
                      controller.closeView(recentItem);
                      searchResultController.onSearchSubmitted(recentItem);
                    },
                  ),
                ),
                ...matchingProducts.map(
                  (item) => ListTile(
                    leading: const Icon(Icons.search_sharp),
                    title: Text(
                      item,
                      style: TextStyle(
                        fontFamily: "Outfit",
                        fontSize: 18,
                        color: black,
                      ),
                    ),
                    // CHANGED: Close using the local 'controller' from suggestionsBuilder
                    onTap: () {
                      controller.closeView(item);
                      searchResultController.onSearchSubmitted(item);
                    },
                  ),
                ),
              ];
            },
      ),
    );
  }
}
