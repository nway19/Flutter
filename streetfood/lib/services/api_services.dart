import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/shop.dart';

Future <List<Shop>> getShops() async{
  final response = await http.get(
    Uri.parse('https://script.googleusercontent.com/macros/echo?user_content_key=AUkAhnRuiPpTM-z5GN945hBzzuSwTGeOi9A312pQkjXYhBqbMD_iUGcl8zaEYLHigz5RWdjnDEuFLh_CeurTuvmkERL1n2HSALX64OHp2507eP3fuNJtlgkdD4K0iKXPgTSZR2L1VUmNB9PH6aIE-vnYoKu4Mi-9m202YSj78vIpzRvDlQWN6Rz4j0c5hz8VuVcwv3qMyZ7NjLfijDnLLqIxPkC6Q0IexZQdP6gKQa99ZOO1xtsLDF01NNc8aQ8v5nMt8cxjPEua9Vmko_DklnX90xCvFZ3EFg&lib=M_-t5mO69OM5SvUNYSSUFBEr42bk3AbbU'),
  );

  if(response.statusCode != 200){
    throw Exception("Failed to load data"); 
  }

  final body =  jsonDecode(response.body);
  final List data = body['data'];
  return data.map((e)=>Shop.fromJSON(e)).toList();
}