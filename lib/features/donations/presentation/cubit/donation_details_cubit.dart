import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/entities/donation_case.dart';
import '../../domain/usecases/donations_usecases.dart';

class DonationDetailsState extends Equatable {
  const DonationDetailsState({
    this.loading = true,
    this.donation,
    this.failure,
  });
  final bool loading;
  final DonationCase? donation;
  final Failure? failure;
  @override
  List<Object?> get props => [loading, donation, failure];
}

class DonationDetailsCubit extends Cubit<DonationDetailsState> {
  DonationDetailsCubit(this._get, this.id)
    : super(const DonationDetailsState());
  final GetDonation _get;
  final int id;

  Future<void> load() async {
    emit(const DonationDetailsState());
    final r = await _get(id);
    if (isClosed) return;
    r.fold(
      (f) => emit(DonationDetailsState(loading: false, failure: f)),
      (d) => emit(DonationDetailsState(loading: false, donation: d)),
    );
  }
}
