class Category {
  final int id;
  final String name;
  final String icon_url;
  final String img_url;

  Category({
    required this.id,
    required this.name,
    required this.img_url,
    required this.icon_url
  });
} 

List<Category> categories = [
  Category(
    id: 1,
    name: 'Pizza',
    icon_url: 'https://cdn.pixabay.com/photo/2023/08/12/02/42/ai-generated-8184596_1280.png',
    img_url: 'https://cdn.pixabay.com/photo/2017/05/05/16/42/session-2287673_1280.jpg'
  ),
  Category(
    id: 2,
    name: 'Fried' , 
    icon_url: 'https://cdn.pixabay.com/photo/2023/07/19/21/07/ai-generated-8137867_1280.png',
    img_url: 'https://cdn.pixabay.com/photo/2021/11/08/13/10/french-fries-6779069_1280.jpg'
  ),
  Category(
    id: 3,
    name: 'Steak & Fish', 
    icon_url: 'https://cdn.pixabay.com/photo/2023/08/12/02/44/steak-8184606_1280.png',
    img_url: 'https://cdn.pixabay.com/photo/2018/09/14/11/12/food-3676796_1280.jpg'
  ),
  Category(
    id: 4,
    name: 'Pasta', 
    icon_url: 'https://cdn.pixabay.com/photo/2023/07/16/20/49/ai-generated-8131440_1280.png',
    img_url: 'https://cdn.pixabay.com/photo/2021/10/26/18/30/pasta-6744843_1280.jpg'
  )
];