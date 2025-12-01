import 'package:flutter/material.dart';
import 'package:owner/ui/constants/app_constants.dart';
import 'package:owner/ui/screens/conversations_screen.dart';
import 'package:owner/ui/screens/feeds.dart';
import 'package:owner/ui/screens/home.dart';
import 'package:owner/ui/screens/my_users_screen.dart';
import 'package:owner/ui/screens/orders_list.dart';

class BottomBarScreen extends StatefulWidget {
  const BottomBarScreen({super.key});

  @override
  State<BottomBarScreen> createState() => _BottomBarScreenState();
}

class _BottomBarScreenState extends State<BottomBarScreen> {
  late List<Map<String, dynamic>> _pages;
  int _selectedIndex = 0;

  void _selectedPages(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  void initState() {
    super.initState();
    _pages = [
      {'page': const HomeScreen(), 'title': 'الرئيسية'},
      {'page': const FeedsScreen(), 'title': 'المنتجات'},
      {
        'page': const ConversationsScreen(      ),
        'title': 'الدردشة'
      },
      {'page': const OrdersList(), 'title': 'الطلبات'},
      {'page': const MyUsersScreen(), 'title': 'المستخدمين'},
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: WillPopScope(
        onWillPop: () async {
          if (_selectedIndex != 0) {
            setState(() => _selectedIndex = 0); // العودة إلى الصفحة الرئيسية
            return false; // منع إغلاق التطبيق
          }
          return true; // السماح بإغلاق التطبيق
        },
        child: Scaffold(
          resizeToAvoidBottomInset: false,
          body: _pages[_selectedIndex]['page'],
          bottomNavigationBar: BottomAppBar(
            elevation: 10,
            notchMargin: 6,
            height: 90,
            clipBehavior: Clip.antiAlias,
            shape: const CircularNotchedRectangle(),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                // Home
                IconButton(
                  icon: const Icon(mHomeIcon),
                  onPressed: () => _selectedPages(0),
                  color: _selectedIndex == 0
                      ? Theme.of(context).primaryColor
                      : Theme.of(context).unselectedWidgetColor,
                ),
                // Products
                IconButton(
                  icon: const Icon(mTrailingIcon),
                  onPressed: () => _selectedPages(1),
                  color: _selectedIndex == 1
                      ? Theme.of(context).primaryColor
                      : Theme.of(context).unselectedWidgetColor,
                ),
                // Spacer for the middle floating button
                const SizedBox(width: 40),
                // Orders
                IconButton(
                  icon: const Icon(Icons.pending_actions),
                  onPressed: () => _selectedPages(2),
                  color: _selectedIndex == 2
                      ? Theme.of(context).primaryColor
                      : Theme.of(context).unselectedWidgetColor,
                ),
                // Users
                IconButton(
                  icon: const Icon(mAboutIcon),
                  onPressed: () => _selectedPages(3),
                  color: _selectedIndex == 3
                      ? Theme.of(context).primaryColor
                      : Theme.of(context).unselectedWidgetColor,
                ),
              ],
            ),
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () => _selectedPages(2),
            backgroundColor: Theme.of(context).primaryColor,
            child: const Icon(Icons.chat, color: Colors.white),
          ),
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerDocked,
        ),
      ),
    );
  }
}
