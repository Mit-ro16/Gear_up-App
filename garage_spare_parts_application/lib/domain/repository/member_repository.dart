import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/domain/entity/member_entity.dart';

abstract class MemberRepository {
  Future<Either<Failure, List<MemberEntity>>> getAllMembers();
}
