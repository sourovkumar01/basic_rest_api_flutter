import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'add_new_product_screen.dart';

enum PopupMenuType { edit, delete }

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Product List')),
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(
                'https://picsum.photos/250?image=$index',
              ),
            ),
            title: Text('Product Name $index'),
            subtitle: Wrap(
              spacing: 16,
              children: [
                Text('Product code'),
                Text('Product code'),
                Text('Product code'),
                Text('Product code'),
              ],
            ),
            trailing: PopupMenuButton<PopupMenuType>(
              onSelected: (selectedMenu) {
                print(selectedMenu);
              },
              itemBuilder: (context) => [
                PopupMenuItem(
                  child: Row(
                    children: [
                      Icon(Icons.edit),
                      SizedBox(width: 10),
                      Text('edit'),
                    ],
                  ),
                ),

                PopupMenuItem(
                  child: Row(
                    children: [
                      Icon(Icons.delete),
                      SizedBox(width: 10),
                      Text('delete'),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddNewProduct()),
          );
        },
        backgroundColor: Colors.green,
        child: Icon(Icons.add),
      ),
    );
  }
}
