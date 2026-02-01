import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}


import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(GuidanceApp());
}

class GuidanceApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AI Guidance System',
      theme: ThemeData(primarySwatch: https://t.co/RQ05AsLfu0),
      home: LoginScreen(),
    );
  }
}

import 'package:flutter/material.dart';
import 'dashboard_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatelessWidget {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Student Login")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: emailController,
              decoration: InputDecoration(labelText: "Email"),
            ),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(labelText: "Password"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("Login"),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => DashboardScreen()),
                );
              },
            ),
            TextButton(
              child: Text("Create Account"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => RegisterScreen()),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';

class RegisterScreen extends StatelessWidget {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var textField = TextField(
              controller: emailController,
              decoration: InputDecoration(labelText: "Email"),
            );
    return Scaffold(
      appBar: AppBar(title: Text("Student Registration")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: "Full Name"),
            ),
            widget(child: textField),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(labelText: "Password"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("Register"),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
}  
}

import 'package:flutter/material.dart';
import 'guidance_form_screen.dart';

class DashboardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Student Dashboard")),
      body: Center(
        child: ElevatedButton(
          child: Text("Get Academic Guidance"),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => GuidanceFormScreen()),
            );
          },
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'result_screen.dart';

class GuidanceFormScreen extends StatefulWidget {
  @override
  _GuidanceFormScreenState createState() => _GuidanceFormScreenState();
}

class _GuidanceFormScreenState extends State<GuidanceFormScreen> {
  final cgpaController = TextEditingController();
  final interestController = TextEditingController();
  final studyHoursController = TextEditingController();

  void submit() async {
    var result = await ApiService.getGuidance(
      cgpaController.text,
      interestController.text,
      studyHoursController.text,
    );

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ResultScreen(result: result)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Guidance Form")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: cgpaController,
              decoration: InputDecoration(labelText: "CGPA"),
            ),
            TextField(
              controller: interestController,
              decoration: InputDecoration(labelText: "Area of Interest"),
            ),
            TextField(
              controller: studyHoursController,
              decoration: InputDecoration(labelText: "Study Hours per Day"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("Submit"),
              onPressed: submit,
            ),
          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  final String result;

  ResultScreen({required this.result});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("AI Recommendation")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Text(
          result,
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static Future<String> getGuidance(
      String cgpa, String interest, String studyHours) async {
    final response = await https://t.co/8qqwlTCVGi(
      Uri.parse("http://YOUR_BACKEND_URL/predict"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "cgpa": cgpa,
        "interest": interest,
        "study_hours": studyHours,
      }),
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body)['recommendation'];
    } else {
      return "Unable to get recommendation";
    }
  }
}