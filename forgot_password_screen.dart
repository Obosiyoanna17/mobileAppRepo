import 'package:flutter/material.dart';
// Login is the blueprint (container) of a screen that can change.
class ForgotPassword extends StatelessWidget {
  const ForgotPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(
      appBar: AppBar(
        title: Text('Forgot Password', style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.deepPurpleAccent,
      ),

      // Padding adds 25 pixels of inner spacing on all sides.
      // Column stacks children vertically. mainAxisAlignment: MainAxisAlignment.center centers children vertically inside available space.
      body: Padding(
        padding: EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          child: CircleAvatar(
          radius: 50,
          backgroundColor: Colors.grey[300],
          child: Icon(
            Icons.person,
            size: 50,
            color: Colors.white,
          ),)
            Text('Forgot your password?', style: TextStyle(fontSize: 20,),),
            SizedBox(height: 25,),
            // This is an input box where the user types in their email. InputDecoration shows a placeholder prompt
            TextField(
              decoration: InputDecoration(
                hintText: ' Enter your Email',
                border: OutlineInputBorder(),
              ),
            ),
            // creates a vertical spacing below the input field.
            SizedBox(height: 25),
            ElevatedButton(
              onPressed: null, // UI only for now
              child: const Text('Reset Password',
                style: TextStyle(fontSize: 20, color: Colors.deepPurpleAccent,
                ),
              ),
            ),
          ],),
      ),
    ),);
  }


}