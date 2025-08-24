import 'package:flutter/material.dart';
import 'package:flutter_pj/app_color.dart';
import 'package:flutter_pj/login_user.dart';

class SignupUser extends StatefulWidget {
  const SignupUser({super.key});

  @override
  State<SignupUser> createState() => _SignupUserState();
}

class _SignupUserState extends State<SignupUser> {
  bool isPasswordVisible = true;
  final passwordFocus = FocusNode();

  void togglePasswordVisibility() {
    setState(() {
      isPasswordVisible = !isPasswordVisible;
      if (passwordFocus.hasPrimaryFocus) return;
      passwordFocus.canRequestFocus = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Sign Up User')),
      body: ListView(
        padding: EdgeInsets.all(10),
        children: [
          SizedBox(height: 30),

          // 👤 Profile Icon
          Image.asset(
            'assets/images/user_logo.png',
            width: 120,
            height: 120,
            errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.account_circle, size: 120, color: Colors.grey),
          ),

          SizedBox(height: 20),

          TextField(
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Full Name',
              prefixIcon: Icon(Icons.person),
            ),
          ),
          SizedBox(height: 10),
          TextField(
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Email or Phone',
              prefixIcon: Icon(Icons.email),
            ),
          ),
          SizedBox(height: 10),
          TextField(
            obscureText: isPasswordVisible,
            focusNode: passwordFocus,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Password',
              prefixIcon: Icon(Icons.lock),
              suffixIcon: GestureDetector(
                onTap: togglePasswordVisibility,
                child: Icon(
                  isPasswordVisible
                      ? Icons.visibility_rounded
                      : Icons.visibility_off_rounded,
                ),
              ),
            ),
          ),
          SizedBox(height: 30),
          SizedBox(
            height: 55,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.bgColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5.0),
                ),
              ),
              onPressed: () {
                // Handle sign-up logic here
              },
              child: Text('SIGN UP', style: TextStyle(color: AppColors.white)),
            ),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Already have an account?'),
              SizedBox(width: 10),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginUser()),
                  );
                },
                child: Text(
                  'Login',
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
