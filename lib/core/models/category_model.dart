class CategoryModel {
  String id;
  String name;
  String image;
  CategoryModel({required this.id, required this.name, required this.image});

  static List<CategoryModel> categories = [
    CategoryModel(
        id: 'general', name: 'General', image: 'assets/images/General.png'),
    CategoryModel(
        id: 'business', name: 'Business', image: 'assets/images/busniess.png'),
    CategoryModel(
        id: 'sports', name: 'Sports', image: 'assets/images/Sports.png'),
    CategoryModel(
        id: 'entertainment',
        name: 'Entertainment',
        image: 'assets/images/Entertainment.png'),
    CategoryModel(
        id: 'health', name: 'Health', image: 'assets/images/Health.png'),
    CategoryModel(
        id: 'science', name: 'Science', image: 'assets/images/Science.png'),
    CategoryModel(
        id: 'technology',
        name: 'Technology',
        image: 'assets/images/Technology.png'),
  ];
}
