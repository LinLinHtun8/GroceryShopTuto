import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'cartPage.dart';
import 'componemts/grocery_item_tile.dart';
import 'models/cart_modle.dart';


class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(

        floatingActionButton: FloatingActionButton(
          onPressed: ()=> Navigator.push(context, MaterialPageRoute(builder: (context)=> cartPage())),
          backgroundColor: Colors.black,
          child: Icon(Icons.shopping_bag, color: Colors.white,),
        ),
        
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            SizedBox(height: 48,),
            //good moring
            Padding(
                padding: EdgeInsets.all(24.0),
                child: Text("Good Mornings",)),
            
            //let's order freshh items for you
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Text("Let's order fresh items for you",
                style: GoogleFonts.notoSerif(
                    fontSize: 36,
                    fontWeight: FontWeight.bold
                ),),
            ),
            // divider

            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: Divider(thickness: 0.5,),
            ),
      
            //fresh items + grid
            Expanded(
              child: Consumer<Cart>(
                  builder: (context, value, child){
                    return GridView.builder(
                        padding: EdgeInsets.all(12),
                        itemCount: value.shopItems.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                          childAspectRatio: 1/1.3
                        ),
                        itemBuilder: (context, index){
                          return GroceryItemTile(
                            itemName:  value.shopItems[index][0],
                            itemPrice: value.shopItems[index][1],
                            imagePath: value.shopItems[index][2],
                            color: value.shopItems[index][3],
                            onPressed: (){
                               var addItem = Provider.of<Cart>(context, listen: false).
                              addItem(index);
                                Fluttertoast.showToast(msg: "Add 1 $addItem to Your Bucket");
                            },
                          );
                        }
                    );
                  }
              )

            ),


          ],
        ),
      ),
    );
  }
}
