// import 'package:flutter/material.dart';
// import 'package:student_project_manager/presentation/pages/project_page.dart';
// import 'data/repositories/project_repository_mock.dart';
// import 'presentation/pages/home_page.dart';
// import 'presentation/pages/profile_page.dart';
//
// void main() {
//   final repository = MockProjectRepository();
//   runApp(MyApp(repository));
// }
//
// class MyApp extends StatelessWidget {
//   final MockProjectRepository repository;
//
//   const MyApp(this.repository, {super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: "Student Project Manager",
//       routes: {
//         "/": (_) => HomePage(repository: repository),
//         "/portfolio": (_) => ProjectPortfolioPage(repository: repository),
//         "/profile": (_) => UserProfilePage(repository: repository),
//       },
//     );
//   }
// }