import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      themeMode: ThemeMode.system,

      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: Color(0xff0F766E),
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xff0F766E),
          foregroundColor: Colors.white,
        ),
      ),

      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Color(0xff0F766E),
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xff0F766E),
        ),
      ),

      home: MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {

  int currentIndex = 0;

  List screens = [
    HomeTab(),
    ProfileScreen()
  ];

  @override
  Widget build(BuildContext context) {

    return DefaultTabController(

      length: 2,

      child: Scaffold(

        appBar: AppBar(
          title: Text("Flutter Advanced UI"),

          bottom: TabBar(
            tabs: [
              Tab(text: "Pop-ups"),
              Tab(text: "Info"),
            ],
          ),
        ),

        drawer: Drawer(
          child: Column(
            children: [

              DrawerHeader(
                decoration: BoxDecoration(
                  color: Color(0xff7C3AED),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 25,
                      child: Icon(Icons.person),
                    ),
                    SizedBox(width: 10),
                    Text("Welcome User")
                  ],
                ),
              ),

              ListTile(
                leading: Icon(Icons.home),
                title: Text("Home"),
              )

            ],
          ),
        ),

        body: screens[currentIndex],

        bottomNavigationBar: BottomNavigationBar(

          currentIndex: currentIndex,

          onTap: (index){
            setState(() {
              currentIndex = index;
            });
          },

          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: "Home",
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: "Profile",
            )
          ],
        ),

      ),
    );
  }
}

class HomeTab extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return TabBarView(

      children: [

        Center(

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [

              ElevatedButton(

                onPressed: () {

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("This is a SnackBar"),
                      action: SnackBarAction(
                        label: "UNDO",
                        onPressed: () {},
                      ),
                    ),
                  );

                },

                child: Text("Show SnackBar"),
              ),

              SizedBox(height: 15),

              ElevatedButton(

                onPressed: () {

                  showDialog(
                    context: context,
                    builder: (context) {

                      return AlertDialog(
                        title: Text("Alert Dialog"),
                        content: Text("Are you sure you want to proceed?"),

                        actions: [

                          TextButton(
                            onPressed: (){
                              Navigator.pop(context);
                            },
                            child: Text("Cancel"),
                          ),

                          ElevatedButton(
                            onPressed: (){
                              Navigator.pop(context);
                            },
                            child: Text("Yes"),
                          )

                        ],
                      );

                    },
                  );

                },

                child: Text("Show AlertDialog"),
              ),

              SizedBox(height: 15),

              ElevatedButton(

                onPressed: () {

                  showModalBottomSheet(

                    context: context,

                    builder: (context){

                      return Container(
                        padding: EdgeInsets.all(20),

                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [

                            Text(
                              "Modal BottomSheet",
                              style: TextStyle(fontSize: 18),
                            ),

                            SizedBox(height: 10),

                            Text(
                              "This is a bottom sheet that blocks the rest of the screen until closed.",
                            ),

                            SizedBox(height: 20),

                            ElevatedButton(
                              onPressed: (){
                                Navigator.pop(context);
                              },
                              child: Text("Close"),
                            )

                          ],
                        ),
                      );

                    },
                  );

                },

                child: Text("Show BottomSheet"),
              ),

            ],
          ),

        ),

        Center(
          child: Text("This is the Info Tab"),
        )

      ],

    );
  }
}

class ProfileScreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return Center(
      child: Text(
        "Profile Screen",
        style: TextStyle(fontSize: 20),
      ),
    );
  }
}