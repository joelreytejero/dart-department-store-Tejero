import 'dart:io';

void main() {
  List<Map<String, dynamic>> products = [];
  bool running = true;

  while (running) {
    print("\n==== Product Management System ====");
    print("1. Add Product");
    print("2. Display Products");
    print("3. Sell Product");
    print("4. Exit");
    stdout.write("Choose an option: ");
    String? choice = stdin.readLineSync();

    if (choice == "1") {
    
      stdout.write("Enter product name: ");
      String? name = stdin.readLineSync();

      stdout.write("Enter product price: ");
      double price = double.parse(stdin.readLineSync()!);

      stdout.write("Enter product quantity: ");
      int quantity = int.parse(stdin.readLineSync()!);

      products.add({
        "name": name,
        "price": price,
        "quantity": quantity
      });

      print("Product added successfully!");

    } else if (choice == "2") {
    
      if (products.isEmpty) {
        print("No products available.");
      } else {
        print("\n--- Product List ---");
        for (int i = 0; i < products.length; i++) {
          print(
              "${i + 1}. Name: ${products[i]['name']}, Price: ${products[i]['price']}, Quantity: ${products[i]['quantity']}");
        }
      }

    } else if (choice == "3") {
     
      if (products.isEmpty) {
        print("No products available to sell.");
      } else {
        stdout.write("Enter product name to sell: ");
        String? sellName = stdin.readLineSync();

        bool found = false;

        for (int i = 0; i < products.length; i++) {
          if (products[i]["name"] == sellName) {
            found = true;

            stdout.write("Enter quantity to sell: ");
            int sellQty = int.parse(stdin.readLineSync()!);

            if (sellQty <= products[i]["quantity"]) {
              products[i]["quantity"] -= sellQty;
              print("Product sold successfully!");
            } else {
              print("Insufficient stock!");
            }
          }
        }

        if (!found) {
          print("Product not found!");
        }
      }

    } else if (choice == "4") {
      running = false;
      print("Exiting program. Goodbye!");
    } else {
      print("Invalid option. Please try again.");
    }
  }
}
