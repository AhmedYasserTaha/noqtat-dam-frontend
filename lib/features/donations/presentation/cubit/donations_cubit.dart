import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../../domain/entities/donation_case.dart';
import '../../domain/usecases/donations_usecases.dart';

enum DonationsStatus { loading, ready, failure }

class DonationsState extends Equatable {
  const DonationsState({
    this.status = DonationsStatus.loading,
    this.items = const [],
    this.failure,
  });
  final DonationsStatus status;
  final List<DonationCase> items;
  final Failure? failure;
  @override
  List<Object?> get props => [status, items, failure];
}

class DonationsCubit extends Cubit<DonationsState> {
  DonationsCubit(this._get) : super(const DonationsState());
  final GetDonations _get;

  Future<void> load() async {
    emit(const DonationsState());
    final r = await _get(const NoParams());
    if (isClosed) return;
    r.fold(
      (f) => emit(DonationsState(status: DonationsStatus.failure, failure: f)),
      (items) =>
          emit(DonationsState(status: DonationsStatus.ready, items: items)),
    );
  }
}
