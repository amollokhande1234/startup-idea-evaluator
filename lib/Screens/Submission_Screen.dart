import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:UpIdea/Models/idea_model.dart';
import 'package:UpIdea/Provider/startUpIdeaProvider.dart';
import 'package:UpIdea/Widgets/customToast.dart';
import 'package:UpIdea/Widgets/custom_app_bar.dart';
import 'package:UpIdea/Widgets/custom_button.dart';
import 'package:UpIdea/Widgets/custom_text_feild.dart';

class IdeaSubmissionPage extends StatelessWidget {
  const IdeaSubmissionPage({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController _titleController = TextEditingController();
    TextEditingController _taglineController = TextEditingController();
    TextEditingController _descController = TextEditingController();
    bool _isSubmitting = false;
    return Scaffold(
      appBar: customAppBar(context, "Idea Submission Form", true),
      body: Padding(
        padding: const EdgeInsets.all(8.0),

        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              customTextField(controller: _titleController, hint: "Title"),
              customTextField(controller: _taglineController, hint: "Tagline"),
              customTextField(controller: _descController, hint: "Description"),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: customButton(
                  context: context,
                  text: 'Submit Idea',

                  onPressed: () async {
                    if (_isSubmitting) return;
                    _isSubmitting = true;
                    if (_titleController.text.isNotEmpty &&
                        _descController.text.isNotEmpty &&
                        _taglineController.text.isNotEmpty) {
                      var idea = StartUpIdeaModel(
                        title: _titleController.text,
                        tagLine: _taglineController.text,
                        desc: _descController.text,
                        vote: 0,
                        rating: 0,
                        share: 0,
                      );
                      _isSubmitting = false;
                      context.read<StartUpIdeaProvider>().addIdea(idea);
                      Navigator.pushNamed(context, '/');
                      customSnackBar(context, "Idea Submitted", Colors.green);
                    } else {
                      customSnackBar(context, "All Feild Required", Colors.red);
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
