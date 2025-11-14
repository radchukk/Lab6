import 'package:flutter/material.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Center(
              child: Image.network(
                "https://upload.wikimedia.org/wikipedia/commons/thumb/4/44/Google-flutter-logo.svg/1024px-Google-flutter-logo.svg.png",
                width: 150,
              ),
            ),
            const SizedBox(height: 16.0),
            const Center(
              child: Text(
                'Sign up',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 48.0),
            const Text('Name:', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8.0),
            const TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                isDense: true,
                contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 10.0),
              ),
            ),
            const SizedBox(height: 24.0),
            const Text('Email:', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8.0),
            const TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                isDense: true,
                contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 10.0),
              ),
            ),
            const SizedBox(height: 24.0),
            const Text('Password:', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8.0),
            const TextField(
              obscureText: true,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                isDense: true,
                contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 10.0),
              ),
            ),
            const SizedBox(height: 32.0),
            SizedBox(
              height: 48,
              child: ElevatedButton(
                onPressed: () => {
                  showDialog(
                    context: context,
                    builder: (BuildContext ctx) {
                      return const AlertDialog(
                        title: Text('Message'),
                        content: Text("Need to implement Registration logic"),
                      );
                    },
                  )
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue[800],
                ),
                child: const Text("Sign up", style: TextStyle(fontSize: 16, color: Colors.white)),
              ),
            ),
            const SizedBox(height: 16.0),
            SizedBox(
              height: 48,
              child: TextButton(
                onPressed: () => {
                  Navigator.pop(context)
                },
                child: const Text(
                  "Back",
                  style: TextStyle(fontSize: 16, color: Colors.blue),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}