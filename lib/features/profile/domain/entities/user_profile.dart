import 'package:equatable/equatable.dart';

class UserProfile extends Equatable {
  final String id;
  final String name;
  final String username;
  final String avatarUrl;
  final String planName;
  final String planRenewalDate;
  final int inboxCount;
  final bool isVerified;

  const UserProfile({
    required this.id,
    required this.name,
    required this.username,
    required this.avatarUrl,
    required this.planName,
    required this.planRenewalDate,
    required this.inboxCount,
    required this.isVerified,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        username,
        avatarUrl,
        planName,
        planRenewalDate,
        inboxCount,
        isVerified,
      ];
}
