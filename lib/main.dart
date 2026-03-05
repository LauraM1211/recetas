import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            "RECETA",
            style: TextStyle(fontSize: 24, color: Colors.white),
          ),
          backgroundColor: Colors.cyan,
        ),
        body: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              /// PARTE IZQUIERDA (TEXTO)
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  /// TITULO (FUERA DEL CUADRO)
                  const Text(
                    "Strawberry Pavlova",
                    style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 50),

                  /// DESCRIPCIÓN (FUERA DEL CUADRO)
                  const SizedBox(
                    width: 350,
                    child: Text(
                      "Pavlova is a meringue-based dessert named after the Russian ballerina Anna Pavlova. "
                      "Pavlova features a crisp crust and soft, light inside, topped with fruit and whipped cream.",
                      textAlign: TextAlign.center,
                    ),
                  ),

                  const SizedBox(height: 40),

                  /// CUADRO
                  Container(
                    width: 350,
                    padding: const EdgeInsets.all(50),
                    decoration: BoxDecoration(color: Colors.grey[200]),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        /// ESTRELLAS Y REVIEWS
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              children: const [
                                Icon(Icons.star, color: Colors.black),
                                Icon(Icons.star, color: Colors.black),
                                Icon(Icons.star, color: Colors.black),
                                Icon(Icons.star, color: Colors.black),
                                Icon(Icons.star_border, color: Colors.black),
                              ],
                            ),
                            const SizedBox(width: 30),
                            const Text(
                              "170 Reviews",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),

                        const SizedBox(height: 40),

                        /// PREP COOK FEEDS
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: const [
                            Column(
                              children: [
                                Icon(Icons.kitchen, color: Colors.green),
                                SizedBox(height: 20),
                                Text("PREP:"),
                                Text("25 min"),
                              ],
                            ),

                            Column(
                              children: [
                                Icon(Icons.timer, color: Colors.green),
                                SizedBox(height: 20),
                                Text("COOK:"),
                                Text("1 hr"),
                              ],
                            ),

                            Column(
                              children: [
                                Icon(Icons.restaurant, color: Colors.green),
                                SizedBox(height: 20),
                                Text("FEEDS:"),
                                Text("4-6"),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              /// IMAGEN DERECHA
              Image.network(
                "assets/recetas.jpg",
                width: 450,
                height: 600,
                fit: BoxFit.cover,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
