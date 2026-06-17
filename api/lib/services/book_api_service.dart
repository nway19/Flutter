import 'dart:convert';
import 'package:http/http.dart' as http_book;
import '../models/book.dart';

Future<List<Book>> getbooks() async{
  final response = await http_book.get(
    Uri.parse('https://script.googleusercontent.com/macros/echo?user_content_key=AUkAhnQBLH_C0upTul7rge7zTZK2r4UPtL9EGm5BAcUnEmGiXqxOZEXGUFah78IXpTzIe5BMfuOHfxDI8W1e9k6UYyrGfjsiEwHCWIzTHQIHzgE54FWJcL5dvlliGNr-sOnjjlzsXQjbZNapfnXQvCO_VmOQTIJL0xBChfi1iDsq_AHUJNc7atz8Qee0fRgmRoeW6itnWChSTuhWlwdcdXc49D8agnvQ9tgnWYP_ahH4QhZA3vpNGMK_l1CARkTdqwws5bAPloTDGmIq9oG2AoFZHcZsQ1N10w&lib=MXRkWiHRV_D9X-f756TLFgjTawgCSwanj')
  );
  if(response.statusCode != 200){
    throw Exception('Failed to load error');
  }
  final List data = jsonDecode(response.body);
  return data.map((e)=>Book.fromJSON(e)).toList();
}