import 'package:flutter/material.dart';
import 'package:otp_authentication/api/model/model.dart';
import 'package:otp_authentication/api/service/api_sevice.dart';

class ApiSingle extends StatefulWidget {
  const ApiSingle({super.key});

  @override
  State<ApiSingle> createState() => _HomeState();
}

class _HomeState extends State<ApiSingle> {
  late Future<Model> product;
  @override
  void initState() {
    super.initState();
    product = ApiSevice().fetchSingleProduct(1);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("ListView Builder")),
      body: Column(
        children: [
          Expanded(
            child: FutureBuilder<Model>(
              future: product,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }

                if (!snapshot.hasData) {
                  return const Center(child: Text('No Product Found'));
                }

                final data = snapshot.data!;

                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(child: Image.network(data.image, height: 200)),
                      const SizedBox(height: 20),
                      Text(
                        data.title,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text("₹${data.price}"),
                      const SizedBox(height: 10),
                      Text(data.category),
                      const SizedBox(height: 10),
                      Text(data.description),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
