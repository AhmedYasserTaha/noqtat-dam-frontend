import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../entities/donation_case.dart';

abstract interface class DonationsRepository {
  Future<Either<Failure, List<DonationCase>>> list();
  Future<Either<Failure, DonationCase>> details(int id);
}
