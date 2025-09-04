import 'package:flutter/material.dart';
import 'package:UpIdea/Models/idea_model.dart';
import 'package:UpIdea/Screens/Idea_Description_Screen.dart';

Widget startupIdeaCard({
  required BuildContext context,
  required String title,
  required String tagline,
  required String description,
  required int upvotes,
  required double rating,
  required int shareIndex,
  required VoidCallback onTap,
  required VoidCallback upVoteTap,
  required VoidCallback shareTap,
  required StartUpIdeaModel idea,
}) {
  return GestureDetector(
    onTap: onTap, // navigate to detail page
    child: Container(
      margin: const EdgeInsets.all(10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.white.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Startup Name
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          // Tagline
          Text(
            tagline,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 14,
              fontStyle: FontStyle.italic,
            ),
          ),
          const SizedBox(height: 8),

          // Short Description (trimmed)
          description.length > 80
              ? RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: description.substring(0, 80) + "... ",
                      style: const TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    WidgetSpan(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (context) => IdeaDescriptionPage(idea: idea),
                            ),
                          );
                        },
                        child: const Text(
                          "read more",
                          style: TextStyle(
                            color: Colors.blue,
                            fontSize: 16,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              )
              : Text(
                description,
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),

          const SizedBox(height: 12),
          // Upvotes & Ratings
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: upVoteTap,
                child: Row(
                  children: [
                    upvotes != 1
                        ? const Icon(
                          Icons.thumb_up_alt_outlined,
                          color: Colors.white,
                          size: 18,
                        )
                        : const Icon(
                          Icons.thumb_up_alt,
                          color: Colors.amber,
                          size: 18,
                        ),
                    const SizedBox(width: 4),
                    Text(
                      "$upvotes",
                      style: const TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),
              InkWell(
                onTap: shareTap,
                child: Row(
                  children: [
                    const Icon(
                      Icons.share_outlined,
                      color: Colors.white,
                      size: 18,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      "$shareIndex",
                      style: const TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  const Icon(Icons.star, color: Colors.yellow, size: 18),
                  const SizedBox(width: 4),
                  Text("$rating", style: const TextStyle(color: Colors.white)),
                ],
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
