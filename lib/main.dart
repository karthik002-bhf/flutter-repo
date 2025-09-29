/*
import 'package:flutter/material.dart' hide Badge;
import 'package:motion_tab_bar/MotionBadgeWidget.dart';
import 'package:motion_tab_bar/MotionTabBar.dart';
import 'package:motion_tab_bar/MotionTabBarController.dart';
import 'package:badges/badges.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Empty Screen Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  int _selectedIndex = 0;
  MotionTabBarController? _motionTabBarController;
  final List<String> _titles = [
    "C-Mart",
    "Design & Build",
    "Services",
    "Enquiry",
  ];
  final List<Map<String, String>> items = const [
    {"title": "Aggregate", "image": "assets/images/aggregate.png"},
    {"title": "Block", "image": "assets/images/aggregate.png"},
    {"title": "Cement", "image": "assets/images/aggregate.png"},
    {"title": "Construction Chemicals", "image": "assets/images/aggregate.png"},
    {"title": "Ready Mix Concrete", "image": "assets/images/aggregate.png"},
    {"title": "Reinforced Steel", "image": "assets/images/aggregate.png"},
  ];

  @override
  void initState() {
    super.initState();

    //// Use normal tab controller
    // _tabController = TabController(
    //   initialIndex: 1,
    //   length: 4,
    //   vsync: this,
    // );

    //// use "MotionTabBarController" to replace with "TabController", if you need to programmatically change the tab
    _motionTabBarController = MotionTabBarController(
      initialIndex: 1,
      length: 4,
      vsync: this,
    );
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        centerTitle: true,
        title: Text(
          _titles[_selectedIndex],
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              // Person icon action
            },
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: Badge(
              badgeContent: Text(
                '10',
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
              position: BadgePosition.topEnd(top: -5, end: -5),
              child: IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {
                  // Cart icon action
                },
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: items.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // 2 items per row
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.9,
          ),
          itemBuilder: (context, index) {
            return Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              elevation: 2,
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  // handle click
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Image.asset(
                          items[index]["image"]!,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      items[index]["title"]!,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: MotionTabBar(
        controller: _motionTabBarController,
        // ADD THIS if you need to change your tab programmatically
        initialSelectedTab: "C-Mart",
        labels: const ["C-Mart", "Design & Build", "Services", "Enquiry"],
        icons: const [
          Icons.home,
          Icons.edit,
          Icons.people_alt,
          Icons.live_help_outlined,
        ],

        // optional badges, length must be same with labels
        */
/*badges: [
          // Default Motion Badge Widget
          const MotionBadgeWidget(
            text: '10+',
            textColor: Colors.white, // optional, default to Colors.white
            color: Colors.red, // optional, default to Colors.red
            size: 18, // optional, default to 18
          ),

          // custom badge Widget
          Container(
            color: Colors.black,
            padding: const EdgeInsets.all(2),
            child: const Text(
              '11',
              style: TextStyle(fontSize: 14, color: Colors.white),
            ),
          ),

          // allow null
          null,

          // Default Motion Badge Widget with indicator only
          const MotionBadgeWidget(
            isIndicator: true,
            color: Colors.blue, // optional, default to Colors.red
            size: 5, // optional, default to 5,
            show: true, // true / false
          ),
        ],*/ /*

        tabSize: 55,
        tabBarHeight: 60,
        textStyle: const TextStyle(
          fontSize: 14,
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
        tabIconColor: Colors.white,
        tabIconSize: 33.0,
        tabIconSelectedSize: 30.0,
        tabSelectedColor: Colors.white,
        tabIconSelectedColor: Colors.orange,
        tabBarColor: Colors.orange,
        onTabItemSelected: (int value) {
          setState(() {
            // _tabController!.index = value;
            _motionTabBarController!.index = value;
          });
        },
      ),
    );
  }
}
*/

import 'dart:math';

import 'package:bhf_customers/presentation/c_mart_screen.dart';
import 'package:bhf_customers/presentation/category_list.dart';
import 'package:bhf_customers/presentation/change_password.dart';
import 'package:bhf_customers/presentation/create_address_screen.dart';
import 'package:bhf_customers/presentation/enquiry_form.dart';
import 'package:bhf_customers/presentation/login_screen.dart';
import 'package:bhf_customers/presentation/services_screen.dart';

