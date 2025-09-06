import 'package:flutter/material.dart';

class CustomContainer extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color borderColor;
  final double borderRadius; 
  final double width;
  final EdgeInsetsGeometry margin;
  final Color? color;
  

  const CustomContainer({
    super.key,
    required this.child,
    this.margin = const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
    this.padding = const EdgeInsets.all(20),  
    this.borderColor = Colors.lightGreen,
    this.borderRadius = 10.0,
    required this.width,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      padding: padding,
      width:width,
      decoration: BoxDecoration(
        color:color,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: borderColor),
      ),
      child: child,
    );
  }
}
