import 'package:dio/dio.dart';

class ApiService {

  final Dio dio = Dio();

  Future<List<dynamic>> obtenerDatos() async {

    final response = await dio.get(

      'https://jsonplaceholder.typicode.com/users',

    );

    return response.data;

  }

}