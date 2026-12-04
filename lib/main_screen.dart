
import 'package:flutter/material.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Chess Board",
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(
                width: 1.5,
                color: Colors.brown,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(8, (row) {
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(8, (col) {
                    return Container(
                      height: 40,
                      width: 38,
                      color: (row + col) % 2 == 0
                          ? Colors.black
                          : Colors.white,
                    );
                  }),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}
