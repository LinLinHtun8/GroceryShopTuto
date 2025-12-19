import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:goge_ytb_pj/models/cart_modle.dart';
import 'package:provider/provider.dart';


class cartPage extends StatefulWidget {
  const cartPage({super.key});

  @override
  State<cartPage> createState() => _cartPageState();
}

class _cartPageState extends State<cartPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Text("My Cart"),
            Icon(Icons.shopping_bag)
          ],
        ),
        backgroundColor: Colors.blue[500],
      ),
      body: Consumer<Cart>(
        builder: (context, value, child){
          return  Column(
            children: [
              Expanded(child: ListView.builder(
                padding: EdgeInsets.all(12),
                itemCount: value.cartItems.length,
                itemBuilder: (context, index){
                  return Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: value.cartItems[index][3][100],
                        borderRadius: BorderRadius.circular(8)
                      ),
                      child: ListTile(
                        leading: Image.asset(value.cartItems[index] [2]),
                        title: Text( value.cartItems[index][0], style: TextStyle(fontSize: 24,),),
                        subtitle: Text("\$${value.cartItems[index][1]}"),
                        trailing: IconButton(
                            icon: Icon(Icons.cancel),
                            onPressed: (){
                              String rItem = Provider.of<Cart>(context, listen:  false)
                                  .removeItem(index);
                              Fluttertoast.showToast(msg: "-1 $rItem from Your Bucket",);
                            },
                        ),
                      )
                    ),
                  );
                },

              )
              ),
            ],
          );
        },
      )
    );
  }
}
