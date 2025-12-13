import 'package:flutter/material.dart';
import 'package:quotes_app/core/theme/app_color.dart';
import 'package:quotes_app/core/util/constant.dart';

class QuoteCardWidget extends StatelessWidget {
  const QuoteCardWidget({super.key, required this.index});
  final int index;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      width: MediaQuery.sizeOf(context).width,
      margin: EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: AppColor.cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        children: [
          if (index % 2 == 0)
            ClipRRect(
              borderRadius: BorderRadius.circular(16),

              child: Image.asset(
                AppImage.img1,
                fit: BoxFit.contain,
                width: MediaQuery.sizeOf(context).width,
              ),
            ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  '"If someone betrays you once, it\'s their fault; if they betray you twice, it\'s your fault."',

                  maxLines: 3,

                  overflow: TextOverflow.ellipsis,

                  style: TextStyle(
                    color: index % 2 != 0
                        ? AppColor.primaryColor
                        : Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 16),
                SizedBox(
                  width: MediaQuery.sizeOf(context).width,
                  child: Text(
                    "- Invalid faker method",

                    maxLines: 1,
                    textAlign: TextAlign.end,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: index % 2 != 0
                          ? AppColor.grayColor
                          : Colors.white.withValues(alpha: 0.8),
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Icon(Icons.favorite, color: AppColor.grayColor),
                    SizedBox(width: 8),
                    Icon(Icons.share, color: AppColor.grayColor),
                  ],
                ),
              ],
            ),
          ),

          if (index % 2 != 0)
            Positioned(
              top: 16,
              left: 16,
              child: Text(
                '"',

                maxLines: 3,

                overflow: TextOverflow.ellipsis,

                style: TextStyle(
                  color: index % 2 != 0
                      ? AppColor.primaryColor.withValues(alpha: 0.3)
                      : Colors.white,
                  fontSize: 50,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
