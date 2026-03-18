import 'package:flutter/material.dart';
import 'package:flutter_application_ecommerce/detail_product_screen.dart';
import 'package:flutter_application_ecommerce/product_model.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  List<ProductModel> products = [
    ProductModel(
      name: "Hyper",
      image: "assets/images/eg_1.png",
      price: 99.00,
      discPrice: 0,
    ),
    ProductModel(
      name: "Frame V1",
      image: "assets/images/eg_2.png",
      price: 82.00,
      discPrice: 99.50,
    ),
    ProductModel(
      name: "Eclipse",
      image: "assets/images/eg_3.png",
      price: 70.00,
      discPrice: 86.00,
    ),
    ProductModel(
      name: "Spectra",
      image: "assets/images/eg_4.png",
      price: 54.50,
      discPrice: 0,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: null,
        body: Container(
          color: Colors.white,
          height: height,
          width: width,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Container(
                    height: height - 115,
                    decoration: BoxDecoration(
                      color: Color(0xFFEEF1EE),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsetsGeometry.only(
                        left: 20,
                        right: 20,
                        top: 64,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    '16',
                                    style: TextStyle(
                                      fontSize: 64,
                                      fontFamily: "PoppinsBold",
                                      color: Color(0xFF142E1A),
                                    ),
                                  ),
                                  SizedBox(width: 8),
                                  SizedBox(
                                    width: 150,
                                    child: Text(
                                      'New Arrivals',
                                      style: TextStyle(
                                        fontSize: 30,
                                        fontFamily: 'PoppinsBold',
                                        height: 1.0,
                                        color: Color(0xFF142E1A),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(25),
                                ),
                                child: IconButton(
                                  icon: Icon(Icons.filter_alt_outlined),
                                  color: Color(0xFF142E1A),
                                  onPressed: () {
                                    // buka halaman filter
                                  },
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Container(
                            padding: EdgeInsets.only(left: 4, right: 4),
                            height: 50,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(25),
                            ),
                            child: TextField(
                              textAlignVertical: TextAlignVertical.center,
                              decoration: InputDecoration(
                                isDense: true,

                                // 🔥 bikin text lebih mepet
                                contentPadding: EdgeInsets.only(left: 0),

                                hintText: "Search Yours Product",
                                hintStyle: TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFFBFBFBF),
                                  // fontFamily: "Roboto",
                                ),

                                // 🔥 cara aman besarin icon
                                prefixIcon: Padding(
                                  padding: const EdgeInsets.only(
                                    top: 6,
                                    left: 20,
                                    right: 4,
                                  ),
                                  child: Icon(
                                    Icons.search,
                                    size: 28,
                                    color: Color(0xFFBFBFBF),
                                  ),
                                ),

                                border: InputBorder.none,
                              ),
                            ),
                          ),
                          SizedBox(height: 20),

                          Expanded(
                            child: GridView.count(
                              crossAxisCount: 2,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                              childAspectRatio: 150 / 205,
                              padding: EdgeInsets.only(bottom: 16),

                              children: products.map((item) {
                                return buildCard(item);
                              }).toList(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 32),
              Container(
                padding: EdgeInsets.only(left: 20, right: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset(
                      'assets/images/dot_menu.png',
                      fit: BoxFit.contain,
                      height: 20,
                    ),
                    Text(
                      'Luxora',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF142E1A),
                      ),
                    ),
                    Container(
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Icon(
                            Icons.shopping_bag_outlined,
                            size: 32,
                            color: Colors.black,
                          ),

                          // Badge angka
                          Positioned(
                            right: -2,
                            top: -2,
                            child: Container(
                              padding: EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                color: Colors.pink,
                                shape: BoxShape.circle,
                              ),
                              child: Text(
                                '2',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildCard(ProductModel item) {
    return GestureDetector(
      onTap: () => Navigator.of(context).push(_createRoute(context)),
      child: Container(
        padding: EdgeInsets.all(16),
        height: 200,
        width: 150,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),

        child: Stack(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  item.name,
                  style: TextStyle(
                    fontSize: 14,
                    fontFamily: "PoppinsSemiBold",
                    color: Color(0xFF142E1A),
                  ),
                ),

                GestureDetector(
                  onTap: () {
                    setState(() {
                      item.isFavorite = !item.isFavorite;
                    });
                  },
                  child: Icon(
                    item.isFavorite
                        ? Icons.favorite_rounded
                        : Icons.favorite_outline_rounded,
                    color: item.isFavorite
                        ? Color(0xffCA3870)
                        : Color(0xFFC7C7C7),
                  ),
                ),
              ],
            ),

            Center(child: Image.asset(item.image, fit: BoxFit.contain)),

            Align(
              alignment: Alignment.bottomLeft,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ===== DISCOUNT (hanya tampil kalau > 0) =====
                  if (item.discPrice > 0)
                    Text(
                      "\$${item.discPrice}",
                      style: TextStyle(
                        decoration: TextDecoration.lineThrough,
                        color: Color(0xFF142E1A),
                        fontSize: 12,
                      ),
                    ),

                  // ===== HARGA UTAMA =====
                  Text(
                    "\$${item.price}",
                    style: TextStyle(
                      fontSize: 16,
                      fontFamily: "PoppinsSemiBold",
                      color: Color(0xFF142E1A),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Route _createRoute(BuildContext context) {
  return PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) =>
        DetailProductScreen(),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      const begin = Offset(1.0, 0.0);
      const end = Offset.zero;

      var tween = Tween(begin: begin, end: end);
      var offsetAnimation = animation.drive(tween);

      return SlideTransition(position: offsetAnimation, child: child);
    },
  );
}
