import 'package:material_ui/material_ui.dart';

class BudgetScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<BudgetScreen> createState() => _BudgetScreenState();
}

class _BudgetScreenState extends State<BudgetScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Budget Screen"),
      ),
    );;
  }
}
