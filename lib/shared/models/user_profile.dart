import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_profile.freezed.dart';
part 'user_profile.g.dart';

@freezed
class UserProfile with _$UserProfile {
  const factory UserProfile({
    required String uid,
    required String fullName,
    required String email,
    String? phone,
    String? farmName,
    String? province,
    String? farmingType,
    @Default('free') String plan,
    required DateTime createdAt,
    DateTime? lastLogin,
    @Default(false) bool onboardingComplete,
  }) = _UserProfile;

  factory UserProfile.fromJson(Map<String, dynamic> json) =>
      _$UserProfileFromJson(json);
}
