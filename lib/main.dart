import 'package:flutter/material.dart';

void main() => runApp(const CarteDeVisiteApp());

class CarteDeVisiteApp extends StatelessWidget {
  const CarteDeVisiteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Carte de Visite',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const CarteDeVisitePage(),
    );
  }
}

class CarteDeVisitePage extends StatelessWidget {
  const CarteDeVisitePage({super.key});

  static const String nomComplet = 'Ayoub Gaouet';
  static const String email = 'ayoub.gaouet@itbs.tn';
  static const String telephone = '+216 51 479 343';
  static const String formation = 'Étudiant Cycle Ingénieur (2ème année) - ITBS (Alternance)';


  void _showInfoDialog(BuildContext context, String title, String value) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: Text(value, style: const TextStyle(fontSize: 16)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const Color appBarPink = Color(0xFFF6A9C6); // rose pâle
    const Color pageBg = Color(0xFFF8EAF0);

    return Scaffold(
      backgroundColor: pageBg,
      appBar: AppBar(
        backgroundColor: appBarPink,
        centerTitle: true,
        title: const Text(
          'Carte de Visite',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {},
            tooltip: 'Paramètres',
          ),
          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () {},
            tooltip: 'Notifications',
          ),
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
            tooltip: 'Recherche',
          ),
        ],
      ),
      body: Center(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          constraints: const BoxConstraints(maxWidth: 420),
          child: Card(
            elevation: 6,
            shadowColor: Colors.black26,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Avatar circulaire (image locale)
                  const CircleAvatar(
                    radius: 34,
                    backgroundImage: AssetImage('assets/images/profile.png'),
                    backgroundColor: Colors.white,
                  ),
                  const SizedBox(height: 14),

                  // Nom
                  Text(
                    nomComplet,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF2B2B2B),
                    ),
                  ),
                  const SizedBox(height: 6),

                  // Formation / titre
                  Text(
                    formation,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF6B6B6B),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Ligne email (icône interactive)
                  InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: () => _showInfoDialog(context, 'Email', email),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 10,
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.email_outlined,
                              color: Color(0xFF6B6B6B)),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              email,
                              style: const TextStyle(
                                fontSize: 13,
                                color: Color(0xFF6B6B6B),
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const Icon(Icons.chevron_right,
                              color: Color(0xFFB0B0B0)),
                        ],
                      ),
                    ),
                  ),

                  const Divider(height: 1),

                  // Ligne téléphone (icône interactive)
                  InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: () => _showInfoDialog(context, 'Téléphone', telephone),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 10,
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.phone_outlined,
                              color: Color(0xFF6B6B6B)),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              telephone,
                              style: const TextStyle(
                                fontSize: 13,
                                color: Color(0xFF6B6B6B),
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const Icon(Icons.chevron_right,
                              color: Color(0xFFB0B0B0)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
