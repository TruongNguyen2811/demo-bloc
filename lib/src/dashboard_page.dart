import 'package:demo_bloc/src/demo_cubit/mutiple_state/view/home_view_multiple.dart';
import 'package:demo_bloc/src/demo_cubit/unifield_state/view/home_page.dart';
import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dashboard'),
      ),
      body: Center(
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => HomePage()),
                );
              },
              child: const Text("Home unifield state"),
            ),
            const SizedBox(
              height: 4,
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => HomeMultipleView()),
                );
              },
              child: const Text("Home multiple state"),
            ),
          ],
        ),
      ),
    );
  }
}
