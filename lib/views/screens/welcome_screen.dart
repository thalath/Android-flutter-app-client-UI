import 'package:assignment_1/views/screens/on_boarding_screen.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(), body: _buildBody(context));
  }

  Widget _buildBody(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Center(child: Lottie.asset('assets/lotties/welcome1.json')),
            
            FittedBox(
              child: Text(
                "Welcome To My First App",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18.0,
                  color: Colors.teal,
                ),
              ),
            ),
            SizedBox(height: 18.0),
            Text(
              '\tThis app isn\'t completed yet!. just app for read an api from internet, if you have something wrong with the app you can contact directly to me by: \nEmail: tunthalath@gmail.com\nTel: (+885) 96 73 900 91',
            ),
            Spacer(),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => OnBoardingScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50.0),
              ),
              child: Text("Get Started"),
            ),
          ],
        ),
      ),
    );
  }
}
