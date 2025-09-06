import 'package:flutter/material.dart';

class BottomSheetWidgets extends StatelessWidget {
  BottomSheetWidgets({super.key});

  final List<Map<String, dynamic>> menuItems = [
    {"icon": Icons.bar_chart, "label": "Rekomendasi"},
    {"icon": Icons.star, "label": "Favorit"},
    {"icon": Icons.local_offer, "label": "Promo"},
    {"icon": Icons.history, "label": "Riwayat"},
  ];

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.5,
      minChildSize: 0.3,
      maxChildSize: 0.96,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
            boxShadow: [BoxShadow(blurRadius: 5, color: Colors.black26)],
          ),
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 16),
            controller: scrollController,
            children: [
              Center(
                child: Container(
                  margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  height: 4,
                  width: 40,
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Color(0xFFfd1f8d),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hanya Untukmu',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),

                    Text(
                      'Kita siapin kuota yang cocok buat temenin kamu internetan',
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                    SizedBox(height: 12),

                    // scroll horizontal button (start)
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: List.generate(menuItems.length, (index) {
                          return Padding(
                            padding: EdgeInsets.only(right: 8),
                            child: Material(
                              color: Color(0xff733896),
                              borderRadius: BorderRadius.circular(50),
                              child: InkWell(
                                onTap: () {
                                  print("${menuItems[index]['label']} diklik");
                                },
                                borderRadius: BorderRadius.circular(50),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 8,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        menuItems[index]['icon'],
                                        color: Colors.white,
                                        size: 18,
                                      ),
                                      SizedBox(width: 6),
                                      Text(
                                        menuItems[index]['label'],
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.white,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                    SizedBox(height: 20),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: List.generate(3, (context) {
                          return Padding(
                            padding: EdgeInsets.only(right: 10),
                            child: Container(
                              width: 130,
                              height: 110,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
