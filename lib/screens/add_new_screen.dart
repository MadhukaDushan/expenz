import 'package:expenze/constans/colors.dart';
import 'package:expenze/constans/constans.dart';
import 'package:expenze/models/expense_model.dart';
import 'package:expenze/models/income_model.dart';
import 'package:expenze/widgets/custom_button.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class AddNewScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<AddNewScreen> createState() => _AddNewScreenState();
}

class _AddNewScreenState extends State<AddNewScreen> {

  //state to track the expense or income
  int _selectedMethod = 0;
  ExpenseCategory _expenseCategory = ExpenseCategory.health;
  IncomeCategory _incomeCategory = IncomeCategory.salary;

  //make variables for grabbing date and time
  DateTime _selectedDate = DateTime.now();
  DateTime _selectedTime = DateTime.now();

  //text-editing controllers
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();

//dispose the controllers
  @override
    void dispose() {
      _titleController.dispose();
      _descriptionController.dispose();
      _amountController.dispose();
      super.dispose();
    }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _selectedMethod == 0 ? kRed : kGreen,
      body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: kDefaultPadding),
              child: Stack(
                children: [
                  //toggle menu
                  Padding(
                    padding: const EdgeInsets.all(kDefaultPadding),
                    child: Container(
                      height: MediaQuery.of(context).size.height * 0.06,
                      decoration: BoxDecoration(
                        color: kWhite,
                        borderRadius: BorderRadius.circular(100)
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          GestureDetector(
                            onTap: (){
                              setState(() {
                                _selectedMethod = 0;
                              });
                            },// method to the expense
                            child: Container(
                              decoration: BoxDecoration(
                                color: _selectedMethod == 0 ? kRed : kWhite,
                                borderRadius: BorderRadius.circular(100)
                              ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 60,vertical: 10),
                                  child: Text(
                                      "Expense",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: _selectedMethod == 0 ? kWhite : kBlack
                                    ),
                                  ),
                                )
                            ),
                          ),
                          GestureDetector(
                            onTap: (){
                              setState(() {
                                _selectedMethod = 1;
                              });
                            },//method to income
                            child: Container(
                                decoration: BoxDecoration(
                                    color: _selectedMethod == 1 ? kGreen : kWhite,
                                    borderRadius: BorderRadius.circular(100)
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 60,vertical: 10),
                                  child: Text(
                                    "Income",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                        color: _selectedMethod == 1 ? kWhite : kBlack
                                    ),
                                  ),
                                )
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  //amount field
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
                    child: Container(
                      margin: EdgeInsets.only(top: MediaQuery.of(context).size.height * 0.1),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("How much?",style: TextStyle(fontSize: 22,fontWeight: FontWeight.w600, color: kGrey.withValues(alpha: 0.8)),),
                          const TextField(
                            style: TextStyle(fontSize: 60,color: kWhite,fontWeight: FontWeight.bold),
                            decoration: InputDecoration(
                                hintText: "0",
                                border: InputBorder.none,
                                hintStyle: TextStyle(
                                    color: kWhite,
                                    fontSize: 60,
                                    fontWeight: FontWeight.bold

                                )
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  //user data from
                  Container(
                    height: MediaQuery.of(context).size.height * 0.6,
                    margin: EdgeInsets.only(
                      top: MediaQuery.of(context).size.height * 0.3,

                    ),
                    decoration:const BoxDecoration(
                      color: kWhite,
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(20),topRight: Radius.circular(20))
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Form(
                        child: Column(
                          children: [
                            //category selected dropdown
                            DropdownButtonFormField(
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(100)
                                ),
                                contentPadding: const EdgeInsets.symmetric(vertical: 15,horizontal: 20)
                              ),

                              items: _selectedMethod == 0 ? ExpenseCategory.values.map((category){
                              return DropdownMenuItem(
                                value: category,
                                  child: Text(category.name));
                            }).toList()
                                  :IncomeCategory.values.map((category){
                                return DropdownMenuItem(
                                    value: category,
                                    child: Text(category.name));
                              }).toList() ,
                              initialValue: _selectedMethod == 0 ?  _expenseCategory : _incomeCategory,
                              onChanged: (value) {
                                setState(() {
                                  _selectedMethod == 0 ? _expenseCategory = value as ExpenseCategory : _incomeCategory = value as IncomeCategory;
                                });
                              }),
                            const SizedBox(height: 20,),
                            //title field
                            TextFormField(
                              controller: _titleController,
                              decoration: InputDecoration(
                                hintText: "Title",
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(100)
                                ),
                                contentPadding: const EdgeInsets.symmetric(vertical: kDefaultPadding, horizontal: 20)
                              ),
                            ),
                            const SizedBox(height: 20,),
                            //description field
                            TextFormField(
                              controller: _descriptionController,
                              decoration: InputDecoration(
                                  hintText: "Description",
                                  border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(100)
                                  ),
                                  contentPadding: const EdgeInsets.symmetric(vertical: kDefaultPadding, horizontal: 20)
                              ),
                            ),
                            const SizedBox(height: 20,),
                            //amount field
                            TextFormField(
                              controller: _amountController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                  hintText: "Amount",
                                  border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(100)
                                  ),
                                  contentPadding: const EdgeInsets.symmetric(vertical: kDefaultPadding, horizontal: 20),
                              ),
                            ),
                            const SizedBox(height: 20,),
                            // add date piker
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                GestureDetector(
                                  onTap: (){
                                    showDatePicker(
                                      context: context,
                                      firstDate: DateTime(2020),
                                      lastDate: DateTime(2028),
                                      initialDate: DateTime.now(),
                                    ).then(((value){
                                        if (value != null){
                                          setState(() {
                                            _selectedDate = value;
                                            print(_selectedDate);
                                          });
                                    }
                                    }
                                    ));
                                  },// methode for tab date picker
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: kMainColor,
                                      borderRadius: BorderRadius.circular(100)
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 10,
                                        horizontal: 15
                                      ),
                                      child: Row(
                                        children: [
                                          const Icon(Icons.calendar_month_outlined,color: kWhite,),
                                          const SizedBox(width: 10),
                                          Text("Select Date", style: TextStyle(fontSize: 16,color: kWhite,fontWeight: FontWeight.w500),)
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                Text(DateFormat.yMMMd().format(_selectedDate),style: const TextStyle(fontSize: 16,fontWeight: FontWeight.w400, color: kGrey),)
                              ],
                            ),
                            const SizedBox(height: 20,),
                            // add time piker
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                GestureDetector(
                                  onTap: (){
                                    showTimePicker(
                                        context: context,
                                        initialTime: TimeOfDay.now()
                                    ).then((value) {
                                      setState(() {
                                        if(value != null){
                                          _selectedTime = DateTime(
                                            _selectedDate.year,
                                            _selectedDate.month,
                                            _selectedDate.day,
                                            value.hour,
                                            value.minute,
                                          ) ;
                                        }
                                      });
                                    });
                                  },// methode for tab date picker
                                  child: Container(
                                    decoration: BoxDecoration(
                                        color: kYellow,
                                        borderRadius: BorderRadius.circular(100)
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 10,
                                          horizontal: 15
                                      ),
                                      child: Row(
                                        children: [
                                          const Icon(Icons.timer_outlined,color: kWhite,),
                                          const SizedBox(width: 10),
                                          Text("Select Time", style: const TextStyle(fontSize: 16,color: kWhite,fontWeight: FontWeight.w500),)
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                Text(DateFormat.jm().format(_selectedTime),style: const TextStyle(fontSize: 16,fontWeight: FontWeight.w400, color: kGrey),)
                              ],
                            ),
                            const SizedBox(height: 20,),
                            Divider(
                              color: kLightGrey,
                              thickness: 5,
                            ),
                            const SizedBox(height: 20,),
                            GestureDetector(
                              onTap: (){}, // save all data in shared preference
                              child: CustomButton(
                                  buttonName: "Add",
                                  buttonColor: _selectedMethod == 0 ? kRed : kGreen
                              ),
                            )

                          ],
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          )
      ),
    );
  }
}
