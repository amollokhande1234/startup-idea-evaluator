import 'package:UpIdea/Screens/Splash_Screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:UpIdea/Models/idea_model.dart';
import 'package:UpIdea/Provider/startUpIdeaProvider.dart';
import 'package:UpIdea/Provider/themProvider.dart';
import 'package:UpIdea/Screens/Home_Screen.dart';
import 'package:UpIdea/Screens/Idea_Description_Screen.dart';
import 'package:UpIdea/Screens/LeaderBoard_Screen.dart';
import 'package:UpIdea/Screens/Submission_Screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => StartUpIdeaProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: MyApp(),
    ),
  );
  // runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
        cardColor: Colors.grey[200],
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Colors.black),
          bodyMedium: TextStyle(color: Colors.black87),
        ),
      ),

      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.blueGrey,
        scaffoldBackgroundColor: Colors.blueGrey,
        cardColor: Colors.grey[900],
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Colors.white),
          bodyMedium: TextStyle(color: Colors.white70),
        ),
      ),
      themeMode: context.watch<ThemeProvider>().themeMode,
      initialRoute: '/splash',
      routes: {
        '/splash': (_) => SplashScreen(),
        '/': (_) => HomePage(),
        '/idea_submission_page': (_) => IdeaSubmissionPage(),
        '/leaderBoard_page': (_) => LeaderBoardPage(),
        '/Idea_Description_Screeen': (context) {
          final idea =
              ModalRoute.of(context)!.settings.arguments as StartUpIdeaModel;
          return IdeaDescriptionPage(idea: idea);
        },
      },
    );
  }
}
