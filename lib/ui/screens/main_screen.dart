import 'package:flutter/material.dart';
import 'package:owner/ui/screens/bottom_bar.dart';
import 'package:owner/ui/screens/contactphon.dart';
import 'package:owner/ui/screens/log_in.dart';
import 'package:provider/provider.dart';

import '../../core/repositories/wholesaler_repository.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isLoggedIn = Provider.of<WholesalerProvider>(context).isLoggedIn;
    if (isLoggedIn) return const BottomBarScreen();
    return LogInScreen();
    //ContactListScreen();
    // ContactListScreen();
    // LogInScreen();
  }
}
