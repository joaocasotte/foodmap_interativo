import 'package:flutter/material.dart';
import '../app_colors.dart';
import 'home_screen.dart';
import 'map_screen.dart';
import 'placeholder_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  Widget get currentScreen {
    switch (_index) {
      case 0:
        return HomeScreen(onGoToMap: () {
          setState(() {
            _index = 1;
          });
        });

      case 1:
        return const MapScreen();

      case 2:
        return const PlaceholderScreen(
          icon: '📦',
          title: 'Pedidos',
        );

      case 3:
        return const PlaceholderScreen(
          icon: '❤️',
          title: 'Favoritos',
        );

      case 4:
        return const PlaceholderScreen(
          icon: '👤',
          title: 'Perfil',
        );

      default:
        return const SizedBox();
    }
  }


  final items = const [
    ('🏠', 'Home'),
    ('🗺️', 'Explorar'),
    ('📦', 'Pedidos'),
    ('❤️', 'Favoritos'),
    ('👤', 'Perfil'),
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: currentScreen,

      bottomNavigationBar: Container(
        padding: const EdgeInsets.only(top: 8, bottom: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(
            top: BorderSide(
              color: AppColors.border,
              width: 1.5,
            ),
          ),
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,

          children: List.generate(items.length, (i) {

            final selected = i == _index;

            return InkWell(
              onTap: () {
                setState(() {
                  _index = i;
                });
              },

              child: Column(
                mainAxisSize: MainAxisSize.min,

                children: [

                  Text(
                    items[i].$1,
                    style: const TextStyle(
                      fontSize: 20,
                    ),
                  ),

                  Text(
                    items[i].$2,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: selected
                          ? AppColors.primary
                          : AppColors.accent,
                    ),
                  ),

                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}