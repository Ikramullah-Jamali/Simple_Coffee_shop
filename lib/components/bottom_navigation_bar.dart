import 'package:material_ui/material_ui.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

// ignore: must_be_immutable
class MyNavigationBar extends StatelessWidget {
  void Function(int)? onTabChange;
   MyNavigationBar({super.key,required this.onTabChange});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(25),
      child: GNav(
        onTabChange: (value) => onTabChange!(value),
        color: Colors.brown,
        activeColor:Colors.white,
        tabBackgroundColor: Colors.brown.shade300,
        tabBorderRadius: 24,
        tabActiveBorder: Border.all(color: Colors.white),
        mainAxisAlignment: MainAxisAlignment.center,
        tabs: [
          GButton(icon: Icons.home,text:'Shop'),
          GButton(icon: Icons.shopping_bag_outlined,text: "Cart",)
        ]
        ),
    );
  }
}