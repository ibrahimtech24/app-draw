import 'package:api_course/Model/product_model.dart';
import 'package:api_course/Service/APi_service.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final get = ApiService().fetchCategory();
    return Scaffold(
      appBar: AppBar(title: const Text('fetch Data from API')),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              FutureBuilder(
                future: get,
                builder:
                    (BuildContext context, AsyncSnapshot<Category?> snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (snapshot.hasError) {
                        return Text('Error: ${snapshot.error}');
                      } else if (snapshot.hasData) {
                        final Category = snapshot.data!;
                        return Column(
                          children: [
                            Text('Product Title: ${Category.name}'),
                            Text('Price: \$${Category.id}'),
                            Text('Category: ${Category.slug}'),
                            Image.network(Category.image),
                          ],
                        );
                      } else {
                        return const Text('No data found');
                      }
                    },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
