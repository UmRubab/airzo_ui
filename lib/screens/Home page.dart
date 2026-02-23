import 'package:airzo_ui/screens/productlisting.dart';
import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    body: SafeArea(
    child: Padding(
    padding: const EdgeInsets.all(20),
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [

    /// Search Bar
    Row(
    children: [
    Expanded(
    child: Container(
    padding: const EdgeInsets.symmetric(horizontal: 15),
    height: 45,
    decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(25),
    ),
    child: const Row(
    children: [
    Icon(Icons.search, color: Colors.grey),
    SizedBox(width: 10),
    Text("Search",
    style: TextStyle(color: Colors.grey)),
    ],
    ),
    ),
    ),
    const SizedBox(width: 10),
    const CircleAvatar(
    radius: 20,
    backgroundImage:
    AssetImage("assets/images/headphone.jpeg"), // optional
    )
    ],
    ),

    const SizedBox(height: 25),

    /// Title
    const Text(
    "New arrivals",
    style: TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold),
    ),

    const SizedBox(height: 15),

    /// Categories
    Row(
    children: [
    _categoryButton("All", true),
    _categoryButton("Headphones", false),
    _categoryButton("Speakers", false),
    ],
    ),

    const SizedBox(height: 25),

    /// Grid Products
    Expanded(
    child: GridView.count(
    crossAxisCount: 2,
    crossAxisSpacing: 15,
    mainAxisSpacing: 15,
    children: [
    _productCard("Airpods Pro", "\$499",
    "assets/images/airbuds.jpeg"),
    _productCard("Speaker", "\$350",
    "assets/images/bluetooth.jpeg"),
    _productCard("Headphones", "\$650",
    "assets/images/headphone.jpeg"),
    _productCard("Earphones", "\$60",
    "assets/images/bluetooth.jpeg"),
    ],
    ),
    ),
      ElevatedButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>ThirdUIPage()));
      }, child: Text('Next'))
    ],
    ),
    ),
    ),
    );
    }

    Widget _categoryButton(String text, bool selected) {
    return Padding(
    padding: const EdgeInsets.only(right: 10),
    child: Container(
    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
    decoration: BoxDecoration(
    color: selected ? Colors.black : Colors.white,
    borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
    text,
    style: TextStyle(
    color: selected ? Colors.white : Colors.black,
    ),
    ),
    ),
    );
    }

    Widget _productCard(String title, String price, String image) {
    return Container(
    padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(20),
    ),
    child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
    Expanded(
    child: Image.asset(image),
    ),
    const SizedBox(height: 10),
    Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
    const SizedBox(height: 5),
    Text(price),
    ],
    ),
    );

    }
    }
