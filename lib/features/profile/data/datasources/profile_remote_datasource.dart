import '../models/user_profile_model.dart';

abstract class ProfileRemoteDataSource {
  Future<UserProfileModel> getUserProfile();
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  const ProfileRemoteDataSourceImpl();

  @override
  Future<UserProfileModel> getUserProfile() async {
    // Static seed data matching the HTML design
    return const UserProfileModel(
      id: '1',
      name: 'Madison Lee',
      username: '@mad_lee',
      avatarUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuD6tb6pZqRKEaDpiVKpUKUxtggTDQd3Tm--maHtx4iUklYizGZYQghLg9GV1ssIlBNVU-uX999DPPxeX7PRa8ljQyQxym8jxYAShGpLcxZQA7T8ClXTyaz7YdKwXpS8mDK80tPk3pSMXsmQTQP6StBwRK6opU88cvak5bT9VYL3WzzCYjH4PIxXe6WjkBleCjxXv-R9btkfAiIPW4caIHQmPU-X29NftyurR6FWr3Xdh7lPcOJP0WK6fVIfq9_2TGkJvOmP3vF38w',
      planName: 'Starter plan',
      planRenewalDate: 'Renews on October 10',
      inboxCount: 5,
      isVerified: true,
    );
  }
}
