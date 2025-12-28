import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/src/animation/animation_controller.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/ticker_provider.dart';
import 'package:kf_drawer/kf_drawer.dart';


class home extends KFDrawerContent{


  @override
  State<home> createState() => _homeState();
}

class _homeState extends State<home>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(),
      appBar: AppBar(
        title: Text("home"),
        centerTitle: true,
        backgroundColor: Color.fromARGB(255, 254, 213, 151),
        
      ),
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage("assets/4.png"),
              fit: BoxFit.cover,
              )
            ),
          ),
          ClipRRect(child: BackdropFilter(filter: ImageFilter.blur(
            sigmaX: 3,
          sigmaY: 3),
          child: Container(
            color:Color.fromARGB(48, 85, 85, 85)

          ),
          ),
          ),
          Padding(padding: const EdgeInsets.only(
          left: 200,
          top: 150),
          child: Container(
            width: 200,
            height: 70,
            decoration: BoxDecoration(
               borderRadius: BorderRadius.only(
                topLeft: Radius.circular(26),
                bottomLeft: Radius.circular(26)
                ),
              color: Color.fromARGB(255, 247, 140, 211),
              ),
          ),),
            Positioned(
              top: 550,
              left: 5,
              child: Container(
                height: 300,
                width: 400,
                decoration:BoxDecoration(
                  image: DecorationImage(
                    image:AssetImage("assets/job2.png"),
                    fit: BoxFit.cover,
                ) ),
            ))
        ],
      ),
    );
  }
}
 