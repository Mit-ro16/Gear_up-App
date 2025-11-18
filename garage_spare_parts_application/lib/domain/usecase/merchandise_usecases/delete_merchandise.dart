import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/domain/repository/merchandise_repository.dart';

class DeleteMerchandiseUsecase {
  final MerchandiseRepository repository;

  DeleteMerchandiseUsecase(this.repository);

  Future<Either<Failure, dynamic>> call(int id) async {
    return await repository.deleteMerchandise(id);
  }
}
