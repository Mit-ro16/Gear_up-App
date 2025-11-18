import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/constants/api_constants.dart';
import 'package:garage_spare_parts_application/core/network/dio_client.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/data/model/member_model.dart';

class MemberRemoteDataSource {

  MemberRemoteDataSource(this.dioClient);
  final DioClient dioClient;

  Future<Either<Failure, List<MemberModel>>> getAllMembers() async {
    final response = await dioClient.getRequest(ApiConstants.getAllMembers);


// TODO(Mitali): with this pattern, you'll have to fold it a second time in the bloc.
// so fold it once, in the bloc. Add a response parser to the dioclient requests.

  // do something like this below, add a response parser here
  
  //   @override
  // Future<Either<Failure, ReportAnIssueResponseModel>> reportAnIssue({
  //   required final ReportAnIssueRequestModel reportAnIssueRequest,
  // }) async {
  //   return _httpApiClient.request<ReportAnIssueResponseModel>(
  //     url: DataSourceConstantsMainUrl.raiseTicket,
  //     method: HttpMethod.post,
  //     data: reportAnIssueRequest.toJson(),
  //     responseParser: (final Map<String, dynamic> json) =>
  //         ReportAnIssueResponseModel.fromJson(json['data']),
  //   );
  // }

    return response.fold(
      (failure) => Left(failure),
      (data) {
        if (data is List) {
          final members =
              data.map((json) => MemberModel.fromJson(json)).toList();
          return Right(members);
        } else {
          return Left(Failure(message: 'Unexpected response format'));
        }
      },
    );
  }
}
