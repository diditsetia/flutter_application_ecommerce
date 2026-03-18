import 'package:flutter/material.dart';

class DetailProductScreen extends StatefulWidget {
  const DetailProductScreen({super.key});

  @override
  State<DetailProductScreen> createState() => _DetailProductScreenState();
}

class _DetailProductScreenState extends State<DetailProductScreen> {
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
          width: width,
          color: Color(0xffEBEEEA),
          child: Stack(
            children: [
              Padding(
                padding: EdgeInsetsGeometry.only(top: 180, right: 20, left: 20),
                child: Image.asset(
                  'assets/images/detail_eyeglases.png',
                  fit: BoxFit.contain,
                ),
              ),
              Padding(
                padding: EdgeInsets.only(top: 50, right: 20, left: 20),
                child: SizedBox(
                  height: 50,
                  width: width,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Icon(Icons.arrow_back),
                      ),
                      Text(
                        'Choose Your Color',
                        style: TextStyle(color: Color(0xffABAEAA)),
                      ),
                      Icon(Icons.favorite, color: Color(0xffCA3870)),
                    ],
                  ),
                ),
              ),

              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: GestureDetector(
                  onTap: () => {},
                  child: Container(
                    padding: EdgeInsets.only(top: 30, left: 30, right: 30),
                    height: 270,
                    width: 200,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 255, 255, 255),
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Eclipse v2',
                              style: TextStyle(
                                fontSize: 28,
                                fontFamily: "PoppinsBold",
                                color: Color(0xFF142E1A),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.only(
                                left: 16,
                                right: 16,
                                top: 4,
                                bottom: 4,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                color: Color(0xffDCE3D7),
                              ),
                              child: Text(
                                'ERO2542',
                                style: TextStyle(
                                  // fontSize: 28,
                                  // fontFamily: "PoppinsSemiBold",
                                  color: Color(0xFF142E1A),
                                ),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "\$165.00",
                              style: TextStyle(
                                fontSize: 28,
                                fontFamily: "PoppinsBold",
                                color: Color(0xFF142E1A),
                              ),
                            ),
                            SizedBox(width: 4),

                            Text(
                              "\$200.00",
                              style: TextStyle(
                                decoration: TextDecoration.lineThrough,
                                color: Color(0xFF142E1A),
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Height :",
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontFamily: "PoppinsRegular",
                                        color: Color(0xff747474),
                                      ),
                                    ),
                                    Text(
                                      "4 cm",
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontFamily: "PoppinsBold",
                                        color: Color(0xFF142E1A),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),

                            dashedLineVertical(),

                            Row(
                              children: [
                                Column(
                                  children: [
                                    Text(
                                      "Width :",
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontFamily: "PoppinsRegular",
                                        color: Color(0xFF747474),
                                      ),
                                    ),
                                    Text(
                                      "15 cm",
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontFamily: "PoppinsBold",
                                        color: Color(0xFF142E1A),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),

                            dashedLineVertical(),

                            Row(
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      "Material",
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontFamily: "PoppinsRegular",
                                        color: Color(0xFF747474),
                                      ),
                                    ),
                                    Text(
                                      "Glass",
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontFamily: "PoppinsBold",
                                        color: Color(0xFF142E1A),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 20),
                        Container(
                          height: 50,
                          // width: 200,
                          decoration: BoxDecoration(
                            color: Color(0xFF142E1A),
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: Align(
                            alignment: Alignment.center,
                            child: Text(
                              "Add to Cart",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontFamily: "PoppinsRegular",
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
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

Widget dashedLineVertical({double height = 40}) {
  return SizedBox(
    height: height,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(
        7,
        (index) => Container(width: 2, height: 4, color: Colors.grey),
      ),
    ),
  );
}
