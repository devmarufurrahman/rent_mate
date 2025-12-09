import 'package:flutter/material.dart';
import '../../../../core/common/styles/global_text_style.dart';
import '../../../../core/common/widgets/custom_button.dart';
import '../../../core/utils/constants/colors.dart';
import '../../../core/utils/constants/icon_path.dart';
import '../../../core/utils/constants/image_path.dart';
import '../model/feature_card_model.dart';

class FeatureCard extends StatelessWidget {
  final FeatureCardModel data;
  final VoidCallback onTap;

  const FeatureCard({super.key, required this.data, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 168,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        image: DecorationImage(
          image: AssetImage(ImagePath.featureBG),
          scale: 0.7,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          /// Row -> (Title + Description) + Image
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data.title,
                      style: getTextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      data.description,
                      style: getTextStyle(fontSize: 13, color: Colors.black54),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Image.asset(ImagePath.welcome, width: 88, height: 76),
            ],
          ),

          /// Row -> Duration + Level + Button
          Row(
            children: [
              Image.asset(
                IconPath.time,
                width: 13,
                height: 13,
                color: AppColors.secondary,
              ),
              const SizedBox(width: 4),
              Text(data.duration, style: getTextStyle(fontSize: 12)),
              const SizedBox(width: 12),
              Image.asset(
                IconPath.headphone,
                width: 13,
                height: 13,
                color: AppColors.primary,
              ),
              const SizedBox(width: 4),
              Text(data.level, style: getTextStyle(fontSize: 12)),
              const Spacer(),
              CustomButton(
                text: data.buttonText,
                onPressed: onTap,
                height: 32,
                width: 80,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
