import 'package:basic_rest_api/produc_list_acreen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CRUDApp extends StatelessWidget {
  const CRUDApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme:ThemeData(
        appBarTheme: AppBarTheme(

          backgroundColor:Colors.blue,
          foregroundColor: Colors.white
        )
      ),
      home: ProductListScreen(),


    );
  }
}
