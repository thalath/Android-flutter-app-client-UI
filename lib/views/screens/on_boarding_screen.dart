import 'package:assignment_1/views/screens/login_screen.dart';
import 'package:assignment_1/views/widgets/hero_widget.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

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
            HeroWidget(title: 'Welcome Home',),
            Lottie.asset('assets/lotties/it_environment.json'),
            SizedBox(height: 10.0),
            Text(
              'On Boarding Template',
              style: TextStyle(
                fontSize: 24.0,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),

            Text('At least you have to sign in Before access to The app. '),
            Spacer(),
            FilledButton(
              onPressed: () {},
              style: FilledButton.styleFrom(
                minimumSize: Size(double.infinity, 50.0),
              ),
              child: Text('Create an account'),
            ),
            SizedBox(height: 10.0),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50.0),
              ),

              child: Text('Login'),
            ),
          ],
        ),
      ),
    );
  }
}
