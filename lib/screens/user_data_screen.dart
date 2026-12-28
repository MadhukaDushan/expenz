import 'package:expenze/constans/colors.dart';
import 'package:expenze/constans/constans.dart';
import 'package:expenze/screens/main_screen.dart';
import 'package:expenze/services/user_services.dart';
import 'package:expenze/widgets/custom_button.dart';
import 'package:material_ui/material_ui.dart';

class UserDataScreen extends StatefulWidget {
  const UserDataScreen({super.key});

  @override
  State<UserDataScreen> createState() => _UserDataScreenState();
}

class _UserDataScreenState extends State<UserDataScreen> {

  //for the checkbox
  bool _rememberMe = false;

  //form key for the validation
  final _formKey = GlobalKey<FormState>();

  //controller for the text from fields
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(kDefaultPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Enter your \nPersonal Details", style: TextStyle(fontSize: 25,fontWeight: FontWeight.w500),),
                const SizedBox(height: 30,),

                //form
                Form(
                  key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        //form filled user name
                        TextFormField(
                          controller: _usernameController,
                          validator: (value) {
                            //check weather the user entered a valid user name
                            if(value!.isEmpty){
                              return "Please Enter your name";
                            }
                          },
                          decoration: InputDecoration(
                            hintText: 'Name',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15)
                            ),
                            contentPadding: EdgeInsets.all(20)
                          ),
                        ),
                        const SizedBox(height: 20,),
                        //form filled user email
                        TextFormField(
                          controller: _emailController,
                          validator: (value){
                            //check weather the user entered a valid user name
                            if(value!.isEmpty){
                              return "Please Enter your email";
                            }
                          },
                          decoration: InputDecoration(
                              hintText: 'Email',
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15)
                              ),
                              contentPadding: EdgeInsets.all(20)
                          ),
                        ),
                        const SizedBox(height: 20,),
                        //form filled Password
                        TextFormField(
                          controller: _passwordController,
                          validator: (value){
                            //check weather the user entered a valid user name
                            if(value!.isEmpty){
                              return "Please Enter your password";
                            }
                          },
                          obscureText: true,
                          decoration: InputDecoration(
                              hintText: 'Password',
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15)
                              ),
                              contentPadding: EdgeInsets.all(20)
                          ),
                        ),
                        const SizedBox(height: 20,),
                        //form filled confirm Password
                        TextFormField(
                          controller: _confirmPasswordController,
                          validator: (value){
                            //check weather the user entered a valid user name
                            if(value!.isEmpty){
                              return "Please Enter your password";
                            }
                          },
                          obscureText: true,
                          decoration: InputDecoration(
                              hintText: 'Confirm Password',
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15)
                              ),
                              contentPadding: EdgeInsets.all(20)
                          ),
                        ),
                        const SizedBox(height: 30,),
                        //remember me
                        Row(
                          children: [
                            Text("Remember Me for next time", style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,color: kGrey)),
                            Expanded(child: CheckboxListTile(
                                value: _rememberMe,
                                activeColor: kMainColor,
                                onChanged:(value){
                              setState(() {
                                if(_rememberMe == false){
                                  _rememberMe = true;
                                }else{
                                  _rememberMe = false;
                                }
                              });
                            }),
                            )
                          ],
                        ),
                        const SizedBox(height: 30,),
                        //submit button
                        GestureDetector(
                          onTap: () async{
                            if (_formKey.currentState!.validate()){
                              //form is valid, process data
                              String userName = _usernameController.text;
                              String email = _emailController.text;
                              String password = _passwordController.text;
                              String confirmPassword = _confirmPasswordController.text;


                              //save the name the,user names and email in the  device storage
                              await UserServices.storeUserDetails(
                                  userName: userName,
                                  email: email,
                                  password: password,
                                  confirmPassword: confirmPassword,
                                  context: context
                              );

                              //naigate to the main screen
                              if (context.mounted) {
                                Navigator.push(context, MaterialPageRoute(builder: (context){
                                return const MainScreen();
                              }));
                              }


                            }

                          },
                          child: const CustomButton(
                              buttonName: "Submit",
                              buttonColor: kMainColor),
                        )
                      ],

                )
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}