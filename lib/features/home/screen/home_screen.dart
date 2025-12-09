import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/common/styles/global_text_style.dart';
import '../../../core/utils/constants/colors.dart';
import '../../../core/utils/constants/image_path.dart';
import '../../../routes/app_routes.dart';
import '../../notification/screen/notification_screen.dart';
import '../controller/home_controller.dart';
import '../widget/feature_card.dart';
import '../widget/category_item.dart';
import '../widget/recommended_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.linearGradient),
        child: Obx(
          () => SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 72),

                /// Greeting
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          /// Profile Image
                          const CircleAvatar(
                            backgroundImage: AssetImage(ImagePath.user),
                            radius: 22,
                          ),
                          const SizedBox(width: 8),

                          /// Greeting Texts
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    controller.getGreetingText(),
                                    style: getTextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    "Alex",
                                    style: getTextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              Text(
                                "Ready for your mindful moment?",
                                style: getTextStyle(
                                  fontSize: 14,
                                  color: Colors.black54,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),

                      /// Notification Icon
                      Container(
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(200, 255, 255, 255),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: IconButton(
                          icon: Icon(
                            Icons.notifications,
                            color: AppColors.primary,
                            size: 28,
                          ),
                          onPressed: () {
                            Get.to(NotificationScreen());
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                /// Feature Card
                if (controller.featureCard.value != null)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: FeatureCard(
                      data: controller.featureCard.value!,
                      onTap: () {
                        // Get.to(PlayMusicScreen());
                      },
                    ),
                  ),

                // else
                //   Padding(
                //     padding: const EdgeInsets.symmetric(horizontal: 16.0),
                //     child: Container(
                //       height: 168,
                //       decoration: BoxDecoration(
                //         color: Colors.white.withValues(alpha: 0.7),
                //         borderRadius: BorderRadius.circular(16),
                //       ),
                //       child: const Center(
                //         child: CircularProgressIndicator(
                //           valueColor: AlwaysStoppedAnimation<Color>(
                //             Colors.green,
                //           ),
                //         ),
                //       ),
                //     ),
                //   ),
                const SizedBox(height: 8),

                const SizedBox(height: 8),

                /// Explore Categories
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text(
                    "Explore Categories",
                    style: getTextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: GridView.builder(
                    padding: EdgeInsets.fromLTRB(0, 16, 0, 0),
                    itemCount: controller.categories.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 1.1,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                        ),
                    itemBuilder: (context, index) {
                      return CategoryItem(
                        data: controller.categories[index],
                        onTap: () {
                          if (controller.categories[index].title ==
                              "Meditations") {
                            // Get.to(
                            //   () => const MeditationScreen(hideBack: true),
                            // );
                          }
                          if (controller.categories[index].title == "Sleep") {
                            // Get.to(() => const SleepScreen(hideBack: true));
                          }
                          if (controller.categories[index].title == "Music") {
                            Get.toNamed(AppRoute.musicScreen);
                          }
                          if (controller.categories[index].title ==
                              "Spiritual") {
                            Get.toNamed(AppRoute.spiritual);
                          }
                        },
                      );
                    },
                  ),
                ),

                const SizedBox(height: 20),

                /// Recommended
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Recommended for you",
                        style: getTextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                SizedBox(
                  height: 180,
                  child: ListView.builder(
                    padding: EdgeInsets.only(left: 16.0, right: 0),
                    scrollDirection: Axis.horizontal,
                    itemCount: controller.recommended.length,
                    itemBuilder: (context, index) {
                      return RecommendedCard(
                        data: controller.recommended[index],
                        onTap: () {
                          Get.toNamed(AppRoute.playMusicScreen);
                        },
                      );
                    },
                  ),
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
