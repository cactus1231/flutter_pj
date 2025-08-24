import 'package:flutter/material.dart';
import 'package:flutter_pj/app_color.dart';
import 'package:flutter_pj/app_dashboard.dart';
import 'package:flutter_pj/signup_user.dart';

class LoginUser extends StatefulWidget {
  const LoginUser({super.key});

  @override
  State<LoginUser> createState() => _LoginUserState();
}

class _LoginUserState extends State<LoginUser> {
  bool isPassword = true;
  final FocusNode txt = FocusNode();

  void togglePassword() {
    setState(() {
      isPassword = !isPassword;
      if (!txt.hasPrimaryFocus) {
        txt.canRequestFocus = false;
      }
    });
  }

  Widget buildDividerWithText(String text) {
    return Row(
      children: [
        const Expanded(child: Divider(thickness: 1)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(text),
        ),
        const Expanded(child: Divider(thickness: 1)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login User')),
      body: ListView(
        children: <Widget>[
          const SizedBox(height: 30),

          // 👤 Profile Icon
          Image.asset(
            'assets/images/user_logo.png',
            width: 120,
            height: 120,
            errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.account_circle, size: 120, color: Colors.grey),
          ),

          const SizedBox(height: 20),

          Container(
            margin: const EdgeInsets.all(10),
            child: const TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Phone number, email or username',
                prefixIcon: Icon(Icons.account_circle),
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.all(10),
            child: TextField(
              obscureText: isPassword,
              focusNode: txt,
              decoration: InputDecoration(
                border: const OutlineInputBorder(),
                labelText: 'Password',
                prefixIcon: const Icon(Icons.lock),
                suffixIcon: GestureDetector(
                  onTap: togglePassword,
                  child: Icon(
                    isPassword
                        ? Icons.visibility_rounded
                        : Icons.visibility_off_rounded,
                  ),
                ),
              ),
            ),
          ),
          Container(
            height: 55,
            margin: const EdgeInsets.fromLTRB(10, 30, 10, 20),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.bgColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5.0),
                ),
              ),
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const AppDashboard()),
                  (route) => false,
                );
              },
              child: Text('LOGIN', style: TextStyle(color: AppColors.white)),
            ),
          ),
          Container(
            margin: const EdgeInsets.all(10),
            child: TextButton(
              onPressed: () {},
              child: Text(
                'Forgot your login details? Get help',
                style: TextStyle(color: AppColors.bgColor),
              ),
            ),
          ),
          const SizedBox(height: 10),
          buildDividerWithText('OR'),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: ElevatedButton.icon(
              icon: const Icon(Icons.g_mobiledata),
              label: const Text('Login with Google'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
              ),
              onPressed: () {},
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: ElevatedButton.icon(
              icon: const Icon(Icons.facebook),
              label: const Text('Login with Facebook'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue[800],
                foregroundColor: Colors.white,
              ),
              onPressed: () {},
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const Text("Doesn't have account?"),
              const SizedBox(width: 10),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SignupUser()),
                  );
                },
                child: Text(
                  'Create new account',
                  style: TextStyle(color: AppColors.bgColor),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
