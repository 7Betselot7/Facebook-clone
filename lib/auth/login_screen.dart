import 'package:flutter/material.dart';
import 'signup_screen.dart';
import '../screens/nav_screen.dart';
import 'auth_service.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // 1. Facebook Logo
                const Icon(Icons.facebook, color: Color(0xFF1877f2), size: 100),
                const SizedBox(height: 40),

                // 2. Email Field
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Mobile number or email',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    filled: true,
                    fillColor: Colors.grey[100],
                  ),
                ),
                const SizedBox(height: 12),

                // 3. Password Field
                TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: 'Password',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    filled: true,
                    fillColor: Colors.grey[100],
                  ),
                ),
                const SizedBox(height: 20),

                // 4. Login Button
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      // Temporary: Just jump to the app for now
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const NavScreen()));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1877f2),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: const Text('Log In', style: TextStyle(color: Colors.white, fontSize: 18)),
                  ),
                ),
                const SizedBox(height: 20),

                // 5. Google Sign-In Button (The special request!)
                OutlinedButton.icon(
                  onPressed: () async {
                    final user = await AuthService().signInWithGoogle();
                    if (user != null) {
                      // If login is successful, go to the NavScreen
                      Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => const NavScreen())
                      );
                    }
                  },
                  icon: const Icon(Icons.g_mobiledata, size: 30, color: Colors.red),
                  label: const Text('Continue with Google', style: TextStyle(color: Colors.black)),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                    side: const BorderSide(color: Colors.grey),
                  ),
                ),

                const SizedBox(height: 20),
                const Text('Forgotten password?', style: TextStyle(color: Color(0xFF1877f2), fontWeight: FontWeight.bold)),

                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 40.0),
                  child: Divider(),
                ),

                // 6. Create New Account Button
                OutlinedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const SignupScreen()));
                  },
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(200, 45),
                    side: const BorderSide(color: Color(0xFF1877f2)),
                  ),
                  child: const Text('Create new account', style: TextStyle(color: Color(0xFF1877f2))),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}