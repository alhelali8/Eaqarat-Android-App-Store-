import 'package:eaqarat/domain/entity/area.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/parse_route.dart';

class AreaSearchDelegate extends SearchDelegate<int?> {
  final List<Area> areas;

  AreaSearchDelegate(this.areas);

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: Icon(Icons.clear),
        onPressed: () {
          if (query.isEmpty) {
            close(context, null);
          } else {
            query = '';
            showSuggestions(context);
          }
        },
      )
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: Icon(Icons.arrow_back),
      onPressed: () => close(context, null),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return Center(
      child: Text(
        query,
        style: TextStyle(
          color: Colors.black,
          fontSize: 64,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final List<String> suggestions = areas
        .where((area) {
          final areaLower = area.name.toLowerCase();
          final queryLower = query.toLowerCase();

          return areaLower.contains(queryLower);
        })
        .map((e) => e.name)
        .toList();

    return buildSuggestionsSuccess(suggestions);
  }

  Widget buildSuggestionsSuccess(List<String> suggestions) {
    return ListView.builder(
      itemCount: suggestions.length,
      itemBuilder: (context, index) {
        return ListTile(
            onTap: () {
              query = suggestions[index];
              close(
                  context, areas.firstWhereOrNull((e) => e.name == query)?.id);
            },
            title: Text(
              suggestions[index],
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ));
      },
    );
  }
}
