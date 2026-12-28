import 'package:material_ui/material_ui.dart';

class TransactionScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<TransactionScreen> createState() => _TransactionScreenState();
}

class _TransactionScreenState extends State<TransactionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Transaction screen"),
      ),
    );
  }
}