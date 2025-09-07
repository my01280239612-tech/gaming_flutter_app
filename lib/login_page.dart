import 'package:gaming_flutter/gaming/gamingApp.dart';
import 'package:flutter/material.dart';
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     body: Container(
        color: Colors.grey[200],
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo or Title
                Text(
                  'Ghanem',
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: const Color.fromARGB(255, 15, 1, 1),
                  ),
                ),
                SizedBox(height: 40),

                // Login Form
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    children: [
                      TextField(
                        decoration: InputDecoration(
                          labelText: 'Email',
                          labelStyle: TextStyle(color: const Color.fromARGB(255, 20, 16, 16)),
                          prefixIcon: Icon(Icons.email,color: const Color.fromARGB(255, 20, 16, 16),),
                        ),
                      ),
                      SizedBox(height: 20),
                      TextField(
                        decoration: InputDecoration(
                          labelText: 'Password',
                          labelStyle: TextStyle(color: const Color.fromARGB(255, 20, 16, 16)),
                          prefixIcon: Icon(Icons.lock,color: const Color.fromARGB(255, 20, 16, 16),),
                          suffixText: 'Forgot your password?',
                          suffixStyle: TextStyle(color: Colors.blue),
                        ),
                        obscureText: true,
                      ),
                      SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => Gamingapp()));
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue[700],
                          minimumSize: Size(double.infinity, 50),
                        ),
                        child: Text('LOG IN', style: TextStyle(color: Colors.white)),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),

                // OR Separator
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(child: Divider(color: Colors.black)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text('OR', style: TextStyle(color: Colors.grey)),
                    ),
                    Expanded(child: Divider(color: Colors.black)),
                  ],
                ),
                SizedBox(height: 20),

                // Social Login Buttons
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: Image.network('https://www.google.com/favicon.ico', height: 24),
                  label: Text('LOG IN WITH GOOGLE', style: TextStyle(color: const Color.fromARGB(255, 124, 120, 120))),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    
                    minimumSize: Size(double.infinity, 50),
                    side: BorderSide(color: Colors.grey),
                  ),
                ),
                SizedBox(height: 10),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: Image.network('https://www.facebook.com/favicon.ico', height: 24,),
                  label: Text('LOG IN WITH FACEBOOK',style: TextStyle(color: const Color.fromARGB(255, 124, 120, 120))),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue[600],
                    minimumSize: Size(double.infinity, 50),
                  ),
                ),
                SizedBox(height: 20),

                // Create Account
                TextButton(
                  onPressed: () {},
                  child: Text("Don't have an account? CREATE A HUMBLE BUNDLE ACCOUNT",style: TextStyle(color: const Color.fromARGB(255, 124, 120, 120)) ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }}