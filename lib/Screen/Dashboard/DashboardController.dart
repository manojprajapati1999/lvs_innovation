
import 'package:get/get.dart';

class DashboardController extends GetxController {
  // Bottom navigation
  int selectedBottomBarIndex = 2;

  // Header category selection state
  String activeCategory = "Stream";

  // Filter country selection state
  String activeFilter = "Global";

  // List streams
  final List<StreamModel> streams = const [
    StreamModel(
      name: "Sofia Chen",
      image: "assets/images/streamer_blonde_field.png",
      flag: "🇵🇭",
      views: "8.2K",
    ),
    StreamModel(
      name: "Sophia",
      image: "assets/images/streamer_brunette.png",
      flag: "🇮🇳",
      views: "12.4K",
    ),
    StreamModel(
      name: "Clara Vance",
      image: "assets/images/streamer_dark_hair.png",
      flag: "🇧🇷",
      views: "5.1K",
    ),
    StreamModel(
      name: "Elsa Hosk",
      image: "assets/images/streamer_blonde_forest.png",
      flag: "🇵🇭",
      views: "9.7K",
    ),
    StreamModel(
      name: "Sofia Chen",
      image: "assets/images/streamer_blonde_field.png",
      flag: "🇵🇭",
      views: "8.2K",
    ),
    StreamModel(
      name: "Sophia",
      image: "assets/images/streamer_brunette.png",
      flag: "🇮🇳",
      views: "12.4K",
    ),
  ];

  // List of country filter items
  final List<Map<String, String>> filters = const [
    {"name": "Global", "flag": "🌐"},
    {"name": "India", "flag": "🇮🇳"},
    {"name": "Philippines", "flag": "🇵🇭"},
    {"name": "Brazil", "flag": "🇧🇷"},
    {"name": "Vietnam", "flag": "🇻🇳"},
  ];

  // Set Bottom Bar Index
  void setBottomBarIndex(int index) {
    if(selectedBottomBarIndex != index) {
      selectedBottomBarIndex = index;
      update();
    }
  }

  // Set Category
  void changeCategory(String category) {
    if(activeCategory != category) {
      activeCategory = category;
      update();
    }
  }

  // Set Filter
  void changeFilter(String filter) {
    if(activeFilter != filter) {
      activeFilter = filter;
      update();
    }
  }
}

class StreamModel {
  final String name;
  final String image;
  final String flag;
  final String views;

  const StreamModel({
    required this.name,
    required this.image,
    required this.flag,
    required this.views,
  });
}
