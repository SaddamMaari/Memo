import 'package:flutter/material.dart';
import 'package:memo_app/provider/auth_provider.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:provider/provider.dart';

class CreateAccountScreen extends StatelessWidget {
  const CreateAccountScreen({super.key});

  // Define the form group for creating an account
  FormGroup buildForm() => fb.group({
        'email': FormControl<String>(
          validators: [Validators.required, Validators.email],
        ),
        'password': FormControl<String>(
          validators: [Validators.required, Validators.minLength(6)],
        ),
        'confirmPassword': FormControl<String>(
          validators: [Validators.required],
        ),
      }, [
        Validators.mustMatch('password', 'confirmPassword')
      ]);

  @override
  Widget build(BuildContext context) {
    // Define the colors from the design (assuming a blue/purple gradient)
    const Color primaryColor = Color(0xFF1E88E5); // Blue
    const Color secondaryColor = Color(0xFF673AB7); // Deep Purple

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // Title: Create Account
              const SizedBox(height: 50),
              RichText(
                textAlign: TextAlign.left,
                text: TextSpan(
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    height: 1.1,
                  ),
                  children: <TextSpan>[
                    TextSpan(
                      text: 'Create\n',
                      style: TextStyle(
                        color: primaryColor,
                      ),
                    ),
                    TextSpan(
                      text: 'Account',
                      style: TextStyle(
                        color: secondaryColor,
                        fontSize: 36,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 80),

              // Reactive Form
              ReactiveFormBuilder(
                form: buildForm,
                builder: (context, form, child) {
                  return Column(
                    children: <Widget>[
                      // Email Field
                      ReactiveTextField<String>(
                        formControlName: 'email',
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          hintText: 'Enter your email',
                          prefixIcon: const Icon(Icons.mail_outline),
                          filled: true,
                          fillColor: Colors.grey[100],
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10.0),
                            borderSide: BorderSide.none,
                          ),
                          // errorText: ReactiveValidationMessage.get='email',
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Password Field
                      ReactiveTextField<String>(
                        formControlName: 'password',
                        obscureText: true,
                        decoration: InputDecoration(
                          hintText: 'Enter your password',
                          prefixIcon: const Icon(Icons.lock_outline),
                          filled: true,
                          fillColor: Colors.grey[100],
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10.0),
                            borderSide: BorderSide.none,
                          ),
                          // errorText: ReactiveValidationMessage.get='password',
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Confirm Password Field
                      ReactiveTextField<String>(
                        formControlName: 'confirmPassword',
                        obscureText: true,
                        decoration: InputDecoration(
                          hintText: 'Confirm your password',
                          prefixIcon: const Icon(Icons.lock_outline),
                          filled: true,
                          fillColor: Colors.grey[100],
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10.0),
                            borderSide: BorderSide.none,
                          ),
                          // errorText: ReactiveValidationMessage.get='confirmPassword',
                        ),
                      ),
                      const SizedBox(height: 30),

                      // Sign Up Button
                      ReactiveFormConsumer(
                        builder: (context, form, child) {
                          return ElevatedButton(
                            onPressed: form.valid
                                ? () async {
                                    // Implement Sign Up logic
                                    final authProvider = Provider.of<AuthProvider>(context, listen: false);
                                    final email = form.control('email').value as String;
                                    final password = form.control('password').value as String;
                                    
                                    final error = await authProvider.signUp(email, password);
                                    if (error == null) {
                                      // Success: Pop back to sign in screen
                                      Navigator.of(context).pop();
                                    } else {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(content: Text(error)),
                                      );
                                    }
                                  }
                                : null,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black,
                              minimumSize: const Size(double.infinity, 50),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                            ),
                            child: const Text(
                              'Sign Up',
                              style: TextStyle(fontSize: 18, color: Colors.white),
                            ),
                          );
                        },
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}


