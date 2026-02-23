import 'package:flutter/material.dart';
import 'package:memo_app/provider/memo_providers.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:provider/provider.dart';
import 'package:memo_app/models/memo.dart';

class MemoFormScreen extends StatelessWidget {
  final Memo? memo;
  const MemoFormScreen({super.key, this.memo});

  FormGroup buildForm() => fb.group({
        'title': FormControl<String>(
          value: memo?.title,
          validators: [Validators.required, Validators.maxLength(100)],
        ),
        'content': FormControl<String>(
          value: memo?.content,
          validators: [Validators.required],
        ),
      });

  @override
  Widget build(BuildContext context) {
    final isEditing = memo != null;
    final memoProvider = Provider.of<MemoProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Memo' : 'New Memo', style: const TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: ReactiveFormBuilder(
        form: buildForm,
        builder: (context, form, child) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: <Widget>[
                // Title Field
                ReactiveTextField<String>(
                  formControlName: 'title',
                  decoration: InputDecoration(
                    labelText: 'Title',
                    hintText: 'Enter memo title',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                  validationMessages: {
                    ValidationMessage.required: (error) => 'The title must not be empty',
                    ValidationMessage.maxLength: (error) => 'The title must be less than 100 characters',
                  },
                ),
                const SizedBox(height: 20),

                // Content Field
                ReactiveTextField<String>(
                  formControlName: 'content',
                  minLines: 10,
                  maxLines: null,
                  keyboardType: TextInputType.multiline,
                  decoration: InputDecoration(
                    labelText: 'Content',
                    hintText: 'Write your thoughts here...',
                    alignLabelWithHint: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                  validationMessages: {
                    ValidationMessage.required: (error) => 'The content must not be empty',
                  },
                ),
                const SizedBox(height: 30),

                // Save Button
                ReactiveFormConsumer(
                  builder: (context, form, child) {
                    return ElevatedButton(
                      onPressed: form.valid
                          ? () async {
                              final title = form.control('title').value as String;
                              final content = form.control('content').value as String;

                              if (isEditing) {
                                // Update existing memo
                                final updatedMemo = Memo(
                                  id: memo!.id,
                                  title: title,
                                  content: content,
                                  createdAt: memo!.createdAt, // Keep original creation date
                                );
                                await memoProvider.updateMemo(updatedMemo);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text("Memo updated successfully")),
                                );
                              } else {
                                // Add new memo
                                final newMemo = Memo(
                                  title: title,
                                  content: content,
                                  createdAt: DateTime.now(),
                                );
                                await memoProvider.addMemo(newMemo);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text("Memo added successfully")),
                                );
                              }
                              Navigator.of(context).pop();
                            }
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                      ),
                      child: Text(
                        isEditing ? 'Update Memo' : 'Save Memo',
                        style: const TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}


