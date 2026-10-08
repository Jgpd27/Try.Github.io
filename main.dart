// CIVJ - Prototipo visual en Flutter (Dart)
// Un solo archivo, sin paquetes externos.
// Pantallas: 01 Catálogo · 02 Comparación · 03 Historial (alertas)

import 'dart:math' as math;
import 'package:flutter/material.dart';

void main() => runApp(const CivjApp());

// ───────────────────────── Estilos y datos ─────────────────────────

class C {
  static const bg = Color(0xFF0D1117);
  static const card = Color(0xFF161B26);
  static const border = Color(0xFF263042);
  static const accent = Color(0xFF7C5CFF);
  static const good = Color(0xFF2ECC71);
  static const muted = Color(0xFF8A94A6);
}

String cop(int v) {
  final s = v.toString();
  final b = StringBuffer();
  for (int i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) b.write('.');
    b.write(s[i]);
  }
  return '\$${b.toString()} COP';
}

class Store {
  final String name;
  final int price;
  final bool best;
  const Store(this.name, this.price, {this.best = false});
}

const stores = [
  Store('Eneba', 89900, best: true),
  Store('Steam', 129900),
  Store('Epic Games Store', 139900),
];

const months = ['Jan', 'Feb', 'Mar', 'Abr', 'May', 'Jun'];
const history = [189900, 169900, 139900, 149900, 129900, 129900];

const events = [
  ['Summer Steam Sale', '27 jun · 2026'],
  ['Epic Games Store Sale', '28 jun · 2026'],
];

// Alertas creadas por el usuario (se muestran en la pestaña Alertas)
final ValueNotifier<List<String>> alerts = ValueNotifier<List<String>>([]);

// ───────────────────────── App y navegación ─────────────────────────

class CivjApp extends StatelessWidget {
  const CivjApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CIVJ',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: C.bg,
        colorScheme: const ColorScheme.dark(primary: C.accent),
      ),
      home: const Shell(),
    );
  }
}

class Shell extends StatefulWidget {
  const Shell({super.key});

  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      CatalogPage(onOpen: () => setState(() => index = 1)),
      ComparisonPage(onBack: () => setState(() => index = 0)),
      const HistoryPage(),
      const ProfilePage(),
    ];

    return Scaffold(
      body: SafeArea(child: IndexedStack(index: index, children: pages)),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (v) => setState(() => index = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Inicio'),
          NavigationDestination(icon: Icon(Icons.calendar_month_outlined), label: 'Eventos'),
          NavigationDestination(icon: Icon(Icons.notifications_outlined), label: 'Alertas'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Perfil'),
        ],
      ),
    );
  }
}

// ───────────────────────── Widgets reutilizables ─────────────────────────

class Box extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  const Box({super.key, required this.child, this.padding = const EdgeInsets.all(16)});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: C.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: C.border),
      ),
      child: child,
    );
  }
}

class SectionLabel extends StatelessWidget {
  final String text;
  const SectionLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 22, bottom: 10),
      child: Text(
        text.toUpperCase(),
        style: const TextStyle(color: C.muted, fontSize: 12, letterSpacing: 1.4, fontWeight: FontWeight.w600),
      ),
    );
  }
}

// ───────────────────────── 01 · Catálogo ─────────────────────────

class CatalogPage extends StatefulWidget {
  final VoidCallback onOpen;
  const CatalogPage({super.key, required this.onOpen});

  @override
  State<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {
  int selected = 0;
  static const labels = ['PC', 'Consolas', 'Tiendas', 'Género'];
  static const icons = [Icons.computer, Icons.sports_esports, Icons.storefront, Icons.sell_outlined];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Row(
          children: const [
            Text('CIVJ', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, letterSpacing: 1)),
            Spacer(),
            Icon(Icons.location_on_outlined, size: 16, color: C.muted),
            SizedBox(width: 4),
            Text('Colombia', style: TextStyle(color: C.muted)),
          ],
        ),
        const SizedBox(height: 16),
        TextField(
          decoration: InputDecoration(
            hintText: 'Buscar...',
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: C.card,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
          ),
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 42,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: labels.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (_, k) => ChoiceChip(
              avatar: Icon(icons[k], size: 18),
              label: Text(labels[k]),
              selected: selected == k,
              onSelected: (_) => setState(() => selected = k),
            ),
          ),
        ),
        const SectionLabel('01 · Catálogo'),
        Box(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InkWell(
                onTap: widget.onOpen,
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('Elden Ring', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
                          SizedBox(height: 2),
                          Text('PC · Todas las tiendas', style: TextStyle(color: C.muted)),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right, color: C.muted),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: C.accent.withAlpha(40),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text('68% de probabilidad de oferta en 30 días', style: TextStyle(fontSize: 12.5)),
              ),
              const SectionLabel('Precios por tienda'),
              ...stores.map(_storeRow),
              const SizedBox(height: 8),
              const Text(
                'Precio ajustado según poder adquisitivo en Colombia. '
                'El nominal más bajo puede no ser el más conveniente.',
                style: TextStyle(color: C.muted, fontSize: 12.5, height: 1.4),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () => createAlert(context),
                  icon: const Icon(Icons.notifications_active_outlined),
                  label: const Text('Crear alerta de precio'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _storeRow(Store s) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: s.best ? C.good : C.border),
        color: s.best ? C.good.withAlpha(22) : Colors.transparent,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(s.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                if (s.best)
                  const Text('Mejor precio ajustado', style: TextStyle(color: C.good, fontSize: 12)),
              ],
            ),
          ),
          Text(cop(s.price), style: const TextStyle(fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

Future<void> createAlert(BuildContext context) async {
  final ctl = TextEditingController(text: '80000');
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Crear alerta de precio'),
      content: TextField(
        controller: ctl,
        keyboardType: TextInputType.number,
        decoration: const InputDecoration(labelText: 'Precio objetivo (COP)'),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancelar')),
        FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Crear')),
      ],
    ),
  );
  if (ok != true || !context.mounted) return;
  final v = int.tryParse(ctl.text.replaceAll(RegExp(r'[^0-9]'), ''));
  if (v == null) return;
  alerts.value = [...alerts.value, 'Elden Ring · avisar bajo ${cop(v)}'];
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text('Alerta creada')),
  );
}

