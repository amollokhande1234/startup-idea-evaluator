// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:UpIdea/Models/idea_model.dart';
import 'package:UpIdea/Provider/startUpIdeaProvider.dart';
import 'package:UpIdea/Widgets/customToast.dart';
import 'package:UpIdea/Widgets/custom_app_bar.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class IdeaDescriptionPage extends StatelessWidget {
  StartUpIdeaModel idea;
  IdeaDescriptionPage({super.key, required this.idea});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(context, "StartUp Information", true),
      body: Center(
        child: ideaDescription(
          idea.title,
          idea.tagLine,
          idea.desc,
          idea.vote,
          idea.share,
          idea.rating,
          context,
        ),
      ),
    );
  }
}

Widget ideaDescription(
  String title,
  String tagline,
  String desc,
  int votes,
  int shareIndex,
  double orgRating,
  BuildContext context,
) {
  return Consumer<StartUpIdeaProvider>(
    builder: (cxt, provider, child) {
      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: Card(
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "StartUp Idea: $title",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Divider(),
                SizedBox(height: 8),
                Text(
                  "Tagline: $tagline",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                ),
                Divider(),
                SizedBox(height: 8),
                Expanded(
                  child: Text(
                    "Description: $desc",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ),
                Divider(),
                SizedBox(height: 12),

                // Votes + Rating Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.thumb_up, color: Colors.blue),
                        SizedBox(width: 5),
                        Text("$votes votes"),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(Icons.share, color: Colors.blue),
                        SizedBox(width: 5),
                        Text("$shareIndex votes"),
                      ],
                    ),
                  ],
                ),
                Divider(),
                Center(
                  child: Column(
                    children: [
                      RatingBar.builder(
                        itemBuilder:
                            (context, _) =>
                                Icon(Icons.star, color: Colors.amber),
                        initialRating: orgRating,
                        onRatingUpdate: (orgRating) {
                          customSnackBar(
                            context,
                            "${orgRating} ⭐ Rating Submitted to ${title}",
                            Colors.green,
                          );
                          context.read<StartUpIdeaProvider>().updateIdeaRating(
                            title,
                            orgRating,
                          );
                        },
                      ),
                      SizedBox(height: 5),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
