import 'package:flutter/material.dart';
import 'package:interceptors/core/network/dio_client.dart';

class NewUser extends StatelessWidget {
  const NewUser({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController name = TextEditingController();
    TextEditingController job = TextEditingController();

    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          TextField(
            decoration: InputDecoration(hint: Text('email')),
            controller: name,
          ),
          TextField(
            controller: job,
            decoration: InputDecoration(hint: Text('role')),
          ),
          ElevatedButton(
            onPressed: () {
             DioClient dioClient = DioClient();
                  dioClient.createUser(name.text, job.text);
                     
            },
            child: Text('REGISTER USER'),
          ),
        ],
      ),
    );
  }
}
