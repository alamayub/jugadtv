import 'package:flutter/material.dart';

import '../providers/iptv_providers.dart';
import './generic/data_view_widget.dart';

class CategoriesListWidget extends StatelessWidget {
  const CategoriesListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return DataViewWidget(
      provider: categoriesListprovider,
      dataBuilder: (data) {
        return ListView.builder(
          itemCount: data.length,
          itemBuilder: (context, index) {
            final category = data[index];
            return ListTile(
              dense: true,
              leading: CircleAvatar(child: Text('${index + 1}')),
              title: Text('${category.name} - ${category}'),
              subtitle: Text(category.description),
            );
          },
        );
      },
    );
  }
}
