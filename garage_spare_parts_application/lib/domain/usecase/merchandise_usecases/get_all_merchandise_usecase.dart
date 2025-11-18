import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/domain/entity/merchandise_entity.dart';
import 'package:garage_spare_parts_application/domain/repository/merchandise_repository.dart';

class GetAllMerchandiseUsecase {
  final MerchandiseRepository repository;

  GetAllMerchandiseUsecase(this.repository);

  Future<Either<Failure, List<MerchandiseEntity>>> call() async {
    return await repository.getAllMerchandise();
  }
}
