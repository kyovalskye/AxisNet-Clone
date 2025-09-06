import 'package:axisnet_skibidi/widgets/card_widgets.dart';
import 'package:axisnet_skibidi/widgets/menu_widgets.dart';
import 'package:axisnet_skibidi/widgets/navbar_widgets.dart';
import 'package:axisnet_skibidi/widgets/bottom_sheet_widgets.dart';
import 'package:flutter/material.dart';

class HomePages extends StatelessWidget {
  const HomePages({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: NavbarWidgets(),
      backgroundColor: Color(0xFF6b3a8e),
      body: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(left: 20, top: 50),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hi, Kyovalskia  >',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      '0831 2656 8552',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.only(top: 40, left: 12),
                child: CardWidgets(),
              ),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: MenuWidgets(),
              ),
            ],
          ),

          /// Sheet ada di atas
          BottomSheetWidgets(),
        ],
      ),
    );
  }
}
