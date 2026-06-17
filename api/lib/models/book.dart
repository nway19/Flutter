class Book{
  String book_name;
  String book_page;
  String book_size;
  String book_img;
  String book_download;
  String book_read;

  Book({
    required this.book_name,
    required this.book_size,
    required this.book_img,
    required this.book_download,
    required this.book_read,
    required this.book_page
  });

  factory Book.fromJSON(Map<String,dynamic> json){
    return Book(
      book_name: json['name'],
      book_size: json['mb'], 
      book_img: json['icon'], 
      book_download: json['read'], 
      book_read: json['down'],
      book_page: json['page']
      
    );
  }
}