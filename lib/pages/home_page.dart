import 'package:coffee_shop/components/bottom_navigation_bar.dart';
import 'package:coffee_shop/const.dart';
import 'package:coffee_shop/pages/shop_page.dart';
import 'package:coffee_shop/pages/cart_page.dart';
import 'package:material_ui/material_ui.dart';

// ignore: must_be_immutable
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  
 int selectedIndex=0;
 void navigateBottomBar(int index){
 setState(() {
    selectedIndex=index;
 });
 }
 final List<Widget> pages=[
  ShopPage(),
  CartPage(),
 ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      bottomNavigationBar: MyNavigationBar(
        onTabChange: (index) => navigateBottomBar(index),
      ),
      body: pages[selectedIndex],
    );
  }
}