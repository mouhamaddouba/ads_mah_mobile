enum AuthRolesEnum {
  agent(
    key: 'Agent',
  ),
  owner(
    key: 'Owner',
  ),
  buyer(
    key: 'Buyer',
  ),
  guest(
    key: 'Guest',
  ),
  ;

  final String key;

  const AuthRolesEnum({
    required this.key,
  });

  static List<AuthRolesEnum> get canRegister => [
        agent,
        owner,
        buyer,
      ];
}
