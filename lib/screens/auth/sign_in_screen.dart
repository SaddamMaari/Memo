import 'package:flutter/material.dart';
import 'package:memo_app/provider/auth_provider.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:provider/provider.dart';
import 'package:memo_app/screens/auth/create_account_screen.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  // Define the form group for sign-in
  FormGroup buildForm() => fb.group({
        'email': FormControl<String>(
          validators: [Validators.required, Validators.email],
        ),
        'password': FormControl<String>(
          validators: [Validators.required, Validators.minLength(6)],
        ),
      });

  @override
  Widget build(BuildContext context) {
    // Define the colors from the design (assuming a blue/purple gradient)
    const Color primaryColor = Color(0xFF1E88E5); // Blue
    const Color secondaryColor = Color(0xFF673AB7); // Deep Purple

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // Title: Memories Recorder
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
                      text: 'Memories\n',
                      style: TextStyle(
                        color: primaryColor,
                      ),
                    ),
                    TextSpan(
                      text: 'Recorder',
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
                          errorStyle: const TextStyle(height: 0), // Hide error text for cleaner look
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
                          errorStyle: const TextStyle(height: 0), // Hide error text for cleaner look
                        ),
                      ),
                      const SizedBox(height: 10),

                      // Forgot Password?
                      Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton(
                          onPressed: () {
                            // Implement Forgot Password logic
                          },
                          child: const Text(
                            'Forgot Password?',
                            style: TextStyle(color: Colors.black54),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Sign In Button
                      ReactiveFormConsumer(
                        builder: (context, form, child) {
                          return ElevatedButton(
                            onPressed: form.valid
                                ? () async {
                                    // Implement Sign In logic
                                    final authProvider = Provider.of<AuthProvider>(context, listen: false);
                                    final email = form.control('email').value as String;
                                    final password = form.control('password').value as String;
                                    
                                    final error = await authProvider.signIn(email, password);
                                    if (error != null) {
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
                              'Sign in',
                              style: TextStyle(fontSize: 18, color: Colors.white),
                            ),
                          );
                        },
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 30),

              // Create Account Link
              TextButton(
                onPressed: () {
                  // Navigate to Create Account Screen
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (context) => const CreateAccountScreen(),
                                      ),
                                    );
                },
                child: const Text(
                  'Create Account',
                  style: TextStyle(
                    color: primaryColor,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


