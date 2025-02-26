import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_testing_practice/core/ApiManager.dart';
import 'package:flutter_testing_practice/core/model/Album.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'album_test.mocks.dart';

@GenerateMocks([Dio])
void main(){
  group("fetch album", () {
    late Dio dioTest;
    setUpAll((){
      dioTest = MockDio();
      dioTest.options  = BaseOptions(
          baseUrl: "https://jsonplaceholder.typicode.com"
      );
      ApiManager.dio = dioTest;
    });
    test("returns successful data", () async {
      when(
        dioTest.get("/albums/1")
      ).thenAnswer((realInvocation)async => Response(requestOptions: RequestOptions(),statusCode:200,data: {
        "userId": 1,
        "id": 1,
        "title": "quidem molestiae enim"
      } ));

      expect(await ApiManager.getAlbums(), isA<Album>());
    });
    test("returns failed data", (){

      when(dioTest.get("/albums/1")).thenAnswer((realInvocation)async => Response(
          requestOptions: RequestOptions(),
          statusCode: 404,

      )
      );

      expect(ApiManager.getAlbums(), throwsException);

    });
  });
}