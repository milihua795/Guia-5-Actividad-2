import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const String appTitle = 'Lugares turísticos';
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: appTitle,
      home: Scaffold(
        appBar: AppBar(
          title: const Text(appTitle),
          backgroundColor: Colors.blueAccent,
        ),
        body: Container(
          // 👇 Fondo con gradiente suave
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFa7d8f0), Color(0xFFf8c8dc)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: const SingleChildScrollView(
            child: Column(
              children: [
                ImageSection(
                  image: 'images/mapi.jpg',
                ),
                TitleSection(
                  name: 'Machupicchu',
                  location: 'Cusco, Perú',
                ),
                ButtonSection(),
                TextSection(
                  description:
                      'Machu Picchu es considerada, al mismo tiempo, obra maestra de la arquitectura y la ingeniería. '
                      'Sus peculiares características arquitectónicas y paisajísticas, y el velo de misterio que ha '
                      'tejido a su alrededor buena parte de la literatura publicada sobre el sitio, lo han convertido '
                      'en uno de los destinos turísticos más famosos del planeta, así como una de las siete maravillas '
                      'del mundo moderno.',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// 🔹 Título con ubicación y widget de favoritos
class TitleSection extends StatelessWidget {
  const TitleSection({
    super.key,
    required this.name,
    required this.location,
  });

  final String name;
  final String location;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                ),
                Text(
                  location,
                  style: TextStyle(
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          // 👇 Aquí usamos el widget con interacción
          const FavoriteWidget(),
        ],
      ),
    );
  }
}

// 🔹 Sección de botones
class ButtonSection extends StatelessWidget {
  const ButtonSection({super.key});

  @override
  Widget build(BuildContext context) {
    final Color color = Colors.blueAccent;

    return SizedBox(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ButtonWithText(
            color: color,
            icon: Icons.call,
            label: 'CALL',
          ),
          ButtonWithText(
            color: color,
            icon: Icons.near_me,
            label: 'ROUTE',
          ),
          ButtonWithText(
            color: color,
            icon: Icons.share,
            label: 'SHARE',
          ),
        ],
      ),
    );
  }
}

class ButtonWithText extends StatelessWidget {
  const ButtonWithText({
    super.key,
    required this.color,
    required this.icon,
    required this.label,
  });

  final Color color;
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: color, size: 28),
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}

// 🔹 Texto descriptivo
class TextSection extends StatelessWidget {
  const TextSection({
    super.key,
    required this.description,
  });

  final String description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Text(
        description,
        style: const TextStyle(fontSize: 16, height: 1.4),
        softWrap: true,
        textAlign: TextAlign.justify,
      ),
    );
  }
}

// 🔹 Imagen principal
class ImageSection extends StatelessWidget {
  const ImageSection({super.key, required this.image});

  final String image;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      image,
      width: double.infinity,
      height: 240,
      fit: BoxFit.cover,
    );
  }
}

// 🔹 Widget con interacción (estrella + contador)
class FavoriteWidget extends StatefulWidget {
  const FavoriteWidget({super.key});

  @override
  State<FavoriteWidget> createState() => _FavoriteWidgetState();
}

class _FavoriteWidgetState extends State<FavoriteWidget> {
  bool _isFavorited = true; // empieza como favorito
  int _favoriteCount = 41;

  void _toggleFavorite() {
    setState(() {
      if (_isFavorited) {
        _favoriteCount -= 1;
        _isFavorited = false;
      } else {
        _favoriteCount += 1;
        _isFavorited = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: (_isFavorited
              ? const Icon(Icons.star)
              : const Icon(Icons.star_border)),
          color: Colors.red,
          iconSize: 28,
          onPressed: _toggleFavorite,
        ),
        Text(
          '$_favoriteCount',
          style: const TextStyle(fontSize: 16),
        ),
      ],
    );
  }
}
