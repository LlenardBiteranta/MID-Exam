import 'package:flutter/material.dart';
import 'package:my_app/Accountancy_page.dart';
import 'package:my_app/Educ_page.dart';
import 'package:my_app/Entrep_page.dart';
import 'package:my_app/css_page.dart';
import 'package:my_app/gallery_page.dart';


class MainNavigationPage extends StatefulWidget{
  @override
  _MainNavigationPagesState createState() => _MainNavigationPagesState();
}

class _MainNavigationPagesState extends State{
  int _selectedIndex = 2;
  PageController _pageController = PageController(initialPage: 2);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        children: [
          COE(),
          ProjectsPage(),
          HomePage(),
          GalleryPage(),
          COA(),
        ],
        onPageChanged: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onTabTapped,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,
        elevation: 8.0,
        backgroundColor: Colors.white,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'COE'),
          BottomNavigationBarItem(icon: Icon(Icons.work), label: 'Project'),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.photo_library), label: 'COA'),
          BottomNavigationBarItem(icon: Icon(Icons.contact_mail), label: 'Contact'),
        ],
      ),
    );
  }

  void _onTabTapped(int index){
    setState(() {
      _selectedIndex = index;
    });
    _pageController.animateToPage (
        index,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut
    );
  }
  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

}