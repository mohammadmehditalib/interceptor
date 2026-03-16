import 'package:flutter/material.dart';
import 'package:interceptors/core/network/dio_client.dart';
import 'package:interceptors/features/new_user.dart';

class FirstPage extends StatelessWidget {
  const FirstPage({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController emailController = TextEditingController();
    TextEditingController password = TextEditingController();

    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          TextField(
            controller: emailController,
            decoration: InputDecoration(hintText: 'Enter Email'),
          ),
          TextField(
            controller: password,
            decoration: InputDecoration(hintText: 'Enter password'),
          ),
          Row(
            children: [
              GestureDetector(
                child: Text('Create a new'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => NewUser()),
                  );
                },
              ),
              ElevatedButton(
                onPressed: () {
                  DioClient dioClient = DioClient();
                  dioClient.login(emailController.text, password.text);
                },
                child: Text('LOGIN'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
