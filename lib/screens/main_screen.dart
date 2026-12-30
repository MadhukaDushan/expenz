import 'package:expenze/constans/colors.dart';
import 'package:expenze/screens/add_new_screen.dart';
import 'package:expenze/screens/budget_screen.dart';
import 'package:expenze/screens/home_screen.dart';
import 'package:expenze/screens/profile_screen.dart';
import 'package:expenze/screens/transaction_screen.dart';
import 'package:material_ui/material_ui.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {

  //current page index
  int _currentPageIndex = 0; // you should change

  @override
  Widget build(BuildContext context) {

    //screen list
    final List<Widget> pages = [
      AddNewScreen(),
      HomeScreen(),
      TransactionScreen(),
      BudgetScreen(),
      ProfileScreen()
    ];

    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
          backgroundColor: kWhite,
          selectedItemColor: kMainColor,
          unselectedItemColor: kGrey,
          onTap: (index){
          setState(() {
            _currentPageIndex = index;

          });
          },

          items: [
        BottomNavigationBarItem(
            icon: Icon(Icons.home),
          label: "Home"
        ),
        BottomNavigationBarItem(
            icon: Icon(Icons.list_rounded),
            label: "Transactions"
        ),
        BottomNavigationBarItem(
            icon: Container(
              decoration: const BoxDecoration(
                color: kMainColor,
                shape: BoxShape.circle
              ),
              padding:const EdgeInsets.all(10),
                child: Icon(Icons.add,color: kWhite,size: 30,)
            ),
            label: ""
        ),
        BottomNavigationBarItem(
            icon: Icon(Icons.rocket),
            label: "Budget"
        ),
        BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile"
        ),
      ]),
      body: pages[_currentPageIndex],
    );
  }
}

