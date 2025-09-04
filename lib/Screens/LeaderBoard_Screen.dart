import 'package:UpIdea/Widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:UpIdea/Models/idea_model.dart';
import 'package:UpIdea/Provider/startUpIdeaProvider.dart';
import 'package:UpIdea/Screens/Idea_Description_Screen.dart';

class LeaderBoardPage extends StatelessWidget {
  final List<Map<String, dynamic>> topIdeas = [
    {
      "name": "Travel Planner",
      "tagline": "Plan trips easily",
      "upvotes": 120,
      "rating": 4.5,
    },
    {
      "name": "MediTrack",
      "tagline": "Health made simple",
      "upvotes": 110,
      "rating": 4.4,
    },
    {
      "name": "LocalConnect",
      "tagline": "Your neighborhood, your services",
      "upvotes": 95,
      "rating": 4.3,
    },
    {
      "name": "ResumeAI",
      "tagline": "Smart resumes, better jobs",
      "upvotes": 90,
      "rating": 4.2,
    },
    {
      "name": "EcoDeliver",
      "tagline": "Green delivery solutions",
      "upvotes": 85,
      "rating": 4.1,
    },
  ];

  LeaderBoardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(context, "LeaderBoard of UpIdea", true),
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Consumer<StartUpIdeaProvider>(
        builder: (cxt, proivder, child) {
          return ListView.builder(
            itemCount: proivder.topIdeasByVotes().length,
            itemBuilder: (context, index) {
              final idea = proivder.topIdeasByVotes()[index];
              return GestureDetector(
                child: leaderBoardContainer(idea, index, context),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => IdeaDescriptionPage(idea: idea),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}

Widget leaderBoardContainer(
  StartUpIdeaModel idea,
  int index,
  BuildContext context,
) {
  final topImages = [
    'assets/images/first.png', // 1st place
    'assets/images/second.png', // 2nd place
    'assets/images/third.png', // 3rd place
  ];
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Theme.of(context).cardColor,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Rank
        CircleAvatar(
          radius: 24, // adjust size
          backgroundColor: Colors.white, // optional border color
          child: ClipOval(
            child: Image.asset(
              index < 3 ? topImages[index] : 'assets/images/default.png',
              fit: BoxFit.cover,
              width: 40, // match radius*2
              height: 50,
            ),
          ),
        ),

        const SizedBox(width: 16),
        // Name & Tagline
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                idea.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                idea.tagLine,
                style: const TextStyle(color: Colors.grey, fontSize: 14),
              ),
            ],
          ),
        ),
        // Upvotes & Rating
        Column(
          children: [
            Row(
              children: [
                const Icon(Icons.thumb_up, color: Colors.white, size: 18),
                const SizedBox(width: 4),
                Text(
                  "${idea.vote}",
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.star, color: Colors.yellow, size: 18),
                const SizedBox(width: 4),
                Text(
                  "${idea.rating}",
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  );
}
