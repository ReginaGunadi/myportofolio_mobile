import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/screens/award_form.dart';
import 'package:myportofolio_mobile/screens/experience_form.dart';
import 'package:myportofolio_mobile/screens/award_list_screen.dart';
import 'package:myportofolio_mobile/screens/experience_list_screen.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:provider/provider.dart';

final List<ItemHomepage> items = [
  ItemHomepage("See Achievements", Icons.folder, Colors.indigo),
  ItemHomepage("Add Achievements", Icons.add_circle, Colors.indigoAccent),
  ItemHomepage("See Experiences", Icons.folder, Colors.lightBlue),
  ItemHomepage("Add Experiences", Icons.add_circle, Colors.lightBlueAccent),
  ItemHomepage("Logout", Icons.logout, Colors.cyanAccent),
];

class ItemHomepage {
  final String name;
  final IconData icon;
  final Color color;

  ItemHomepage(this.name, this.icon, this.color);
}

class ItemCard extends StatelessWidget {
  final ItemHomepage item;

  const ItemCard(this.item, {super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      // Menggunakan warna sekunder dari skema tema aplikasi.
      color: item.color,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        // Aksi ketika kartu ditekan oleh pengguna.
        onTap: () async {
          final messenger = ScaffoldMessenger.of(context);

          // Menampilkan SnackBar dengan pesan interaktif.
          messenger
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text("You've pressed the ${item.name} button!"),
              ),
            );

          if (item.name == "See Achievements") {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const AwardListScreen()),
            );
          } else if (item.name == "Add Achievements") {
            final ok = await ensureLoggedIn(context);
            if (!context.mounted) return;
            if (ok) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AwardFormPage()),
              );
            }
          } else if (item.name == "See Experiences") {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const ExperienceListScreen(),
              ),
            );
          } else if (item.name == "Add Experiences") {
            final ok = await ensureLoggedIn(context);
            if (!context.mounted) return;
            if (ok) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ExperienceFormPage(),
                ),
              );
            }
          } else if (item.name == "Logout") {
            final auth = context.read<AuthState>();
            final wasLoggedIn = auth.isLoggedIn;

            if (wasLoggedIn) {
              await auth.logout();
            }

            messenger
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: Text(
                    wasLoggedIn ? "Logout successful." : "You need to login.",
                  ),
                ),
              );
          }
        },
        child: Container(
          padding: const EdgeInsets.all(8),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(item.icon, color: Colors.white, size: 30.0),
                const Padding(padding: EdgeInsets.all(3)),
                Text(
                  item.name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
