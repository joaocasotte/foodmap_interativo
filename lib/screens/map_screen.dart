import 'package:flutter/material.dart';
import '../app_colors.dart';
import '../models/restaurant.dart';
import 'detail_screen.dart';

class _Pin {
  final Restaurant restaurant;
  final double left;
  final double top;
  const _Pin({required this.restaurant, required this.left, required this.top});
}

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final List<String> _filters = const ['Abertos', '⭐ 4+', 'Delivery', 'Até R\$50'];
  int _selectedFilter = 0;
  int _selectedPin = 0;

  late final List<_Pin> _pins = [
    _Pin(restaurant: RestaurantData.all[0], left: 40, top: 90),
    _Pin(restaurant: RestaurantData.all[1], left: 130, top: 55),
    _Pin(restaurant: RestaurantData.all[3], left: 210, top: 100),
    _Pin(restaurant: RestaurantData.all[2], left: 75, top: 175),
    _Pin(restaurant: RestaurantData.all[4], left: 225, top: 180),
  ];

  @override
  Widget build(BuildContext context) {
    final selected = _pins[_selectedPin].restaurant;

    return SafeArea(
      child: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                // "Mapa" simulado com CustomPaint (grid + quarteirões + ruas)
                Positioned.fill(
                  child: CustomPaint(painter: _MapPainter()),
                ),
                // Filtros
                Positioned(
                  top: 10,
                  left: 10,
                  right: 10,
                  child: SizedBox(
                    height: 32,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _filters.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 5),
                      itemBuilder: (context, i) {
                        final active = i == _selectedFilter;
                        return ChoiceChip(
                          label: Text(_filters[i]),
                          selected: active,
                          onSelected: (_) => setState(() => _selectedFilter = i),
                          labelStyle: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            color: active ? Colors.white : AppColors.primaryDark,
                          ),
                          selectedColor: AppColors.primary,
                          backgroundColor: Colors.white.withOpacity(0.95),
                          side: BorderSide(color: active ? AppColors.primary : AppColors.border, width: 1.5),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        );
                      },
                    ),
                  ),
                ),
                // Pins dos restaurantes
                ..._pins.asMap().entries.map((entry) {
                  final i = entry.key;
                  final pin = entry.value;
                  final isSelected = i == _selectedPin;
                  return Positioned(
                    left: pin.left,
                    top: pin.top,
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedPin = i),
                      child: Column(
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 150),
                            width: isSelected ? 44 : 36,
                            height: isSelected ? 44 : 36,
                            decoration: BoxDecoration(
                              color: isSelected ? AppColors.primaryDark : AppColors.primary,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2.5),
                              boxShadow: [
                                BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 2)),
                              ],
                            ),
                            alignment: Alignment.center,
                            child: Text(pin.restaurant.emoji, style: TextStyle(fontSize: isSelected ? 20 : 16)),
                          ),
                          const SizedBox(height: 3),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(4)),
                            child: Text(
                              pin.restaurant.name.split(' ').first,
                              style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w800, color: AppColors.textDark),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
                // Botão flutuante de localização
                Positioned(
                  bottom: 12,
                  right: 12,
                  child: Material(
                    color: AppColors.primary,
                    shape: const CircleBorder(),
                    elevation: 3,
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Centralizado na sua localização!')),
                        );
                      },
                      child: const Padding(
                        padding: EdgeInsets.all(10),
                        child: Text('📍', style: TextStyle(fontSize: 18)),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Preview do restaurante selecionado
          Container(
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: AppColors.border, width: 1.5)),
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(10)),
                  alignment: Alignment.center,
                  child: Text(selected.emoji, style: const TextStyle(fontSize: 20)),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(selected.name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: AppColors.textDark)),
                      const SizedBox(height: 2),
                      Text(
                        '${selected.category} · ⭐ ${selected.rating} · ${selected.distance}',
                        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    elevation: 0,
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => DetailScreen(restaurant: selected)),
                    );
                  },
                  child: const Text('Ver detalhes', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Desenha um "mapa" estilizado simples: grid + quarteirões + ruas.
class _MapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final bg = Paint()..color = const Color(0xFFE8F4F0);
    canvas.drawRect(Offset.zero & size, bg);

    final gridPaint = Paint()
      ..color = const Color(0xFF0F6E56).withOpacity(0.10)
      ..strokeWidth = 0.6;
    for (double x = 0; x < size.width; x += 30) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y < size.height; y += 30) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final blockPaint = Paint()..color = const Color(0xFFD1FAE5);
    final blockBorder = Paint()
      ..color = const Color(0xFF6EE7B7)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    final blocks = [
      const Rect.fromLTWH(40, 80, 60, 40),
      const Rect.fromLTWH(120, 120, 80, 55),
      const Rect.fromLTWH(220, 60, 50, 70),
      const Rect.fromLTWH(30, 170, 70, 45),
      const Rect.fromLTWH(180, 160, 90, 50),
    ];
    for (final b in blocks) {
      final rrect = RRect.fromRectAndRadius(b, const Radius.circular(4));
      canvas.drawRRect(rrect, blockPaint);
      canvas.drawRRect(rrect, blockBorder);
    }

    final roadPaint = Paint()
      ..color = const Color(0xFFA7F3D0).withOpacity(0.6)
      ..strokeWidth = 6;
    canvas.drawLine(Offset(0, size.height * 0.45), Offset(size.width, size.height * 0.45), roadPaint);
    final roadPaint2 = Paint()
      ..color = const Color(0xFFA7F3D0).withOpacity(0.4)
      ..strokeWidth = 4;
    canvas.drawLine(const Offset(110, 0), Offset(110, size.height), roadPaint2);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
