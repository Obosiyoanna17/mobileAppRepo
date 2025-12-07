import 'package:flutter/material.dart';
import 'package:first_mobile_app/Screen/forgot_password_screen.dart';
import 'package:first_mobile_app/Screen/register_screen.dart';

// Login is the blueprint (container) of a screen that can change.
class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}
//The actual implementation lives in _LoginState. ( a state object linked to the login widget blueprint)
// Note: The real screen (_LoginState) does not extend Login directly, it extends the State<Login>
// _ means private
class _LoginState extends State<Login> {
  // A private integer field used to store  a counter value
  int _counter = 0;

  // This builds the screen layout , making sure content isn't hidden by phone's notch
  // or status bar.. It adds a Top bar with a title (CSC315) with a background color of white.
  // Scaffold provides Material layout structure (AppBar, body, etc.).
  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(
      appBar: AppBar(
      title: Text('CSC315', style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.deepPurpleAccent,
      ),

      // Padding adds 25 pixels of inner spacing on all sides.
        // Column stacks children vertically. mainAxisAlignment: MainAxisAlignment.center centers children vertically inside available space.
      body: Padding(
        padding: EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
      // Avatar / logo placeholder added here
      CircleAvatar(
        radius: 50,
        backgroundColor: Colors.grey[300],
        child: Icon(
          Icons.person,
          size: 50,
          color: Colors.white,
        ),
      ),
      SizedBox(height: 20,),
      // This is an input box where the user types in their email. InputDecoration shows a placeholder prompt
      TextField(
      decoration: InputDecoration(
      hintText: 'Email'
      ),
    ),
    // creates a vertical spacing below the input field.
    SizedBox(height: 25,),
          // This is the password box, characters typed are hidden and shown as "*"
          TextField(
            obscureText: true,
            obscuringCharacter: '*',
            decoration: InputDecoration(
            hintText: 'Password'
            ),
          ),
    // Space after the input box
    SizedBox(height: 25,),

    // Inkwell makes the 'forgot password' text clickable, ontap triggers navigator.push to push a new route onto the navigation stack
    //  This route builds a login() instance(It tries to open the same login page again which is wrong)
    // MaterialPage route provides platform-specific animation.
    InkWell(onTap: (){
      Navigator.push(context, MaterialPageRoute(builder: (BuildContext context) => ForgotPassword(),
      ),
      );
    },
      child: Text('Forgot Password', style: TextStyle(fontSize: 20, color: Colors.deepPurpleAccent))),
    // creates vertical space after the forgot password text.
    SizedBox(height: 25,),
    // Text('COUNTING >>>> $_counter'),

    //  The login button when pressed updates _counter and schedule a rebuild. debugPrint prints the counter to the console. It doesn't authenticate(does not log you in) , it only count how many times you pressed it.
    //         The login label on the button has a color of deepPurple. The button maintains its default styling
    ElevatedButton(onPressed: (){
      setState(() {
    _counter = _counter + 1;
    });
    debugPrint('COUNTING >>>> $_counter');
    }, child: Text('Login' ,style: TextStyle(color: Colors.deepPurpleAccent),)),
    // Creates a vertical spacing after the login button.
    SizedBox(height: 25,),

    // Makes the register text tappable. Ontap triggers navigator.push which pushes a new route onto the navigation stack.
            //  This route builds a login() instance(It tries to open the same login page again which is wrong)
    //         Gave the text a font size of 18.
    GestureDetector(
      onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (BuildContext context)=> Register(),
        ),
        );
        },
    child: Text('Register', style: TextStyle(fontSize: 18)))
    ],
    ),
   )
  ));
  }
}

