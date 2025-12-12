import 'dart:io';
import 'package:dio/dio.dart';

class UploadImageRemoteDatasource {
  final Dio dio;
  UploadImageRemoteDatasource(this.dio);

  Future<String> uploadProfileImage(File image) async {
    String fileName = image.path.split('/').last;

    FormData formData = FormData.fromMap({
      "file": await MultipartFile.fromFile(image.path, filename: fileName),
    });

    final response = await dio.post(
      "/api/upload/profile-image",
      data: formData,
      options: Options(contentType: "multipart/form-data"),
    );

    return response.data["imageUrl"]; 
  }
}
