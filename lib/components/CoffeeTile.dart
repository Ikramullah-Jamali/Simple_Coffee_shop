// ignore_for_file: must_be_immutable, file_names

import 'package:coffee_shop/models/coffee.dart';
import 'package:material_ui/material_ui.dart';



class Coffeetile extends StatelessWidget {
  void Function()? onPressed;
  final Coffee coffee;
  final Widget icon;
   Coffeetile({super.key,required this.coffee,required this.onPressed,required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10,vertical: 20),
      margin: EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Color(0xFFFFFBF5),
      ),
      child: ListTile(
        title: Text(coffee.name,style: TextStyle(fontSize: 18),),
        subtitle: Text(coffee.price),
        leading: Image.asset(coffee.imagePath,height: 70,width: 70,),
        trailing: IconButton(
          onPressed:onPressed ,
          icon: icon
          )
      ),
    );
  }
}