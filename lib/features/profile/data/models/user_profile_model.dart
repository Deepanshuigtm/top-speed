import '../../domain/entities/user_profile.dart';

class UserProfileModel extends UserProfile {
  const UserProfileModel({
    required super.id,
    required super.name,
    required super.username,
    required super.avatarUrl,
    required super.planName,
    required super.planRenewalDate,
    required super.inboxCount,
    required super.isVerified,
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json) =>
      UserProfileModel(
        id: json['id'] as String,
        name: json['name'] as String,
        username: json['username'] as String,
        avatarUrl: json['avatarUrl'] as String,
        planName: json['planName'] as String,
        planRenewalDate: json['planRenewalDate'] as String,
        inboxCount: json['inboxCount'] as int,
        isVerified: json['isVerified'] as bool,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'username': username,
        'avatarUrl': avatarUrl,
        'planName': planName,
        'planRenewalDate': planRenewalDate,
        'inboxCount': inboxCount,
        'isVerified': isVerified,
      };
}
