import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserServices {


  //method to  store the user name and user email in shared perf
  static Future <void> storeUserDetails ({
    required String userName,
    required  String email,
    required String password,
    required String confirmPassword,
    required BuildContext context,
  })async{




    // if the users password and conf password are same then store users name

    try {

      //check weather the user entered password and the confirm password are the same
      if(password != confirmPassword){
        //show a message to the user
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Password and Confirm password do not match"))
        );
        return;
      }

      //create an instance from shared pref
      SharedPreferences pref = await SharedPreferences.getInstance();
      //store the user name and email as key value pairs
      await pref.setString("username", userName);
      await pref.setString("email", email);


      //show a message to the user
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("User Details Stored successfully")));

    } catch(err){
      err.toString();
    }
  }

  //methode to check wether the username is saved in the shared pref
  static Future<bool> checkUserName () async{

    //create an instance for shared pref
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? userName = prefs.getString('username');
    return userName != null;

  }
  //get the username and the email
static Future<Map < String, String>> getUserData () async{
    //create and instance for shared reference
  SharedPreferences pref = await SharedPreferences.getInstance();
  String? userName = pref.getString("username");
  String? email = pref.getString("email");

  return {"userName": userName!, "email": email!};

}
}
