import 'package:flutter/material.dart';
import 'package:testing/services/auth/auth_service.dart';
import 'forgot_pw_page.dart';


class LoginPage extends StatefulWidget {
  final VoidCallback showRegisterPage;
  const LoginPage({super.key, required this.showRegisterPage});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  //text Controllers
  final _emailcontroller = TextEditingController();
  final _passwordcontroller = TextEditingController();

  Future signIn (BuildContext context) async {
    
    final authservice = AuthService();
    // try sign in 
    try{
      await authservice.signInWithEmailPassword(_emailcontroller.text,_passwordcontroller.text);
    }
    // catch any errors
    catch (e){
      showDialog(context: context,
          builder: (context) => AlertDialog(
            title: Text(e.toString()),
          ),
      );
    }
  }
  @override
  void dispose() {
    _emailcontroller.dispose();
        _passwordcontroller.dispose();
        super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.android,
                size: 100,),
              SizedBox(height: 75,),
              Text("Hello Again!" ,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 30,
              ),
              ),
              SizedBox(height: 20),
              Text("Prepare yourself to chat with friends!" ,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              SizedBox(height: 50),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    border: Border.all(color: Theme.of(context).dividerColor),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 28.0),
                    child: TextField(
                      controller: _emailcontroller,
                      decoration: InputDecoration(
                        hintText: "Email",
                        border: InputBorder.none,
            
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    border: Border.all(color: Theme.of(context).dividerColor),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 28.0),
                    child: TextField(
                      controller: _passwordcontroller,
                      obscureText: true,
                      decoration: InputDecoration(
                        hintText: "Password",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),
              ),
                SizedBox(height: 20,),
              Padding(
                padding: const EdgeInsets.only(right: 25.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    GestureDetector(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context) {
                            return ForgotPasswordPage();
                        },),);
                      },
                      child: Text("Forgot Password?", style: TextStyle(color: Colors.blue,
                          fontWeight: FontWeight.bold,
                          fontSize: 18),),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: GestureDetector(
                  onTap: () => signIn(context),
                  child: Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(color: Colors.deepPurple,
                    borderRadius: BorderRadius.circular(20)),
                    child:
                    Center(
                      child: Text("Login",
                        style: TextStyle(color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18),
                      ),
                    ),

                  ),
                ),
              ),
              SizedBox(height: 20,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Not a member?",style: TextStyle(
                      fontWeight: FontWeight.bold)
                  ),
                  GestureDetector(
                    onTap: widget.showRegisterPage,
                    child: Text(" Register Now!",style: TextStyle(color: Colors.blue,
                        fontWeight: FontWeight.bold),
                    ),
                  )
                ],
              )
            
            
            
            ],
            
            ),
          ),
        ),
      ),
    );
  }
}
