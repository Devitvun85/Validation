import 'package:flutter/material.dart';
import 'package:grocery_project/models/grocery.dart';
import 'package:grocery_project/service/grocery_service.dart';
import 'package:grocery_project/ui/grocery/grocery_form.dart';
import 'package:grocery_project/ui/grocery/grocery_tile.dart';

class GroceryScreen extends StatefulWidget {
  const GroceryScreen({super.key, required this.groceryService});

  final GroceryService groceryService;

  @override
  State<GroceryScreen> createState() {
    return _GroceryScreenState();
  }
}

class _GroceryScreenState extends State<GroceryScreen> {
  // void onGroceryCreated(Grocery grocery) {
  //   setState(() {
  //     widget.groceryService.addGrocery(grocery);
  //   });
  // }

  void onCreateGrocery() async {
    // TODO: Task 1.3 : open the GroceryForm in a modal bottom sheet
    //   showModalBottomSheet(context: context,
    //   isScrollControlled: true,
    //   builder: (context) =>  GroceryForm(),);
    //2.4
    final Grocery? newGocery = await showModalBottomSheet(
      //where ti show : mylocation
      context: context,
      isScrollControlled: true,
      builder: (context) =>
         GroceryForm(
          //Create a GroceryForm. Give it my function onGroceryCreated
          //and call that function onCreated inside the form.
        ),
      
    );
    // TODO Part 3 : get the created grocery,
    //   add it using the grocery service and refresh the screen
      if (newGocery == null) {//the user did not create a grocer=> stop.
      return;
    }
    setState(() {
      widget.groceryService.addGrocery(newGocery);
    });
  }

  // TODO Part 4 : create onRemoveGrocery(Grocery grocery)
  //   remove the grocery using the grocery service and refresh the screen

  Widget get content {
    Widget content = const Center(child: Text('No items added yet.'));
    //use
    List<Grocery> allGrocery = widget.groceryService.groceries;
    if (allGrocery.isNotEmpty) {
      content = ListView.builder(
        itemCount: widget.groceryService.groceries.length,
        itemBuilder: (context, index) {
          Grocery grocery = widget.groceryService.groceries[index];

          // TODO Part 4 : wrap the tile in a Dismissible to remove it on swipe
          return GroceryTile(grocery: grocery);
        },
      );
    }
    return content;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(onPressed: onCreateGrocery, icon: Icon(Icons.add)),
        ],
        title: const Text('Your Groceries'),
      ),
      body: content,
    );
  }
}
