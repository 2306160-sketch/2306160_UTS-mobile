import 'package:flutter/material.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _levelController = TextEditingController();
  final TextEditingController _rankController = TextEditingController();
  final TextEditingController _jobController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Register"),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: "Nama",
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Nama tidak boleh kosong";
                }
                return null;
              },
            ),
            SizedBox(height: 12),
            TextFormField(
              controller: _passwordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.length < 8) {
                  return "Password minimal terdiri dari 8 karakter";
                }
                return null;
              },
            ),
            SizedBox(height: 12),
            TextFormField(
              controller: _levelController,
              decoration: InputDecoration(
                labelText: "Level",
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || !RegExp(r'^[0-9]+$').hasMatch(value)) {
                  return "Level hanya boleh di isi angka";
                }
                return null;
              },
            ),
            SizedBox(height: 12),
            TextFormField(
              controller: _rankController,
              decoration: InputDecoration(
                labelText: "Rank",
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || !RegExp(r'^[a-zA-Z]+$').hasMatch(value)) {
                  return "Rank hanya boleh di isi huruf";
                }
                return null;
              },
            ),
            SizedBox(height: 12),
            TextFormField(
              controller: _jobController,
              decoration: InputDecoration(
                labelText: "Job",
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Job tidak boleh kosong";
                }
                return null;
              },
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  Navigator.pushReplacementNamed(
                    context,
                    "/",
                    arguments: {
                      "name": _nameController.text,
                      "level": int.tryParse(_levelController.text) ?? 0,
                      "rank": _rankController.text,
                      "job": _jobController.text,
                    },
                  );
                }
              },
              child: Text("Register"),
            ),
          ],
        ),
      ),
    );
  }
}
