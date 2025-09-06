import 'package:flutter/material.dart';
import 'package:fluuter_plant_shop/widgets/custom_container.dart';
import 'package:fluuter_plant_shop/widgets/custom_text.dart';
import 'package:go_router/go_router.dart';


class UserPage extends StatelessWidget {
  final Map<String, dynamic> user;
  const UserPage({super.key,required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Page'),
      ),
      body: Center(
        child: CustomContainer(
          width: 400,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomText(text:'Name: ${user['name']}',color: Colors.black),
              const SizedBox(height: 10),

              Row(
                children: [
                  const Icon(Icons.email),
                  const SizedBox(width:9),
                  CustomText(text:'Email: ${user['email']}',color:Colors.black ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  const Icon(Icons.phone),
                const SizedBox(width:9),
                  CustomText(text:'Phone: ${user['phone']}', color:Colors.black),
                ],
              ),
              const SizedBox(height:20),
            ElevatedButton.icon
            (onPressed: (){
              context.go('/product');

            }
            , icon: const Icon(Icons.shopping_bag),
            label:const Text('Go to Catalog'),
            ),
            ],
          ),
        ),
      ),
    );
  }
}