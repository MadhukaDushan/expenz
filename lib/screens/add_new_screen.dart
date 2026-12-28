import 'package:material_ui/material_ui.dart';

class AddNewScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<AddNewScreen> createState() => _AddNewScreenState();
}

class _AddNewScreenState extends State<AddNewScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add New "),
      ),
    );;
  }
}
