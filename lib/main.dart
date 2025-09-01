import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter App',
      theme: ThemeData(
        primarySwatch: Colors.amber,
      ),
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}



class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(' Flutter App Activity'),
        backgroundColor: Colors.amber,
        actions: [
          Tooltip(
            message: 'Search',
            child: IconButton(
              icon: Icon(Icons.search),
              onPressed: () {},
            ),
          ),
          Tooltip(
            message: 'Notifications',
            child: IconButton(
              icon: Icon(Icons.notifications),
              onPressed: () {},
            ),
          ),
        ],
      ),

      body: Column(
        children: [
          SizedBox(height: 20),
          Text(
            'Kunichiwa!',
            style: TextStyle(
              fontSize: 20,
              color: Colors.blue,
            ),
          ),

          SizedBox(height: 30),
          Image.network(
            'https://dynamic-media-cdn.tripadvisor.com/media/photo-o/28/74/52/c2/caption.jpg?w=800&h=-1&s=1',
            
            height: 200,
            width: 300,
            fit: BoxFit.cover,
          ),

          SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Tooltip(
                message: 'Edit',
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.edit),
                  label: Text('Edit'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                ),
              ),

              SizedBox(width: 10),
              Tooltip(
                message: 'Delete',
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.delete),
                  label: Text('Delete'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),

      bottomNavigationBar: BottomAppBar(
        color: Colors.amber,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Tooltip(
                message: 'Profile',
                child: IconButton(
                  icon: Icon(Icons.person),
                  onPressed: () {},
                ),
              ),
              Tooltip(
                message: 'Home',
                child: IconButton(
                  icon: Icon(Icons.home),
                  onPressed: () {},
                ),
              ),
              Tooltip(
                message: 'Settings',
                child: IconButton(
                  icon: Icon(Icons.settings),
                  onPressed: () {},
                ),
              ),
              Spacer(),
              Image.asset(
                'assets/kuromi.jpg',
                height: 60,
                width: 60,
              ),
            ],
          ),
        ),
      ),
    );
  }
}