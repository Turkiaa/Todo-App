import 'package:flutter/material.dart';

class Testwidget extends StatelessWidget {
  final formKey = GlobalKey<FormState>();

  var titleController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('text Widget '),
      ),
      body: Form(
        key: formKey,
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
          controller: titleController ,
          keyboardType: TextInputType.text,
          onTap: () {
            print('TextField tapped!');
          },
          obscureText: false,
          validator: (value){
            if (value == null || value.isEmpty){
              return 'Title must not be empty';
            }
            return null ;
          },
          decoration: InputDecoration(
            labelText: 'title',
            border: OutlineInputBorder(),
          ),
              ),

            ],
          ),
        ),

      ),
    );
  }
}
