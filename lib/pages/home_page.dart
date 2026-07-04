import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:uas_ferdi/auth/auth_page.dart';
import 'package:uas_ferdi/produk/list_product.dart';
import 'package:uas_ferdi/pages/map_page.dart';
import 'package:uas_ferdi/pages/profile.dart';
import 'package:uas_ferdi/pertemuan/pertemuan8.dart';
import 'package:uas_ferdi/pertemuan/pertemuan9.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: "Logout",
            onPressed: () async {
              await FirebaseAuth.instance.signOut();

              if (context.mounted) {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const AuthPage()),
                  (route) => false,
                );
              }
            },
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),

            CircleAvatar(
              radius: 55,
              backgroundColor: Colors.blue.shade100,
              child: const Icon(Icons.person, size: 60, color: Colors.blue),
            ),

            const SizedBox(height: 15),

            Text(
              "Welcome, ${user?.displayName ?? user?.email ?? "User"}",
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 5),

            Text(
              user?.email ?? "",
              style: const TextStyle(color: Colors.grey, fontSize: 16),
            ),

            const SizedBox(height: 30),

            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                children: [
                  _menuCard(
                    context,
                    title: "pertemuan 8",
                    icon: Icons.inventory_2,
                    color: Colors.green,
                    page: AutocompletespinPage(),
                  ),

                  _menuCard(
                    context,
                    title: "pertemuan 9",
                    icon: Icons.inventory_2,
                    color: const Color.fromARGB(255, 0, 17, 250),
                    page: Pertemuan9Page(),
                  ),

                  _menuCard(
                    context,
                    title: "Products",
                    icon: Icons.inventory_2,
                    color: Colors.green,
                    page: const ProductListScreen(),
                  ),

                  _menuCard(
                    context,
                    title: "Map",
                    icon: Icons.map,
                    color: Colors.orange,
                    page: const MapDirectionScreen(),
                  ),

                  _menuCard(
                    context,
                    title: "Profile",
                    icon: Icons.person,
                    color: Colors.purple,
                    page: const ProfilePage(),
                  ),

                  Card(
                    elevation: 5,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(15),
                      onTap: () async {
                        await FirebaseAuth.instance.signOut();

                        if (context.mounted) {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(builder: (_) => const AuthPage()),
                            (route) => false,
                          );
                        }
                      },
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: 30,
                            backgroundColor: Color(0xffFFEBEE),
                            child: Icon(
                              Icons.logout,
                              color: Colors.red,
                              size: 30,
                            ),
                          ),
                          SizedBox(height: 12),
                          Text(
                            "Logout",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Color color,
    required Widget page,
  }) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: InkWell(
        borderRadius: BorderRadius.circular(15),
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => page));
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: color.withOpacity(0.15),
              child: Icon(icon, size: 30, color: color),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
