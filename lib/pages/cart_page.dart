import 'package:coffee_shop/components/CoffeeTile.dart';
import 'package:coffee_shop/const.dart';
import 'package:coffee_shop/models/coffee.dart';
import 'package:coffee_shop/models/coffee_shop.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  void removeFromCart(Coffee coffee){
    Provider.of<CoffeeShop>(context,listen: false).removeItemFromCar(coffee);
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("${coffee.name} removed from cart",style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),),
      duration: Duration(seconds: 1),
      backgroundColor: Color(0xFF4A2C2A),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10)),
      ));
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(centerTitle: true,title: Text("Your Cart",style: TextStyle(color: Colors.white,fontSize: 30,fontWeight: FontWeight.w500),),backgroundColor: Color(0xFF4A2C2A),),
      body: Consumer<CoffeeShop>(
      builder: (context,value,child)
      =>SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            SizedBox(height: 15,),
           if(value.userCart.isEmpty) Expanded(child: Center(child: Text("Cart is Empty",style: TextStyle(fontSize: 16),)))
           else
            Expanded(child:
              ListView.builder(
                itemCount: value.userCart.length,
                itemBuilder: (context,index){
                  Coffee eachCoffee=value.userCart[index];
                  return Coffeetile(coffee: eachCoffee, onPressed:()=> removeFromCart(eachCoffee), icon: Icon(Icons.delete,color: Colors.red,));
                }
              )
            )
            
          ],
        ),
      ),
    )
    ),
    );
  }
}