import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/domain/entity/member_entity.dart';
import 'package:garage_spare_parts_application/domain/repository/member_repository.dart';

class GetAllMembersUsecase {
  final MemberRepository repository;

  GetAllMembersUsecase(this.repository);

  Future<Either<Failure, List<MemberEntity>>> call() async {
    return await repository.getAllMembers();
  }
}
