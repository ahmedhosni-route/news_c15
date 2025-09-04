import 'package:flutter/material.dart';

import '../../../core/models/category_model.dart';
import '../../../core/theme/app_colors.dart';
import '../widgets/card_widget.dart';

class CategoryScreen extends StatelessWidget {
  Function(CategoryModel) onTap;
   CategoryScreen({super.key,required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Text(
            "Good Morning\nHere is Some News For You",
            style: TextStyle(color: AppColors.white, fontSize: 24),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: CategoryModel.categories.length,
              itemBuilder: (context, index) {
                return CardWidget(
                  onDrag: () {
                    onTap(CategoryModel.categories[index]);
                  },
                  category: CategoryModel.categories[index],
                  isLeft: index % 2 == 0,
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
