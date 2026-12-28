import 'package:expenze/screens/onBoarding_screens.dart';
import 'package:expenze/services/user_services.dart';
import 'package:expenze/widgets/wrapper.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPreferences.getInstance();
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: UserServices.checkUserName(),
        builder: (context, snapshot){
          //if the snapshot is still waiting
          if(snapshot.connectionState == ConnectionState.waiting){
            return const CircularProgressIndicator();
          }else{
            // here has user name  will be set the data is there in the snap shot and  otherwise
            bool hasUserName = snapshot.data ?? false;
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: ThemeData(
                fontFamily: "Inter",
              ),
              home: Wrapper(showMainScreen: hasUserName,

              )
            );
          }
      },
    );
  }
}
