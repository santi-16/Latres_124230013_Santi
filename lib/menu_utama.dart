import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_page.dart';  
import 'article_page.dart';
import 'blog_page.dart';
import 'report_page.dart';

class MenuUtama extends StatefulWidget {
  @override
  _MenuUtamaState createState() => _MenuUtamaState();
}

class _MenuUtamaState extends State<MenuUtama> {
  String username = "";

  @override
  void initState() {
    super.initState();
    _loadLoggedUser();
  }

  // AMBIL USERNAME YANG LOGIN
  Future<void> _loadLoggedUser() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      username = prefs.getString("loggedUser") ?? "";
    });
  }

  // LOGOUT FUNCTION
  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("loggedUser");

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Welcome, $username"),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: _logout,
          )
        ],
      ),

      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          // === CARD NEWS ===
          _menuCard(
            title: "News",
            desc: "Get an overview of the latest Spaceflight news!",
            img: "assets/news.png",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ArticlePage()),
              );
            },
          ),

          // === CARD BLOG ===
          _menuCard(
            title: "Blog",
            desc: "Blogs often give detailed mission updates.",
            img: "assets/blog.png",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => BlogPage()),
              );
            },
          ),

          // === CARD REPORT ===
          _menuCard(
            title: "Report",
            desc: "See official spaceflight reports.",
            img: "assets/report.png",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ReportPage()),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _menuCard({
    required String title,
    required String desc,
    required String img,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 20),
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            Image.asset(img, height: 120),
            SizedBox(height: 15),
            Text(title,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                )),
            SizedBox(height: 5),
            Text(
              desc,
              textAlign: TextAlign.center,
            )
          ],
        ),
      ),
    );
  }
}
