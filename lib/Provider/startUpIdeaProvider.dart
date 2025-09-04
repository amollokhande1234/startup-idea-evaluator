import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:UpIdea/Models/idea_model.dart';

class StartUpIdeaProvider extends ChangeNotifier {
  List<StartUpIdeaModel> _ideas = [];

  List<StartUpIdeaModel> get ideas => _ideas;

  // Fetch all ideas
  Future<void> fetchAllIdeas() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> ideaStrings = prefs.getStringList("ideas") ?? [];

    _ideas =
        ideaStrings
            .map((e) => StartUpIdeaModel.fromMap(jsonDecode(e)))
            .toList();
    // sortIdeasBy(field);
    notifyListeners();
  }

  // Add new idea
  Future<void> addIdea(StartUpIdeaModel idea) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> ideaStrings = prefs.getStringList("ideas") ?? [];

    bool exists = ideaStrings.any((str) {
      final decoded = jsonDecode(str);
      return decoded["title"].toString().toLowerCase() ==
          idea.title.toLowerCase();
    });
    if (!exists) {
      ideaStrings.add(jsonEncode(idea.toMap()));
      await prefs.setStringList("ideas", ideaStrings);
      _ideas =
          ideaStrings
              .map((e) => StartUpIdeaModel.fromMap(jsonDecode(e)))
              .toList();
      notifyListeners();
    } else {
      debugPrint("exists");
    }
  }

  // update rating
  Future<void> updateIdeaRating(String title, double newRating) async {
    final index = _ideas.indexWhere((idea) => idea.title == title);
    if (index != -1) {
      _ideas[index].rating = newRating;

      final prefs = await SharedPreferences.getInstance();
      final updatedList = _ideas.map((e) => e.toJson()).toList();
      await prefs.setStringList('ideas', updatedList);

      notifyListeners();
    }
  }

  // update upvote
  Future<void> updateUpVote(String title) async {
    final index = _ideas.indexWhere((idea) => idea.title == title);
    if (index != -1) {
      if (_ideas[index].vote == 1) {
        _ideas[index].vote = 0;
      } else {
        _ideas[index].vote = 1;
      }

      final prefs = await SharedPreferences.getInstance();
      final updatedList = _ideas.map((e) => e.toJson()).toList();
      await prefs.setStringList('ideas', updatedList);
      notifyListeners();
    }
  }

  // update share
  Future<void> updateShare(String title) async {
    final index = _ideas.indexWhere((idea) => idea.title == title);

    if (index != -1) {
      _ideas[index].share += 1;

      final prefs = await SharedPreferences.getInstance();
      final updatedList = _ideas.map((e) => e.toJson()).toList();
      await prefs.setStringList('ideas', updatedList);

      notifyListeners();
    }
  }

  // sorted order for leaderboard
  List<StartUpIdeaModel> topIdeasByVotes() {
    final sorted = List<StartUpIdeaModel>.from(_ideas);
    sorted.sort((a, b) => b.vote.compareTo(a.vote));
    return sorted.take(5).toList();
  }

  // custom Sorted
  void sortIdeasBy(String field) {
    if (field == 'Votes') {
      _ideas.sort((a, b) => b.vote.compareTo(a.vote));
    } else if (field == 'Rating') {
      _ideas.sort((a, b) => b.rating.compareTo(a.rating));
    } else if (field == 'Shares') {
      _ideas.sort((a, b) => b.share.compareTo(a.share));
    }
    notifyListeners();
  }
}
