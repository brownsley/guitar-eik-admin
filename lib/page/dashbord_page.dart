import 'package:flutter/material.dart';
import 'package:guitar_eik_admin/ui/action_grid.dart';

class DashbordPage extends StatelessWidget {
  const DashbordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Admin Dashboard")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              children: [
                DashboardButton(
                  icon: Icons.music_note,
                  label: "Song",
                  onTap: () {
                    Navigator.pushNamed(context, '/create-song');
                  },
                ),
                DashboardButton(
                  icon: Icons.person,
                  label: "Artist",
                  onTap: () {
                    Navigator.pushNamed(context, '/create-artist');
                  },
                ),
                DashboardButton(
                  icon: Icons.album,
                  label: "Album",
                  onTap: () {},
                ),
                // if (1 == 1)
                //   DashboardButton(
                //     icon: Icons.album,
                //     label: "Album",
                //     onTap: () {},
                //   ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
