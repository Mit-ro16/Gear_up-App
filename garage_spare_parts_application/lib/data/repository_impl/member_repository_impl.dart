import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/data/datasources/remote/member_remote_datasource.dart';
import 'package:garage_spare_parts_application/domain/entity/member_entity.dart';
import 'package:garage_spare_parts_application/domain/repository/member_repository.dart';

class MemberRepositoryImpl implements MemberRepository {

  MemberRepositoryImpl(this.remoteDataSource);
  final MemberRemoteDataSource remoteDataSource;

  @override
  Future<Either<Failure, List<MemberEntity>>> getAllMembers() {
    return remoteDataSource.getAllMembers();
  }
}
