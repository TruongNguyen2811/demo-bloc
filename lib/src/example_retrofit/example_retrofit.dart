
import 'package:dio/dio.dart' hide Headers;
import 'package:json_annotation/json_annotation.dart';
import 'package:retrofit_custom/retrofit.dart';

part 'example_retrofit.g.dart';

@RestApi(baseUrl: "https://5d42a6e2bc64f90014a56ca0.mockapi.io/api/v1/")
abstract class RestClient {
  factory RestClient(Dio dio, {String baseUrl}) = _RestClient;

  // @GET("/tasks/{id}")
  // Future<ApiResult<Task?>> getNestApiResultGenericsInnerTypeNullable();

  @UPDATE("/tasks/{id}")
  Future<HttpResponse<List<String?>>> getNestAutoCastBasicInnerTypeNullable(
    @Body() @Encrypt() Task task,
  );

  @GET("/tasks/{id}")
  Future<HttpResponse<List<String?>>> getAutoCastBasicInnerTypeNullable();

  @GET("/tasks/{id}")
  Future<List<String?>> getBasicInnerTypeNullable();
}

@JsonSerializable()
class Task {
  String id;
  String name;
  String avatar;
  String createdAt;

  Task(
      {required this.id,
        required this.name,
        required this.avatar,
        required this.createdAt});

  factory Task.fromJson(Map<String, dynamic> json) => _$TaskFromJson(json);

  Map<String, dynamic> toJson() => _$TaskToJson(this);
}