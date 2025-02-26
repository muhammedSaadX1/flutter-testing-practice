import 'package:dio/dio.dart';

import 'model/Album.dart';

class ApiManager{
  static late Dio dio;
  static init(){
    dio = Dio(
      BaseOptions(
        baseUrl: "https://jsonplaceholder.typicode.com"
      )
    );
  }

  static Future<Album> getAlbums()async{
    var response = await dio.get("/albums/1");
    if(response.statusCode==200){
      return Album.fromJson(response.data);
    }else{
      throw Exception("Not found");
    }
  }
}