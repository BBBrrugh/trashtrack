import 'package:flutter/material.dart';
import 'package:trashtrack/screens/homePage.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Color.fromARGB(248, 244, 245, 247),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 20.0),
              child: Image(
                image: AssetImage('lib/assets/mascotTT.png'),
                height: 330,
              ),
            ),
            Padding(
              //for the username input text
              padding: const EdgeInsets.only(
                  top: 50, left: 20, right: 20, bottom: 20),
              child: TextField(
                // autofillHints: Text(),

                decoration: InputDecoration(
                    hintText: 'Username',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15))),
              ),
            ),
            Padding(
              //for the username input text
              padding: const EdgeInsets.only(
                  top: 1, left: 20, right: 20, bottom: 20),
              child: TextField(
                // autofillHints: Text(),

                decoration: InputDecoration(
                    hintText: 'Password',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15))),
              ),
            ),
            TextButton(
                onPressed: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => homePage()));
                },
                child: Text(
                  'Login',
                  style: TextStyle(fontSize: 25),
                ))
          ],
        ),
      ),
    );
  }
}
