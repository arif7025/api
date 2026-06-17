import 'package:flutter/material.dart';
import 'package:otp_authentication/api/model/model.dart';
import 'package:otp_authentication/api/service/api_sevice.dart';

class ApiPost extends StatefulWidget {
  const ApiPost({super.key});

  @override
  State<ApiPost> createState() => _ApiPostState();
}

class _ApiPostState extends State<ApiPost> {
  void product() async {
    final myProduct = Model(
      title: 'name',
      price: 10,
      description: 'jhdgdacgjvjxgcvjc',
      category: 'ahjhcadhjc',
      image: 'http://assets/images/Google Icon.png',
      id: 1
    );
    final response = await ApiSevice().createUser(myProduct);
  }

  TextEditingController productcontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextFormField(
              controller: TextEditingController(),
              decoration: InputDecoration(
                hintText: 'product',
                fillColor: Colors.amber,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                product();
              },
              child: Text("upload"),
            ),
          ],
        ),
      ),
    );
  }
}
