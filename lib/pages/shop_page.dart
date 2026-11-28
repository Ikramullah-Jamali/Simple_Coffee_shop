// ignore_for_file: body_might_complete_normally_nullable, unused_element, unused_label

import 'package:coffee_shop/components/CoffeeTile.dart';
import 'package:coffee_shop/const.dart';
import 'package:coffee_shop/models/coffee.dart';
import 'package:coffee_shop/models/coffee_shop.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
class ShopPage extends StatefulWidget {
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
  void addToCart(Coffee coffee){
    Provider.of<CoffeeShop>(context,listen: false).addItemToCart(coffee);
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("${coffee.name} added to cart"),
      backgroundColor: Color(0xFF4A2C2A),
      behavior: SnackBarBehavior.floating,
      duration: Duration(seconds: 1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      

      ));
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(centerTitle: true,title: Text("Tea Shop",style: TextStyle(color: Colors.white,fontWeight: FontWeight.w500,fontSize: 30),),backgroundColor: Color(0xFF4A2C2A),),
      body: Consumer<CoffeeShop> (builder:(context,value,child)=> SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            SizedBox(height: 20,),
            Text("How would you like your Coffee?",style: TextStyle(fontSize: 21),),
            SizedBox(height: 28,),
            Expanded(
              child:ListView.builder(
                itemCount:value.coffeeShop.length,
                itemBuilder: (context,index){
                  Coffee eachCoffee=value.coffeeShop[index];
                  return Coffeetile(
                    coffee: eachCoffee,
                    icon: Icon(Icons.add,color: Color(0xFFC67C4E),),
                    onPressed: () => addToCart(eachCoffee),
                    );
              })
            )
          ],
        ),
      ),
    ),
   ),
    );
   }
}