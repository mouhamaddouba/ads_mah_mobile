enum AuthOneTimePasswordPurposeEnum {
  register(
    key: 'signup',
  ),
  resetPassword(
    key: 'resetPwd',
  ),
  changeEmail(
    key: 'changeEmail',
  ),
  changeTwoFactorAuthentication(
    key: 'enableTwoFactorAuth',
  ),
  twoFactorAuthentication(
    key: 'mfa',
  ),
  ;

  final String key;

  const AuthOneTimePasswordPurposeEnum({
    required this.key,
  });
}