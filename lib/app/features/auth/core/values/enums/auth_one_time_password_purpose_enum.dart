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
  twoFactorAuthentication(
    key: 'enableTwoFactorAuth',
  ),
  ;

  final String key;

  const AuthOneTimePasswordPurposeEnum({
    required this.key,
  });
}