import 'package:flutter/material.dart';

void main() => runApp(const AppNetflixAlexys());

class AppNetflixAlexys extends StatelessWidget {
  const AppNetflixAlexys({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Netflix Alexys Leal',
      // Configuración de tema oscuro con acento rojo Netflix
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE50914),
          brightness: Brightness.dark,
          primary: const Color(0xFFE50914),
        ),
        scaffoldBackgroundColor: Colors.black,
      ),
      home: const DashboardNetflix(),
    );
  }
}

class DashboardNetflix extends StatelessWidget {
  const DashboardNetflix({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "ALEXYS LEAL",
          style: TextStyle(
            color: Color(0xFFE50914),
            fontWeight: FontWeight.bold,
            letterSpacing: 2.0,
          ),
        ),
        backgroundColor: Colors.black,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.account_box),
            onPressed: () {},
          ),
        ],
      ),
      drawer: const Drawer(),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            // Fila 1: Películas y Series
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: NetflixCategoryCard(
                      icon: Icons.movie_creation_outlined,
                      label: "Películas",
                      backgroundColor: Colors.grey[900]!,
                    ),
                  ),
                  Expanded(
                    child: NetflixCategoryCard(
                      icon: Icons.tv_outlined,
                      label: "Series",
                      backgroundColor: Colors.grey[900]!,
                    ),
                  ),
                ],
              ),
            ),
            // Fila 2: Documentales y Favoritos
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: NetflixCategoryCard(
                      icon: Icons.history_edu,
                      label: "Documentos",
                      backgroundColor: Colors.grey[900]!,
                    ),
                  ),
                  Expanded(
                    child: NetflixCategoryCard(
                      icon: Icons.add_circle_outline,
                      label: "Mi Lista",
                      backgroundColor: Colors.grey[900]!,
                    ),
                  ),
                ],
              ),
            ),
            // Fila 3: Descargas y Configuración
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: NetflixCategoryCard(
                      icon: Icons.download_for_offline_outlined,
                      label: "Descargas",
                      backgroundColor: colorScheme.primary.withOpacity(0.7),
                    ),
                  ),
                  Expanded(
                    child: NetflixCategoryCard(
                      icon: Icons.settings_outlined,
                      label: "Ajustes",
                      backgroundColor: Colors.grey[900]!,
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
}

class NetflixCategoryCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color backgroundColor;

  const NetflixCategoryCard({
    super.key,
    required this.icon,
    required this.label,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: backgroundColor,
      margin: const EdgeInsets.all(8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: InkWell(
        onTap: () {}, // Acción al presionar
        borderRadius: BorderRadius.circular(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.white),
            const SizedBox(height: 10),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}