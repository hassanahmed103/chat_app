import 'package:flutter/material.dart';

class BadRouteScreen extends StatelessWidget {
  const BadRouteScreen({super.key});
  static const route = '/undefined-route';

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
         title: const Text('noRouteFound'),
        centerTitle: true,
      ),
       body: const Center(child: Text('noRouteFound')),
    );
  }
}
