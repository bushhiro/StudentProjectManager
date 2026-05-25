import 'user.dart';

class Team{
  final int id;
  final String name;
  final List<User> teamMembers;
  final List<int> projectIds;
  final String? links;

  const Team({
   required this.id,
   required this.name,
   required this.teamMembers,
   required this.projectIds,
   this.links,
});
}