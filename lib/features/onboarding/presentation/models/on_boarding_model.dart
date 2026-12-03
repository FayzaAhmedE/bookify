class OnBoardingModel {
  final String imgPath;
  final String title;
  final String subtitle;

  OnBoardingModel({
    required this.imgPath,
    required this.title,
    required this.subtitle,
  });

}

List<OnBoardingModel> kOnBoardingPages = [
    OnBoardingModel(
      imgPath: 'assets/images/on_boarding2.png',
      title: 'A world of stories awaits',
      subtitle: 'Discover books from different genres and find your next favorite read.',
    ),
    OnBoardingModel(
      imgPath: 'assets/images/on_boarding2_2.png',
      title: 'More than just a book cover',
      subtitle: 'Explore book details, authors, descriptions, and ratings.',
    ),
    OnBoardingModel(
      imgPath: 'assets/images/on_boarding3.png',
      title: 'Your next chapter starts here',
      subtitle: 'Search for books and discover recommendations that match your interests.',
    ),
  ];
