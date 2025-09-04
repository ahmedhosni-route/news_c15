import 'package:flutter/material.dart';
import 'package:news_c15/core/models/category_model.dart';

import '../../../core/theme/app_colors.dart';

class CardWidget extends StatefulWidget {
  CategoryModel category;
  bool isLeft;
  Function() onDrag;
  CardWidget({super.key, required this.category, required this.isLeft,required this.onDrag});

  @override
  State<CardWidget> createState() => _CardWidgetState();
}

class _CardWidgetState extends State<CardWidget> {
  Offset offset = Offset(0, 0);
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(4),
      decoration: BoxDecoration(
          color: AppColors.white, borderRadius: BorderRadius.circular(16)),
      height: 200,
      child: Row(
        textDirection: widget.isLeft ? TextDirection.ltr : TextDirection.rtl,
        children: [
          Expanded(
              child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    widget.category.image,
                    fit: BoxFit.cover,
                    height: 200,
                  ))),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  widget.category.name,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                Container(
                  // padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(80),
                    color: AppColors.black.withOpacity(0.5),
                  ),
                  child: Row(
                    textDirection:
                        widget.isLeft ? TextDirection.ltr : TextDirection.rtl,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "View All",
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                      Transform.translate(
                        offset: offset,
                        child: GestureDetector(
                          onHorizontalDragEnd: (details) {
                            offset = Offset(0, 0);
                            setState(() {});
                            widget.onDrag();
                          },
                          onHorizontalDragUpdate: (details) {
                            if(!widget.isLeft){
                              if(offset.dx >= 80){
                                return;
                              }
                              offset += details.delta;
                              setState(() {

                              });
                            }else{
                              if(offset.dx <= -80){
                                return;
                              }
                              offset += details.delta;
                              setState(() {

                              });
                            }

                          },
                          child: CircleAvatar(
                            backgroundColor: AppColors.black,
                            radius: 24,
                            child: Icon(
                              widget.isLeft
                                  ? Icons.arrow_back_ios_new_rounded
                                  : Icons.arrow_forward_ios_rounded,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
