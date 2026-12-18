import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:grocery_project/models/grocery.dart';
import 'package:grocery_project/models/grocery.dart';

class GroceryForm extends StatefulWidget {
  const GroceryForm({super.key,});


  @override
  State<GroceryForm> createState() => _GroceryFormState();
}

class _GroceryFormState extends State<GroceryForm> {
  String itemName = "";

  String itemQuantity = '';
//2.2
  GroceryCategory itemCategory = GroceryCategory.fruit;

  bool get showMessage => itemName.isNotEmpty;
  bool get isValueValid => itemName.length >= 5 && itemName.contains("ronan");
  String get messageText =>
      isValueValid ? "Valid" : "5 chars min and should contain ronan";

  Color get messageColor => isValueValid ? Colors.green : Colors.red;

  // TODO: Task 2.1 : add the quantity state + its validation (between 5 and 10)
  bool get showQuantity => itemQuantity.isNotEmpty;
  bool get isQuantityValid {
    int? quantity = int.tryParse(itemQuantity);
    if (quantity == null) {
      return false;
    } else {
      return quantity >= 5 && quantity <= 10;
    }
  }
  String get quantityMessageText =>
      isQuantityValid ? "valid" : "Quantity must be between 5 and 10";
  Color get quantityMessageColor => isQuantityValid ? Colors.green : Colors.red;

  void onQuantityChange(String newValue) {
    setState(() {
      itemQuantity = newValue;
    });
  }

  // TODO Task 2.2 : add the selected category state
  void onCategoryChagne(GroceryCategory? newValue) {
    if (newValue == null) return;
    setState(() {
      itemCategory = newValue;
    });
  }

  // TODO Task 2.3 : add a getter isFormValid
  bool get isFormValid {
    if (isValueValid && isQuantityValid) {
      return true;
    } else {
      return false;
    }
  }

  void onCreate() {
    // TODO Task 2.4 :
    //  1 - Create a grocery with the name, quantity and category ...Navigator.pop
    // final int? quantity = int.tryParse(itemQuantity);
    // // If the text cannot be converted to a number, stop here.
    // if (quantity == null) return null;
    // final newGrocery = Grocery(
    //   name: itemName,
    //   quantity: int.parse(itemQuantity),
    //   category: itemCategory,
    // );
    //   2 - Send it back to the GroceryScreen and close the form
    // Navigator.pop<Grocery>(context,newGrocery);

    //   2 - Send it back to the GroceryScreen and close the form
    final int? quantity = int.tryParse(itemQuantity);
    if (quantity == null) return ;
    final newGrocery = Grocery(
      name: itemName,
      quantity: quantity,
      category: itemCategory,
    );
// Close this form and send newGrocery back to the screen that opened it.
    Navigator.pop<Grocery>(context, newGrocery);       
  }

  void onCancel() {
    // Close the modal
    Navigator.pop(context);
  }

  void onNameChanged(String newValue) {
    setState(() {
      itemName = newValue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text("Add a new item", style: TextStyle(fontSize: 20)),
          TextField(
            decoration: InputDecoration(label: Text("Title")),
            onChanged: onNameChanged,
          ),
          if (showMessage)
            Text(messageText, style: TextStyle(color: messageColor)),

          // TODO: Task 2.1 : add the quantity TextField (digits only) + its message
          TextField(
            decoration: InputDecoration(label: Text('Quantity')),
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            onChanged: onQuantityChange,
          ),
          if (showQuantity)
            Text(
              quantityMessageText,
              style: TextStyle(color: quantityMessageColor),
            ),
          // TODO Task 2.2 : add the category DropdownButton
          DropdownButton<GroceryCategory>(
            value: itemCategory, //the choice the dropdown shows as selected.
            isExpanded: true,
            items: [
              for (GroceryCategory category in GroceryCategory.values)
                DropdownMenuItem<GroceryCategory>(
                  value: category,
                  child: Row(
                    children: [
                      Container(width: 15, height: 15, color: category.color),
                      SizedBox(width: 10),
                      Text(category.label),
                    ],
                  ),
                ),
            ],
            onChanged: onCategoryChagne,
          ),
          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton(onPressed: onCancel, child: Text("Cancel")),
              SizedBox(width: 10),
              // TODO Task 2.3 : disable this button when the form is invalid
              ElevatedButton(
                onPressed: isFormValid ? onCreate : null,
                child: Text("Create"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
