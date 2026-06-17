class User {
  
  String login;
  String avatar_url;
  String html_url;

  User({
    required this.login,
    required this.avatar_url,
    required this.html_url

  });

  factory User.fromJson(Map<String,dynamic> json){
    return User(
      login: json['login'], 
      avatar_url: json['avatar_url'], 
      html_url: json['avatar_url']
      
    );
  }

}