// ───────────────────────── 02 · Comparación ─────────────────────────

class ComparisonPage extends StatelessWidget {
  final VoidCallback onBack;
  const ComparisonPage({super.key, required this.onBack});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Row(
          children: [
            TextButton.icon(
              onPressed: onBack,
              icon: const Icon(Icons.arrow_back, size: 18),
              label: const Text('Colombia'),
            ),
            const Spacer(),
            const Text('ELDEN RING', style: TextStyle(color: C.muted, letterSpacing: 1.4, fontSize: 12)),
          ],
        ),
        const SizedBox(height: 8),
        const Text('Elden Ring', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
        const Text('PC · Todas las tiendas', style: TextStyle(color: C.muted)),
        const SectionLabel('Price History'),
        Box(
          child: Column(
            children: [
              SizedBox(
                height: 170,
                width: double.infinity,
                child: CustomPaint(painter: PriceChart(history)),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: months
                    .map((m) => Text(m, style: const TextStyle(color: C.muted, fontSize: 12)))
                    .toList(),
              ),
            ],
          ),
        ),
        const SectionLabel('Market Prediction'),
        Box(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: const [
                  Text('90%', style: TextStyle(fontSize: 34, fontWeight: FontWeight.w800, color: C.good)),
                  SizedBox(width: 10),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(bottom: 6),
                      child: Text('de probabilidad de oferta en 15 días'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: const LinearProgressIndicator(
                  value: 0.9,
                  minHeight: 8,
                  color: C.good,
                  backgroundColor: C.border,
                ),
              ),
            ],
          ),
        ),
        const SectionLabel('Eventos'),
        ...events.map(
          (e) => Container(
            margin: const EdgeInsets.only(bottom: 8),
            child: Box(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  const Icon(Icons.local_offer_outlined, color: C.accent),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(e[0], style: const TextStyle(fontWeight: FontWeight.w600)),
                        Text(e[1], style: const TextStyle(color: C.muted, fontSize: 12.5)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Gráfica de línea dibujada a mano (sin paquetes externos).
class PriceChart extends CustomPainter {
  final List<int> data;
  PriceChart(this.data);

  @override
  void paint(Canvas canvas, Size size) {
    final minV = data.reduce(math.min).toDouble();
    final maxV = data.reduce(math.max).toDouble();
    final range = (maxV - minV) == 0 ? 1 : (maxV - minV);

    final grid = Paint()
      ..color = C.border
      ..strokeWidth = 1;
    for (int i = 0; i < 4; i++) {
      final y = size.height * i / 3;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }

    final pts = <Offset>[];
    for (int i = 0; i < data.length; i++) {
      final x = size.width * i / (data.length - 1);
      final y = size.height - ((data[i] - minV) / range) * size.height * 0.8 - size.height * 0.1;
      pts.add(Offset(x, y));
    }

    final line = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (final p in pts.skip(1)) {
      line.lineTo(p.dx, p.dy);
    }

    final fill = Path.from(line)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(
      fill,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [C.accent.withAlpha(90), C.accent.withAlpha(0)],
        ).createShader(Offset.zero & size),
    );

    canvas.drawPath(
      line,
      Paint()
        ..color = C.accent
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeJoin = StrokeJoin.round,
    );

    for (final p in pts) {
      canvas.drawCircle(p, 4.5, Paint()..color = C.bg);
      canvas.drawCircle(
        p,
        4.5,
        Paint()
          ..color = C.accent
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
    }
  }

  @override
  bool shouldRepaint(covariant PriceChart old) => old.data != data;
}

// ───────────────────────── 03 · Historial / Alertas ─────────────────────────

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('Historial', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
        const SectionLabel('03 · Mis alertas'),
        ValueListenableBuilder<List<String>>(
          valueListenable: alerts,
          builder: (_, list, __) {
            if (list.isEmpty) {
              return const Box(
                child: Text(
                  'Aún no tienes alertas. Crea una desde el catálogo.',
                  style: TextStyle(color: C.muted),
                ),
              );
            }
            return Column(
              children: list
                  .map(
                    (a) => Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: Box(
                        child: Row(
                          children: [
                            const Icon(Icons.notifications_active_outlined, color: C.accent),
                            const SizedBox(width: 12),
                            Expanded(child: Text(a)),
                          ],
                        ),
                      ),
                    ),
                  )
                  .toList(),
            );
          },
        ),
        const SectionLabel('Precio de Elden Ring por mes'),
        Box(
          child: Column(
            children: [
              for (int i = 0; i < months.length; i++)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(months[i], style: const TextStyle(color: C.muted)),
                      Text(cop(history[i]), style: const TextStyle(fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

// ───────────────────────── Perfil ─────────────────────────

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(radius: 36, backgroundColor: C.card, child: Icon(Icons.person, size: 36)),
          SizedBox(height: 12),
          Text('Perfil', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
          Text('Colombia · COP', style: TextStyle(color: C.muted)),
        ],
      ),
    );
  }
}
