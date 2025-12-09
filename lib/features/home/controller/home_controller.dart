import 'package:get/get.dart';
import '../../../core/utils/constants/image_path.dart';
import '../model/feature_card_model.dart';
import '../model/category_model.dart';
import '../model/recommended_model.dart';

class HomeController extends GetxController {
  var featureCard = Rxn<FeatureCardModel>();
  var categories = <CategoryModel>[].obs;
  var recommended = <RecommendedModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadHomeData();
  }

  String getGreetingText() {
    final hour = DateTime.now().hour;

    if (hour >= 5 && hour < 12) {
      return "Good morning,";
    } else if (hour >= 12 && hour < 17) {
      return "Good afternoon,";
    } else if (hour >= 17 && hour < 21) {
      return "Good evening,";
    } else {
      return "Time to unwind,";
    }
  }

  void loadHomeData() async {
    // await Future.delayed(
    //   const Duration(milliseconds: 500),
    // ); // simulate API call

    featureCard.value = FeatureCardModel(
      title: "Morning Mindfulness",
      description:
          "Start your day with clarity and intention through this 10 minute guided meditation.",
      duration: "10 min",
      level: "Beginner",
      buttonText: "Start",
      image: "assets/images/morning.png",
    );

    categories.value = [
      CategoryModel(
        title: "Meditations",
        description: "Mindful moments for clarity",
        icon: ImagePath.meditation,
      ),
      CategoryModel(
        title: "Sleep",
        description: "Peaceful rest for your mind",
        icon: ImagePath.sleep,
      ),
      CategoryModel(
        title: "Music",
        description: "Soothing sounds & melodies",
        icon: ImagePath.music,
      ),
      CategoryModel(
        title: "Spiritual",
        description: "Your mindfulness",
        icon: ImagePath.spiritual,
      ),
    ];

    recommended.value = [
      RecommendedModel(
        title: "Sunset Breath",
        type: "Guided",
        duration: "10 min",
        image: ImagePath.sunset,
        icon: ImagePath.guided,
      ),
      RecommendedModel(
        title: "Starry Night",
        type: "Sleep",
        duration: "12 min",
        image: ImagePath.starry,
        icon: ImagePath.guided,
      ),
      RecommendedModel(
        title: "Calm Waves",
        type: "Music",
        duration: "8 min",
        image: ImagePath.sunset,
        icon: ImagePath.guided,
      ),
    ];
  }

  @override
  void onClose() {
    featureCard.close();
    categories.clear();
    recommended.clear();
    super.onClose();
  }
}
