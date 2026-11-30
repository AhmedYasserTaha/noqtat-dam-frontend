import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/donation_case.dart';
import '../repositories/donations_repository.dart';

class GetDonations implements UseCase<List<DonationCase>, NoParams> {
  GetDonations(this.repository);
  final DonationsRepository repository;
  @override
  Future<Either<Failure, List<DonationCase>>> call(NoParams params) =>
      repository.list();
}

class GetDonation implements UseCase<DonationCase, int> {
  GetDonation(this.repository);
  final DonationsRepository repository;
  @override
  Future<Either<Failure, DonationCase>> call(int id) => repository.details(id);
}
