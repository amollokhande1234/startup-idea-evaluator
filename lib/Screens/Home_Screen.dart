// ignore_for_file: unused_local_variable

import 'package:UpIdea/Models/idea_model.dart';
import 'package:UpIdea/Widgets/customToast.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:UpIdea/Provider/startUpIdeaProvider.dart';
import 'package:UpIdea/Provider/themProvider.dart';
import 'package:UpIdea/Screens/Idea_Description_Screen.dart';
import 'package:UpIdea/Widgets/custom_app_bar.dart';
import 'package:UpIdea/Widgets/custom_startupIdea_Container.dart';
import 'package:share_plus/share_plus.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<StartUpIdeaProvider>().fetchAllIdeas();
    });
  }

  @override
  Widget build(BuildContext context) {
    bool flag = false;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: customAppBar(
        context,
        "UpIdea",
        false,
        leadingPath: 'assets/icons/leadingIcon.png',
        // leadingColor: Colors.white,
        trailingPath: 'assets/icons/trailingIcon.png',
        onTap: () {
          Navigator.pushNamed(context, '/leaderBoard_page');
        },
        // trailingColor: Colors.white,
        value: 30,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            themeAndSort(context),
            Divider(),
            Expanded(
              child: Consumer<StartUpIdeaProvider>(
                builder: (cxt, provider, child) {
                  // var startupList = provider.fetchAllIdeas();
                  // final allRecords = cxt.watch<StartUpIdeaProvider>().sortIdeasBy(
                  //   '',
                  // );
                  var ideasList = provider.ideas;
                  if (ideasList.isEmpty) {
                    return Center(child: Text("No Idea Found"));
                  }
                  // ideasList.forEach((idea) {
                  //   debugPrint("Idea: ${idea.toMap()}");
                  // });

                  return ListView.builder(
                    itemCount: ideasList.length,
                    itemBuilder: (context, index) {
                      final idea = ideasList[index];
                      // debugPrint(
                      //   "Ideas List 💀" + idea.toMap().toString() + "⭐",
                      // );
                      return InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (context) => IdeaDescriptionPage(idea: idea),
                            ),
                          );
                        },
                        child: startupIdeaCard(
                          context: context,
                          title: idea.title,
                          tagline: idea.tagLine,
                          description: idea.desc,
                          shareIndex: idea.share,
                          onTap: () {},
                          rating: idea.rating,
                          upvotes: idea.vote,
                          upVoteTap: () {
                            cxt.read<StartUpIdeaProvider>().updateUpVote(
                              idea.title,
                            );
                          },
                          shareTap: () async {
                            await Share.share("${idea.title}\n${idea.desc}");
                            cxt.read<StartUpIdeaProvider>().updateShare(
                              idea.title,
                              // idea.share,
                            );
                          },
                          idea: idea,
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/idea_submission_page');
        },
        child: Image.asset(
          'assets/icons/idea.png',
          width: 25,
          height: 25,
          // color: Colors.white,
        ),
      ),
    );
  }
}

Widget themeAndSort(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.only(left: 8.0, right: 8),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Theme button
        Row(
          children: [
            PopupMenuButton<String>(
              color: Colors.grey[900],
              icon: Text("Theme", style: Theme.of(context).textTheme.bodyLarge),
              onSelected: (value) {
                context.read<ThemeProvider>().setTheme(value);
              },
              itemBuilder:
                  (context) => [
                    const PopupMenuItem(
                      value: 'Light',
                      child: Row(
                        children: [
                          Text('Light', style: TextStyle(color: Colors.white)),
                          SizedBox(width: 5),
                          Icon(Icons.light_mode),
                        ],
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'Dark',
                      child: Row(
                        children: [
                          Text('Dark', style: TextStyle(color: Colors.white)),
                          SizedBox(width: 5),
                          Icon(Icons.dark_mode),
                        ],
                      ),
                    ),
                  ],
            ),
            Icon(Icons.keyboard_arrow_down_outlined),
          ],
        ),

        // Sort button
        Padding(
          padding: const EdgeInsets.only(right: 8.0),
          child: Row(
            children: [
              PopupMenuButton<String>(
                color: Colors.grey[900],
                icon: Text(
                  "Sort",
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                onSelected: (value) {
                  context.read<StartUpIdeaProvider>().sortIdeasBy(value);
                },

                itemBuilder:
                    (context) => [
                      const PopupMenuItem(
                        value: 'Votes',
                        child: Row(
                          children: [
                            Icon(Icons.thumb_up_alt_outlined),
                            SizedBox(width: 5),
                            Text(
                              'Votes',
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                      const PopupMenuItem(
                        value: 'Rating',
                        child: Row(
                          children: [
                            Icon(Icons.star),
                            SizedBox(width: 5),
                            Text(
                              'Rating',
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                      const PopupMenuItem(
                        value: 'Shares',
                        child: Row(
                          children: [
                            Icon(Icons.share),
                            SizedBox(width: 5),
                            Text(
                              'Shares',
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                    ],
              ),
              Icon(Icons.sort_outlined),
            ],
          ),
        ),
      ],
    ),
  );
}
