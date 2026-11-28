import 'package:coffee_shop/models/coffee_shop.dart';
import 'package:coffee_shop/pages/home_page.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
void main(){
  runApp(MyApp());
}
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
   return ChangeNotifierProvider(
    create: (context)=>CoffeeShop(),
    builder: (context,child)=> MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    ),
    );
    
  }
}