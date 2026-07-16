import 'package:flutter/material.dart';
import '../models/pokemon.dart';

class PokemonDetailPage extends StatelessWidget {
  const PokemonDetailPage({super.key, required this.pokemon});

  final Pokemon pokemon;

  Color _getPokemonTypeColor(String type) {
    final normalizedType = type.toLowerCase();

    if (normalizedType.contains('grass')) {
      return Colors.green;
    }

    if (normalizedType.contains('fire')) {
      return Colors.deepOrange;
    }

    if (normalizedType.contains('water')) {
      return Colors.blue;
    }

    if (normalizedType.contains('electric')) {
      return Colors.amber;
    }

    if (normalizedType.contains('psychic')) {
      return Colors.purple;
    }

    if (normalizedType.contains('fairy')) {
      return Colors.pinkAccent;
    }

    if (normalizedType.contains('normal')) {
      return Colors.brown;
    }

    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    final typeColor = _getPokemonTypeColor(pokemon.type);

    return Scaffold(
      appBar: AppBar(
        title: Text(pokemon.name),
        backgroundColor: typeColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.14),
                blurRadius: 16,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            children: [
              _PokemonHeader(pokemon: pokemon, typeColor: typeColor),
              _PokemonMainInfo(pokemon: pokemon, typeColor: typeColor),
              const Divider(height: 1),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    _InfoGrid(pokemon: pokemon),
                    const SizedBox(height: 24),
                    _BottomInfo(pokemon: pokemon, typeColor: typeColor),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PokemonHeader extends StatelessWidget {
  const _PokemonHeader({required this.pokemon, required this.typeColor});

  final Pokemon pokemon;
  final Color typeColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 290,
      width: double.infinity,
      decoration: BoxDecoration(
        color: typeColor.withValues(alpha: 0.24),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(28),
          topRight: Radius.circular(28),
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: _LightningPainter(
                color: Colors.white.withValues(alpha: 0.85),
              ),
            ),
          ),
          Image.network(pokemon.imageUrl, height: 250, fit: BoxFit.contain),
        ],
      ),
    );
  }
}

class _PokemonMainInfo extends StatelessWidget {
  const _PokemonMainInfo({required this.pokemon, required this.typeColor});

  final Pokemon pokemon;
  final Color typeColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: typeColor.withValues(alpha: 0.10),
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            '#${pokemon.number}',
            style: TextStyle(
              fontSize: 44,
              height: 1,
              fontWeight: FontWeight.w900,
              color: typeColor,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _InfoBlock(
              title: 'EVOLUCIONES',
              child: Row(
                children: [
                  Expanded(
                    child: _EvolutionDot(label: 'Base', color: Colors.black87),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4),
                    child: Icon(Icons.arrow_forward_ios, size: 14),
                  ),
                  Expanded(
                    child: _EvolutionDot(label: pokemon.name, color: typeColor),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TypeBadge extends StatelessWidget {
  const _TypeBadge({required this.type, required this.color});

  final String type;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Text(
        type.toUpperCase(),
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _InfoGrid extends StatelessWidget {
  const _InfoGrid({required this.pokemon});

  final Pokemon pokemon;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: _InfoBlock(
            title: 'DESCRIPCIÓN',
            child: Text(
              pokemon.description,
              style: const TextStyle(
                fontSize: 14,
                height: 1.25,
                color: Colors.black87,
              ),
            ),
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: _InfoBlock(
            title: 'DATOS',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _DataLine(label: 'Categoría:', value: pokemon.category),
                _DataLine(label: 'Habilidad:', value: pokemon.ability),
                _DataLine(label: 'Altura:', value: pokemon.height),
                _DataLine(label: 'Peso:', value: pokemon.weight),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _InfoBlock extends StatelessWidget {
  const _InfoBlock({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            title,
            maxLines: 1,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w900,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 8),
        child,
      ],
    );
  }
}

class _DataLine extends StatelessWidget {
  const _DataLine({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(
            fontSize: 14,
            height: 1.25,
            color: Colors.black87,
          ),
          children: [
            TextSpan(
              text: '$label ',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            TextSpan(text: value),
          ],
        ),
      ),
    );
  }
}

class _BottomInfo extends StatelessWidget {
  const _BottomInfo({required this.pokemon, required this.typeColor});

  final Pokemon pokemon;
  final Color typeColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: _InfoBlock(
            title: 'HABITAD',
            child: Row(
              children: [
                Expanded(
                  child: _EvolutionDot(label: 'Base', color: Colors.black87),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4),
                  child: Icon(Icons.arrow_forward_ios, size: 14),
                ),
                Expanded(
                  child: _EvolutionDot(label: pokemon.name, color: typeColor),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 19),
        Expanded(
          child: _InfoBlock(
            title: 'EVOLUCIONES',
            child: Row(
              children: [
                Expanded(
                  child: _EvolutionDot(label: 'Base', color: Colors.black87),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4),
                  child: Icon(Icons.arrow_forward_ios, size: 14),
                ),
                Expanded(
                  child: _EvolutionDot(label: pokemon.name, color: typeColor),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _EvolutionDot extends StatelessWidget {
  const _EvolutionDot({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 16,
          backgroundColor: color.withValues(alpha: 0.20),
          child: Icon(Icons.catching_pokemon, size: 16, color: color),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 11),
        ),
      ],
    );
  }
}

class _LightningPainter extends CustomPainter {
  const _LightningPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;

    final path1 = Path()
      ..moveTo(size.width * 0.15, size.height * 0.10)
      ..lineTo(size.width * 0.42, size.height * 0.10)
      ..lineTo(size.width * 0.28, size.height * 0.45)
      ..lineTo(size.width * 0.55, size.height * 0.45)
      ..lineTo(size.width * 0.24, size.height * 0.90);

    final path2 = Path()
      ..moveTo(size.width * 0.62, size.height * 0.10)
      ..lineTo(size.width * 0.86, size.height * 0.10)
      ..lineTo(size.width * 0.72, size.height * 0.46)
      ..lineTo(size.width * 0.91, size.height * 0.46)
      ..lineTo(size.width * 0.63, size.height * 0.88);

    canvas.drawPath(path1, paint);
    canvas.drawPath(path2, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
