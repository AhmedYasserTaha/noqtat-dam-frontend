import 'package:equatable/equatable.dart';

enum DonationStatus { active, completed }

class DonationUpdate extends Equatable {
  const DonationUpdate({
    required this.id,
    required this.text,
    required this.createdAt,
  });
  final int id;
  final String text;
  final DateTime createdAt;
  @override
  List<Object?> get props => [id, text, createdAt];
}

/// A money-donation case posted by the admin. The app only shows it and the
/// transfer details; no payment goes through the app or the server.
class DonationCase extends Equatable {
  const DonationCase({
    required this.id,
    required this.title,
    required this.description,
    required this.hospitalName,
    required this.goalAmount,
    required this.collectedAmount,
    required this.donorsCount,
    required this.status,
    this.governorateName,
    this.imageUrl,
    this.reportImageUrl,
    this.transferLabel,
    this.transferNumber,
    this.updates = const [],
  });
  final int id;
  final String title, description, hospitalName;
  final String? governorateName, imageUrl, reportImageUrl;
  final int goalAmount, collectedAmount, donorsCount;
  final String? transferLabel, transferNumber;
  final DonationStatus status;

  /// Filled only by the details call.
  final List<DonationUpdate> updates;

  bool get isCompleted => status == DonationStatus.completed;
  bool get hasTransferDetails => transferNumber?.trim().isNotEmpty == true;

  /// 0..1 for the progress bar.
  double get progress => goalAmount <= 0
      ? 0
      : (collectedAmount / goalAmount).clamp(0.0, 1.0).toDouble();

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    hospitalName,
    governorateName,
    imageUrl,
    reportImageUrl,
    goalAmount,
    collectedAmount,
    donorsCount,
    transferLabel,
    transferNumber,
    status,
    updates,
  ];
}