import 'package:flutter/material.dart' hide Badge;
import 'package:go_router/go_router.dart';
import 'package:motion_tab_bar/MotionTabBar.dart';
import 'package:motion_tab_bar/MotionTabBarController.dart';

import 'model/category.dart';

void main() {
  runApp(MyApp());
}

final _router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => HomeScreen()),
    GoRoute(
      path: '/category_list',
      builder: (context, state) {
        final item = state.extra as Category;
        return CategoryListScreen(category: item);
      },
    ),
    GoRoute(
      path: '/add_new_address',
      builder: (context, state) {
        return AddAddressScreen();
      },
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) {
        return LoginScreen();
      },
    ),
    GoRoute(
      path: '/change_password',
      builder: (context, state) {
        return ChangePasswordScreen();
      },
    ),

  ],
);

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: _router,
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  int _selectedIndex = 0;
  MotionTabBarController? _motionTabBarController;
  bool isMobileDevice = false;

  final List<String> _titles = [
    "C-Mart",
    "Design & Build",
    "Services",
    "Enquiry",
  ];

  @override
  void initState() {
    super.initState();
    _motionTabBarController = MotionTabBarController(
      initialIndex: 0,
      length: 4,
      vsync: this,
    );
  }

  // Handle menu selection
  void _handleMenuSelection(String value) {
    switch (value) {
      case 'Quote History':
        print('Quote History');
        // Navigate to profile screen
        break;
      case 'Order History':
        print('Order History');
        // Navigate to settings screen
        break;
      case 'Add New Address':
        print('Add New Address');
        context.push('/add_new_address');
        break;
      case 'Saved Address':
        print('Saved Address');
        context.push('/login');
        break;
      case 'Login':
        print('Login');
        context.push('/login');
        break;

      case 'Change Password':
        print('Change Password');
        context.push('/change_password');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    var popupMenuIconSize=30.0;
    var popupMenuTextSize=15.0;
    setState(() {
      isMobileDevice = screenWidth < 600;
      popupMenuIconSize = isMobileDevice?25.0:30.0;
      popupMenuTextSize= isMobileDevice?12.0:15.0;
    });
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70),
        child: Container(
          color: Colors.yellow.shade100, // Match your body background here
          child: ClipRRect(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(30),
              bottomRight: Radius.circular(30),
            ),
            child: AppBar(
              backgroundColor: Colors.orange.shade800,
              centerTitle: true,
              title: Text(
                _titles[_selectedIndex],
                style:  TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: isMobileDevice?18:20,
                  color: Colors.white,
                ),
              ),
              actions: [
                PopupMenuButton<String>(
                  icon: Icon(Icons.person, color: Colors.white, size: isMobileDevice?25:30),
                  onSelected: (value) {
                    _handleMenuSelection(value);
                  },
                  itemBuilder: (BuildContext context) => [
                    PopupMenuItem<String>(
                      value: 'Login',
                      child: Row(
                        children: [
                          Icon(
                            Icons.lock_open,
                            color: Colors.green.shade400,
                            size: popupMenuIconSize,
                          ),
                          SizedBox(width: 10),
                          Text(
                            'Login',
                            style: TextStyle(
                              fontSize: popupMenuTextSize,
                              color: Colors.black,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                    PopupMenuDivider(),
                    PopupMenuItem<String>(
                      value: 'Quote History',
                      child: Row(
                        children: [
                          Icon(
                            Icons.history,
                            color: Colors.orange.shade500,
                            size: popupMenuIconSize,
                          ),
                          SizedBox(width: 10),
                          Text(
                            'Quote History',
                            style: TextStyle(
                              fontSize: popupMenuTextSize,
                              color: Colors.black,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                    PopupMenuDivider(),
                    PopupMenuItem<String>(
                      value: 'Order History',
                      child: Row(
                        children: [
                          Icon(
                            Icons.history,
                            color: Colors.green.shade400,
                            size: popupMenuIconSize,
                          ),
                          SizedBox(width: 10),
                          Text(
                            'Order History',
                            style: TextStyle(
                              fontSize: popupMenuTextSize,
                              color: Colors.black,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                    PopupMenuDivider(),
                    PopupMenuItem<String>(
                      value: 'Add New Address',
                      child: Row(
                        children: [
                          Icon(
                            Icons.location_on,
                            color: Colors.orange.shade500,
                            size: popupMenuIconSize,
                          ),
                          SizedBox(width: 10),
                          Text(
                            'Add New Address',
                            style: TextStyle(
                              fontSize: popupMenuTextSize,
                              color: Colors.black,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                    PopupMenuDivider(),
                    PopupMenuItem<String>(
                      value: 'Saved Address',
                      child: Row(
                        children: [
                          Icon(
                            Icons.location_on,
                            color: Colors.green.shade500,
                            size: popupMenuIconSize,
                          ),
                          SizedBox(width: 10),
                          Text(
                            'Saved Address',
                            style: TextStyle(
                              fontSize: popupMenuTextSize,
                              color: Colors.black,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                    PopupMenuDivider(),
                    PopupMenuItem<String>(
                      value: 'Change Password',
                      child: Row(
                        children: [
                          Icon(
                            Icons.password,
                            color: Colors.orange.shade500,
                            size: popupMenuIconSize,
                          ),
                          SizedBox(width: 10),
                          Text(
                            'Change Password',
                            style: TextStyle(
                              fontSize: popupMenuTextSize,
                              color: Colors.black,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(width:isMobileDevice?5: 20),
                IconButton(
                  icon:  Icon(
                    Icons.logout_outlined,
                    color: Colors.white,
                    size: isMobileDevice?25:30,
                  ),
                  onPressed: () {},
                ),

                SizedBox(width: isMobileDevice?10:20),
              ],
            ),
          ),
        ),
      ),
      body:buildBody(),

      floatingActionButton: Container(
        width: isMobileDevice?55:70,
        height:  isMobileDevice?55:70,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            FloatingActionButton(
              onPressed: () {
                print('Shopping cart pressed');
                context.push('/cart_screen');
              },
              backgroundColor: Colors.orange.shade800,
              child:  Icon(
                Icons.shopping_cart,
                color: Colors.white,
                size:  isMobileDevice?25:35,
              ),
            ),
            Positioned(
              top: -5,
              right: -2,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.green.shade600,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                constraints: const BoxConstraints(minWidth: 20, minHeight: 20),
                child: const Text(
                  '10',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      bottomNavigationBar: Container(
        color: Colors.yellow.shade100,
        // This fills the space behind rounded corners
        child: Container(
          decoration: BoxDecoration(
            color: Colors.orange.shade800,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.5), blurRadius: 8),
            ],
          ),
          child: MotionTabBar(
            controller: _motionTabBarController,
            initialSelectedTab: "C-Mart",
            labels: const ["C-Mart", "Design & Build", "Services", "Enquiry"],
            icons: const [
              Icons.home,
              Icons.edit,
              Icons.people_alt,
              Icons.live_help_outlined,
            ],
            tabSize:  isMobileDevice?50:60,
            tabBarHeight:  isMobileDevice?65:70,
            textStyle:  TextStyle(
              fontSize: isMobileDevice?13:14,
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
            tabIconColor: Colors.white,
            tabIconSize: isMobileDevice?25:35.0,
            tabIconSelectedSize: isMobileDevice?25:35.0,
            tabSelectedColor: Colors.white,
            tabIconSelectedColor: Colors.orange.shade800,
            tabBarColor: Colors.transparent,
            // Keep transparent as you have
            onTabItemSelected: (int value) {
              setState(() {
                _motionTabBarController!.index = value;
                _selectedIndex = value;
              });
            },
          ),
        ),
      ),
    );
  }

  Widget buildBody() {
    return IndexedStack(
      index: _selectedIndex,
      children: [
        CMartScreen(),
        Center(child: Text("Design & Build")),
        ServicesScreen(),
        EnquiryFormScreen(),
      ],
    );
  }

}
