import 'package:flutter/material.dart';
import 'package:flutter_application_ecommerce/product_screen.dart';

void main() {
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: null,
        body: Container(
          height: height,
          color: Color(0xFFDBDCD3),
          child: Stack(
            children: [
              Positioned(
                left: -25,
                right: -20,
                bottom: -25,
                child: Image.asset(
                  'assets/images/people_1.png',
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: EdgeInsetsGeometry.only(top: 72, right: 30, left: 30),
                child: Text(
                  'The Future Looks Bright',
                  style: TextStyle(
                    fontSize: 68,
                    fontFamily: "PoppinsBold",
                    height: 0.9,
                    color: Color(0xFF162D1A),
                  ),
                ),
              ),
              Positioned(
                left: 30,
                right: 30,
                bottom: 35,
                child: GestureDetector(
                  onTap: () =>
                      Navigator.of(context).push(_createRoute(context)),
                  child: Container(
                    height: 50,
                    width: 200,
                    decoration: BoxDecoration(
                      color: Color(0xFF142E1A),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Align(
                      alignment: Alignment.center,
                      child: Text(
                        "Go Shopping",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontFamily: "PoppinsRegular",
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Route _createRoute(BuildContext context) {
  return PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) => ProductScreen(),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      const begin = Offset(1.0, 0.0);
      const end = Offset.zero;

      var tween = Tween(begin: begin, end: end);
      var offsetAnimation = animation.drive(tween);

      return SlideTransition(position: offsetAnimation, child: child);
    },
  );
}
