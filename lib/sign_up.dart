import 'package:flutter/material.dart';
import 'components.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/login_photo_4.jfif'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                  ),
                  child: IntrinsicHeight(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 30.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const MockStatusBar(),
                          const SizedBox(height: 10),
                          
                          // Title
                          const Text(
                            'Welcome back',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 42,
                              fontWeight: FontWeight.w900,
                              fontFamily: 'serif',
                              color: Colors.black87,
                              letterSpacing: 2.0,
                              shadows: [
                                Shadow(
                                  offset: Offset(2.0, 2.0),
                                  blurRadius: 4.0,
                                  color: Colors.black26,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 15),
                          
                          // Subtitle
                          Text(
                            'Sign up to Fashion Mart',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              color: Colors.black87,
                              letterSpacing: 1.0,
                              shadows: const [
                                Shadow(
                                  offset: Offset(1.0, 1.0),
                                  blurRadius: 5.0,
                                  color: Colors.white,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 50),
                          
                          // Name Field Label
                          const Text(
                            'Name',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 8),
                          
                          // Name Field Input
                          const CustomTextField(
                            hintText: 'Rasad Ahamed',
                          ),
                          const SizedBox(height: 20),
                          
                          // Email Field Label
                          const Text(
                            'Email',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 8),
                          
                          // Email Field Input
                          const CustomTextField(
                            hintText: 'your email.com',
                            suffixIcon: Icons.email,
                          ),
                          const SizedBox(height: 20),
                          
                          // Password Field Label
                          const Text(
                            'Password',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 8),
                          
                          // Password Field Input
                          const CustomTextField(
                            hintText: 'Enter your password',
                            suffixIcon: Icons.visibility_off,
                            obscureText: true,
                          ),
                          
                          const Spacer(),
                          
                          // Sign Up Button
                          CustomButton(
                            text: 'Sign up',
                            onPressed: () {
                              // Simulate successful sign up
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Sign up successful! Please log in.'),
                                  duration: Duration(seconds: 2),
                                ),
                              );
                              // Navigate back to login page
                              Navigator.pop(context);
                            },
                          ),
                          const SizedBox(height: 20),
                          
                          // Already have an account Button
                          CustomButton(
                            text: 'I already have an account',
                            onPressed: () {
                              Navigator.pop(context);
                            },
                          ),
                          const SizedBox(height: 40),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
