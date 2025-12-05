import 'package:animate_do/animate_do.dart';
import 'package:day16_shopping/cart_item.dart';
import 'package:flutter/material.dart';

// import cart
import '../cart.dart';
import 'cart.dart';
import 'cart_item.dart';
import '../cart_page.dart';

class CategoryPage extends StatefulWidget {
  final String? title;
  final String? image;
  final String? tag;

  const CategoryPage({Key? key, this.title, this.image, this.tag})
      : super(key: key);

  @override
  _CategoryPageState createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  List<bool> liked = [false, false, false, false, false];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            Hero(
              tag: widget.tag!,
              child: Material(
                child: Container(
                  height: 360,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(widget.image!),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomRight,
                        colors: [
                          Colors.black.withOpacity(.8),
                          Colors.black.withOpacity(.1),
                        ],
                      ),
                    ),
                    child: Column(
                      children: <Widget>[
                        SizedBox(height: 40),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            IconButton(
                              icon: Icon(Icons.arrow_back_ios,
                                  color: Colors.white),
                              onPressed: () {
                                Navigator.pop(context);
                              },
                            ),
                            Row(
                              children: <Widget>[
                                FadeInUp(
                                  duration: Duration(milliseconds: 1200),
                                  child: IconButton(
                                    icon:
                                        Icon(Icons.search, color: Colors.white),
                                    onPressed: () {},
                                  ),
                                ),
                                FadeInUp(
                                  duration: Duration(milliseconds: 1200),
                                  child: IconButton(
                                    icon: Icon(Icons.favorite,
                                        color: Colors.white),
                                    onPressed: () {},
                                  ),
                                ),
                                FadeInUp(
                                  duration: Duration(milliseconds: 1300),
                                  child: IconButton(
                                    icon: Icon(Icons.shopping_cart,
                                        color: Colors.white),
                                    onPressed: () {
                                      // go to cart page
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (_) => CartPage()),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 40),
                        FadeInUp(
                          duration: Duration(milliseconds: 1200),
                          child: Text(
                            widget.title!,
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 40,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // PRODUCT LIST
            Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: <Widget>[
                  FadeInUp(
                    duration: Duration(milliseconds: 1400),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Text(
                          "Our Product",
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 18,
                              fontWeight: FontWeight.bold),
                        ),
                        Row(
                          children: <Widget>[
                            Text("View More",
                                style: TextStyle(color: Colors.grey)),
                            SizedBox(width: 5),
                            Icon(Icons.arrow_forward_ios,
                                size: 11, color: Colors.grey),
                          ],
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 20),

                  // PRODUK
                  FadeInUp(
                    duration: Duration(milliseconds: 1900),
                    child: makeProduct(
                      image: 'assets/images/sneakers.jpg',
                      title: 'Sneakers',
                      price: '500\$',
                      index: 0,
                    ),
                  ),
                  FadeInUp(
                    duration: Duration(milliseconds: 1600),
                    child: makeProduct(
                      image: 'assets/images/flatshoes.jpg',
                      title: 'Flatshoes',
                      price: '200\$',
                      index: 1,
                    ),
                  ),
                  FadeInUp(
                    duration: Duration(milliseconds: 1700),
                    child: makeProduct(
                      image: 'assets/images/jordan.jpg',
                      title: 'Jordan',
                      price: '100\$',
                      index: 2,
                    ),
                  ),
                  FadeInUp(
                    duration: Duration(milliseconds: 1800),
                    child: makeProduct(
                      image: 'assets/images/heels.jpg',
                      title: 'Heels',
                      price: '400\$',
                      index: 3,
                    ),
                  ),
                  FadeInUp(
                    duration: Duration(milliseconds: 1900),
                    child: makeProduct(
                      image: 'assets/images/boots.jpg',
                      title: 'Boots',
                      price: '900\$',
                      index: 4,
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  // product cart
  Widget makeProduct({
    required String image,
    required String title,
    required String price,
    required int index,
  }) {
    return Container(
      height: 200,
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
      ),
      child: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: LinearGradient(
            begin: Alignment.bottomRight,
            colors: [
              Colors.black.withOpacity(.8),
              Colors.black.withOpacity(.1),
            ],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            // LIKE BUTTON
            Align(
              alignment: Alignment.topRight,
              child: GestureDetector(
                onTap: () {
                  setState(() => liked[index] = !liked[index]);
                },
                child: Icon(
                  liked[index] ? Icons.favorite : Icons.favorite_border,
                  color: liked[index] ? Colors.red : Colors.white,
                  size: 28,
                ),
              ),
            ),

            // bottom row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: <Widget>[
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      title,
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                    Text(
                      price,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                // cart button
                GestureDetector(
                  onTap: () {
                    Cart.addItem(
                      CartItem(
                          image: image,
                          title: title,
                          price: double.parse(price.replaceAll("\$", ""))),
                    );

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("$title add to cart"),
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
                  child: Container(
                    width: 40,
                    height: 40,
                    margin: EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                    child: Center(
                      child: Icon(
                        Icons.add_shopping_cart,
                        size: 18,
                        color: Colors.grey[700],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ), //
      ),
    );
  }
}
