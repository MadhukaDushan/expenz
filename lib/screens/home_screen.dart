import 'package:expenze/constans/colors.dart';
import 'package:expenze/constans/constans.dart';
import 'package:expenze/services/user_services.dart';
import 'package:expenze/widgets/income_expenes_card.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  //for store the username
  String username = "";

  @override
    void initState() {

      //get the username form shared references
    UserServices.getUserData().then((value){
      if (value["userName"] != null){
        setState(() {
          username = value['userName']!;
        });
      }

    });
    super.initState();
    }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(


            //main column
            child: Column(
              children: [

                //bg color column
                Container(
                  height: MediaQuery.of(context).size.height * 0.3,
                  decoration: BoxDecoration(
                    color: kMainColor.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30),bottomRight: Radius.circular(30)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(kDefaultPadding),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(100),
                                color: kMainColor,
                                border: Border.all(color: kMainColor,width: 3)
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(100),
                                  child: Image.asset("assets/images/user.jpg",width: 50,fit: BoxFit.cover,
                                  )
                              ),
                            ),
                            const SizedBox(width: 20,),
                            Text("Welcome $username",style: const TextStyle(fontSize: 18,fontWeight: FontWeight.w500),),
                            const SizedBox(width: 20,),
                            IconButton(onPressed: (){}, icon: Icon(Icons.notifications, color: kMainColor,)),

                          ],
                        ),
                        const SizedBox(height: 20,),
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            IncomeExpenseCard(
                                title: "Income",
                                amount: 1200,
                                imageUrl: "assets/images/income.png",
                                bgColor: kGreen
                            ),
                            IncomeExpenseCard(
                                title: "Expense",
                                amount: 1300,
                                imageUrl: "assets/images/expense.png",
                                bgColor: kRed
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          )
      );
  }
}
