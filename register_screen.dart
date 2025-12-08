// import 'package:flutter/material.dart';
// // Register label/blueprint
// class Register extends StatefulWidget {
//   const Register({super.key});
//
//   @override
//   State<Register> createState() => _RegisterState();
// }
// // Real register screen extends blueprint
// class _RegisterState extends State<Register> {
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//
//     TextEditingController firstNameController = TextEditingController();
//     TextEditingController lastNameController = TextEditingController();
//     TextEditingController emailController = TextEditingController();
//     TextEditingController passwordController = TextEditingController();
//     TextEditingController confirmPasswordController = TextEditingController();
//   }
// }
//
// @override
// Widget build(BuildContext context) {
//   return SafeArea(child: Scaffold(
//     appBar: AppBar(
//       title: Text('Register', style: TextStyle(color: Colors.white),),
//       backgroundColor: Colors.deepPurpleAccent,
//     ),
//       body: Padding(
//           padding: EdgeInsets.all(25),
//           child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 TextField(
//                   decoration: InputDecoration(
//                       hintText: 'First Name'
//                   ),
//                 ),
//                 // creates a vertical spacing below the input field.
//                 SizedBox(height: 25,),
//
//                 TextField(
//                   decoration: InputDecoration(
//                       hintText: 'Last Name'
//                   ),
//                 ),
//                 // creates a vertical spacing below the input field.
//                 SizedBox(height: 25,),
//
//                 TextField(
//                   decoration: InputDecoration(
//                       hintText: 'Email'
//                   ),
//                 ),
//                 // creates a vertical spacing below the input field.
//                 SizedBox(height: 25,),
//
//                 TextField(
//                   obscureText: true,
//                   obscuringCharacter: '*',
//                   decoration: InputDecoration(
//                       hintText: 'Password'
//                   ),
//                 ),
//                 // Space after the input box
//                 SizedBox(height: 25,),
//
//               ]
//           }


import 'package:flutter/material.dart';

class Register extends StatelessWidget {
  const Register({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Register',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.deepPurpleAccent,
        ),
        body: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Text(
                'Create an account',
                style: TextStyle(fontSize: 22),
              ),
              SizedBox(height: 25),

              TextField(
                decoration: InputDecoration(
                  hintText: 'First Name',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 25),

              TextField(
                decoration: InputDecoration(
                  hintText: 'Last Name',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 25),
              // Email
              TextField(
                decoration: InputDecoration(
                  hintText: 'Enter your Email',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 25,),

              // Password
              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  hintText: 'Enter your Password',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 25),

              // Confirm Password
              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  hintText: 'Confirm Password',
                  border: OutlineInputBorder(),
                ),
              ),

              SizedBox(height: 25),

              ElevatedButton(
                onPressed: null, // UI only
                child: Text('Register'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
