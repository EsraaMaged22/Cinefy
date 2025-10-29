import 'package:dio/dio.dart';

class DioClient{
  final Dio _dio=Dio(
    BaseOptions());
 DioClient(){
   _dio.interceptors.add(InterceptorsWrapper(onRequest: (options,handler){
     final token ='israaToken';
     if(token.isNotEmpty)
       {
         options.headers['Authorization']='Bearer $token';
       }
     return handler.next(options);
   }
   ));
 }
 Dio get dio => _dio;
}