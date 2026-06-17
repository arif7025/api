import 'package:flutter/material.dart';
import 'package:otp_authentication/api/model/model.dart';
import 'package:otp_authentication/api/service/api_sevice.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late Future<List<Model>> product;
  @override
  void initState() {
    super.initState();
    product = ApiSevice().fetch();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("ListView Builder")),
      body: Column(
        children: [
          Expanded(
            child: FutureBuilder<List<Model>>(
              future: product,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
              if (snapshot.hasError) {
  print("ERROR: ${snapshot.error}");
  return Center(
    child: Text("Error: ${snapshot.error}"),
  );
} else {
                  final produ = snapshot.data!;
                  return ListView.builder(
                    itemCount: produ.length,

                    itemBuilder: (context, index) {
                      final data = produ[index];
                      return ListTile(
                        leading: Image.network(data.image),
                        title: Text(data.title),
                        subtitle: Text("${data.price}"),
                      );
                    },
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
