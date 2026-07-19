import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:xanzu/presentation/menu/view/menu_screen.dart';
import 'package:xanzu/presentation/my_wallet/view/my_wallet_screen.dart';
import 'package:xanzu/presentation/virtual_card/view/virtual_card_screen.dart';

import '../../custom_bottom_navbar/controller/bottom_navbar_controller.dart';
import '../../custom_bottom_navbar/view/custom_bottom_navbar.dart';
import '../../home/view/home_screen.dart';

class DashboardScreen extends GetView<BottomNavController> {
  DashboardScreen({super.key});

  final pages = [
    HomeScreen(),
    MyWalletScreen(),
    VirtualCardScreen(),
    MenuScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        extendBody: true,
        backgroundColor: Colors.transparent,
        body: pages[controller.currentIndex.value],
        bottomNavigationBar: CustomBottomNav(),
      );
    });
  }
}
