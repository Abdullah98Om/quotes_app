import 'package:flutter/material.dart';
import 'package:quotes_app/core/theme/app_color.dart';
import 'package:quotes_app/core/util/constant.dart';
import 'package:quotes_app/data/model/quote_model.dart';

class QuoteCardWidget extends StatelessWidget {
  const QuoteCardWidget({super.key, required this.img, required this.quote});
  final bool img;
  final QuoteModel quote;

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
          if (img)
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
                  quote.content,

                  maxLines: 3,

                  overflow: TextOverflow.ellipsis,

                  style: TextStyle(
                    color: !img ? AppColor.primaryColor : Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: MediaQuery.sizeOf(context).width,
                  child: Text(
                    "- ${quote.author}",

                    maxLines: 1,
                    textAlign: TextAlign.end,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: !img
                          ? AppColor.grayColor
                          : Colors.white.withValues(alpha: 0.8),
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const Icon(Icons.favorite, color: AppColor.grayColor),
                    const SizedBox(width: 8),
                    const Icon(Icons.share, color: AppColor.grayColor),
                  ],
                ),
              ],
            ),
          ),

          Positioned(
            top: 16,
            left: 16,
            child: Text(
              '"',
              maxLines: 3,
              overflow: TextOverflow.ellipsis,

              style: TextStyle(
                color: !img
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
