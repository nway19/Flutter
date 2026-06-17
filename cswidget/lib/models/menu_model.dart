class Menu{
  final String name;
  final String category;
  final double price;
  final String img;

  Menu({
    required this.name,
    required this.category,
    required this.price,
    required this.img
  });
}


List<Menu> menus = [
  Menu(
    name: 'Tomato Mozzarella Pizza', 
    category: 'Pizza', 
    price: 400, 
    img: 'https://cdn.pixabay.com/photo/2020/06/08/16/49/pizza-5275191_1280.jpg'
  ),
  Menu(
    name: 'Onion Mushroom Pizza', 
    category: 'Pizza', 
    price: 400, 
    img: 'https://media.istockphoto.com/id/1258145976/photo/paneer-pizza.jpg?s=612x612&w=0&k=20&c=Ji8i_y0GKfV3cTYHQzaRLtfdr-1P0AbOJGvqX-1TFG4='
  ),
  Menu(
    name: 'Cheese Burn Pizza', 
    category: 'Pizza', 
    price: 400, 
    img: 'https://media.istockphoto.com/id/2190287269/photo/classic-margherita-pizza-without-additional-toppings-on-the-table-served-in-a-restaurant.jpg?s=612x612&w=0&k=20&c=WQq2U_mJntSJ4s5SXQWxZatZCazS7Deq-Wv2KD6jq2w='
  ),
  Menu(
    name: 'Hawaii Pizza with Rich Ham', 
    category: 'Pizza', 
    price: 400, 
    img: 'https://media.istockphoto.com/id/482819104/photo/hawaiian-pizza-isolated-on-a-white-background.jpg?s=612x612&w=0&k=20&c=pFcaal3N67u0OklqPBFwzo7NWLEkSVav2ZtDCUXQGsI='
  ),

  Menu(
    name: 'Tomyum Grilled Fish',
    category: 'Steak & Fish',
    price: 500,
    img: 'https://cdn.pixabay.com/photo/2025/03/06/12/02/food-9450715_1280.jpg'
  ),
  Menu(
    name: 'Fresh Lamb Steak', 
    category: 'Steak & Fish', 
    price: 800, 
    img: 'https://cdn.pixabay.com/photo/2025/03/06/12/02/food-9450718_1280.jpg'
  ),
  Menu(
    name: 'Tomato Pork Steak', 
    category: 'Steak & Fish', 
    price: 800, 
    img: 'https://cdn.pixabay.com/photo/2025/03/06/12/02/food-9450720_1280.jpg'
  ),
  Menu(
    name: 'Beef Steak', 
    category: 'Steak & Fish', 
    price: 800, 
    img: 'https://cdn.pixabay.com/photo/2025/03/06/12/02/food-9450717_1280.jpg'
  ),

  Menu(
    name: 'French Fried Set', 
    category: 'Fried', 
    price: 100, 
    img: 'https://media.istockphoto.com/id/1018455976/photo/variety-of-beer-snack.jpg?s=612x612&w=0&k=20&c=fFNIdc654HIJMGTbwBT33wD4RUmAus_FR-GJPdQqXNw='
  ),
  Menu(
    name: 'Korean Spicy Chicken', 
    category: 'Fried', 
    price: 300, 
    img: 'https://media.istockphoto.com/id/1285462667/photo/fried-chicken-wings-with-sweet-chili-sauce-on-white-paper.jpg?s=612x612&w=0&k=20&c=pQgXFNW-BUEi5lT_b6sahe7y3OUoOtA0CQ89yvfvBas='
  ),
  Menu(
    name: 'Shrimp Tempura', 
    category: 'Fried', 
    price: 300, 
    img: 'https://media.istockphoto.com/id/2228517024/photo/tempura-shrimp-with-chili-sauce-on-a-black-plate-dark-grey-background-close-up.jpg?s=612x612&w=0&k=20&c=x2mxiotXSixEe5-swM2vnUT0X6_vrofj8YqKrtjiVp0='
  ),
  Menu(
    name: 'Vegetable Fried', 
    category: 'Fried', 
    price: 400, 
    img: 'https://media.istockphoto.com/id/1580871047/photo/turkish-style-mixed-vegetable-fried.jpg?s=612x612&w=0&k=20&c=9YLpQWBifJk6i_OjKa27gOhLy8st-RWTp1JZfd05GZQ='
  ),

  Menu(
    name: 'Spicy Shrimp Pasta', 
    category: 'Pasta', 
    price: 600, 
    img: 'https://media.istockphoto.com/id/2169970437/photo/pasta-with-shrimps-tomatoes-and-cheese-healthy-eating-italian-food.jpg?s=612x612&w=0&k=20&c=ISLwxvWO52FPqQamNtu0up3EwMfKlx6G8t2wanNlxwA='
  ),

  Menu(
    name: 'Italian Pasta with Clams',
    category: 'Pasta', 
    price: 650, 
    img: 'https://media.istockphoto.com/id/1154111559/photo/italian-pasta-with-clams.jpg?s=612x612&w=0&k=20&c=Oxi5UbeWL7SDhS0IyMU-mb0FYymUiVzdqQAh2X_XIp0='
  ),

  Menu(
    name: 'Carbonara with Ham Pasta',
    category: 'Pasta', 
    price: 650, 
    img: 'https://media.istockphoto.com/id/1408639620/photo/classic-italian-pasta-carbonara-on-white-plate-wooden-tabletop-rustic-style-top-view-copy.jpg?s=612x612&w=0&k=20&c=U4VX-_CRMQ32J7Uv3pYsdqEOryb2yokSYhvfgJ7U4Qk='
  ),
  Menu(
    name: 'Meet Ball Pasta',
    category: 'Pasta', 
    price: 650, 
    img: 'https://media.istockphoto.com/id/1344241923/photo/spaghetti-with-meatballs-and-tomato-sauce-italian-pasta.jpg?s=612x612&w=0&k=20&c=ZoHHhL0y_MQVs0DhIW4uohqAQkY8fpoP-F8jai_8XVs='
  ),

  
];