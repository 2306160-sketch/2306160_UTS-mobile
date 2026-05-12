import 'package:flutter/material.dart';

//ikin form,
//ketika kliklist masuk ke page baru deskripsi,
//icon yang centang sebelum centang atau belum dibuka, ketika sudah dibuka jadi centang
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _levelController = TextEditingController();
  final TextEditingController _rankController = TextEditingController();
  final TextEditingController _jobController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Text("Login"),

            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: "Nama",
                hint: Text("input nama"),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue, width: 2),
                ),
                errorBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.red, width: 2),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.redAccent, width: 2),
                ),
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "nama harus diisi";
                }
                return null;
              },
            ),

            TextFormField(
              controller: _levelController,
              decoration: InputDecoration(
                labelText: "Level",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(
              child: ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Navigator.pushReplacementNamed(
                      context,
                      "/",
                      arguments: {"name": _nameController.text},
                    );
                  } // Navigator.pushNamed(context, "/");
                },
                child: Text("Login"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
