import 'package:flutter/material.dart';

class customForm extends StatefulWidget {
  const customForm({super.key});

  @override
  State<customForm> createState() => _MycustomFromState();
}

class _MycustomFromState extends State<customForm> {
  final _formKey = GlobalKey<FormState>(); // unique value
  String _name = "";
  int _age = 0;
  String _selectedOption = "Option1";

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const Padding(padding: EdgeInsets.all(15)),
            TextFormField(
              maxLength: 20,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                // label: Text("Sign your name."),
                hintText: "Enter your name",
              ),
              onSaved: (newValue) {
                _name = newValue!;
              },
              validator: (value) {
                if (value == null || value.isEmpty) return "Can not Empty !";
                return null;
              },
            ),
            TextFormField(
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                label: Text("Enter your age"),
              ),
              onSaved: (newValue) {
                _age = int.parse(newValue.toString());
              },
              validator: (value) {
                if (value == null || value.isEmpty)
                  return "Age can not Empty!";
                else if (int.parse(value.toString()) < 1 ||
                    int.parse(value.toString()) > 80) {
                  return "Age between 1-80";
                }
                return null;
              },
            ),
            const SizedBox(height: 15),
            DropdownButtonFormField(
              value: _selectedOption,
              decoration: const InputDecoration(
                label: Text("Select option"),
                border: OutlineInputBorder(),
              ),
              items: ["Option1", "Option2", "Option3", "Option4"].map((value) {
                return DropdownMenuItem(value: value, child: Text(value));
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedOption = value!;
                });
              },
            ),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  _formKey.currentState!.save();
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        content: Text(
                          "Name: $_name \nAge: $_age \nOption: $_selectedOption",
                        ),
                      );
                    },
                  );
                }
              },
              child: const Text("Submit"),
            ),
          ],
        ),
      ),
    );
  }
}
