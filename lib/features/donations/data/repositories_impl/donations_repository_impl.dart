import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/utils/safe_call.dart';
import '../../domain/entities/donation_case.dart';
import '../../domain/repositories/donations_repository.dart';
import '../datasources/donations_remote_datasource.dart';

class DonationsRepositoryImpl implements DonationsRepository {
  DonationsRepositoryImpl(this.remote, this.language);
  final DonationsRemoteDataSource remote;

  /// Current app language code, read at call time.
  final String Function() language;

  @override
  Future<Either<Failure, List<DonationCase>>> list() =>
      safeCall(() => remote.list(language()));
  @override
  Future<Either<Failure, DonationCase>> details(int id) =>
      safeCall(() => remote.details(id, language()));
}
