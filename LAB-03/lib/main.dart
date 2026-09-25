import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'tasbeeh.dart';

void main() {
  runApp(const DigitalTasbeehApp());
}

class DigitalTasbeehApp extends StatelessWidget {
  const DigitalTasbeehApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Digital Tasbeeh',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1B5E4B),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF3F7F5),
      ),
      home: const SelectDhikrScreen(),
    );
  }
}

class SelectDhikrScreen extends StatelessWidget {
  const SelectDhikrScreen({super.key});

  void _openCounter(BuildContext context, Tasbeeh tasbeeh) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => TasbeehCounterScreen(tasbeeh: tasbeeh),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF0F3D32),
              Color(0xFF1B5E4B),
              Color(0xFFF3F7F5),
            ],
            stops: [0.0, 0.35, 1.0],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 24),
                Text(
                  'Digital Tasbeeh',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Select a dhikr to begin counting',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Colors.white70,
                      ),
                ),
                const SizedBox(height: 40),
                _DhikrCard(
                  title: 'SubhanAllah',
                  subtitle: 'Glory be to Allah',
                  target: 33,
                  icon: Icons.spa_outlined,
                  onTap: () => _openCounter(context, Tasbeeh.subhanAllah()),
                ),
                const SizedBox(height: 14),
                _DhikrCard(
                  title: 'Alhamdulillah',
                  subtitle: 'All praise is for Allah',
                  target: 33,
                  icon: Icons.favorite_outline,
                  onTap: () => _openCounter(context, Tasbeeh.alhamdulillah()),
                ),
                const SizedBox(height: 14),
                _DhikrCard(
                  title: 'Allahu Akbar',
                  subtitle: 'Allah is the Greatest',
                  target: 34,
                  icon: Icons.mosque_outlined,
                  onTap: () => _openCounter(context, Tasbeeh.allahAkBar()),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DhikrCard extends StatelessWidget {
  const _DhikrCard({
    required this.title,
    required this.subtitle,
    required this.target,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final int target;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      elevation: 2,
      shadowColor: Colors.black26,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: const Color(0xFF1B5E4B).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: const Color(0xFF1B5E4B)),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF12352C),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                'x$target',
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1B5E4B),
                ),
              ),
              const SizedBox(width: 4),
              const Icon(Icons.chevron_right, color: Color(0xFF1B5E4B)),
            ],
          ),
        ),
      ),
    );
  }
}

class TasbeehCounterScreen extends StatefulWidget {
  const TasbeehCounterScreen({super.key, required this.tasbeeh});

  final Tasbeeh tasbeeh;

  @override
  State<TasbeehCounterScreen> createState() => _TasbeehCounterScreenState();
}

class _TasbeehCounterScreenState extends State<TasbeehCounterScreen> {
  late final Tasbeeh _tasbeeh;
  bool _showCompleteBanner = false;

  @override
  void initState() {
    super.initState();
    _tasbeeh = widget.tasbeeh;
  }

  void _onCountTap() {
    if (_tasbeeh.isComplete) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Target already completed! Tap Reset to start again.'),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    final reached = _tasbeeh.increment();
    HapticFeedback.lightImpact();

    setState(() {
      if (reached) {
        _showCompleteBanner = true;
        HapticFeedback.heavyImpact();
      }
    });
  }

  void _onReset() {
    setState(() {
      _tasbeeh.reset();
      _showCompleteBanner = false;
    });
    HapticFeedback.selectionClick();
  }

  @override
  Widget build(BuildContext context) {
    final progress = _tasbeeh.counter / _tasbeeh.target;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F3D32),
        foregroundColor: Colors.white,
        title: Text(_tasbeeh.dhikrName),
        actions: [
          IconButton(
            tooltip: 'Reset',
            onPressed: _onReset,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0F3D32), Color(0xFFF3F7F5)],
            stops: [0.0, 0.28],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 12),
              Text(
                'Target: ${_tasbeeh.target}',
                style: const TextStyle(color: Colors.white70, fontSize: 16),
              ),
              const SizedBox(height: 28),
              Expanded(
                child: Center(
                  child: GestureDetector(
                    onTap: _onCountTap,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      width: 240,
                      height: 240,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF1B5E4B)
                                .withValues(alpha: 0.35),
                            blurRadius: 24,
                            offset: const Offset(0, 10),
                          ),
                        ],
                        border: Border.all(
                          color: _tasbeeh.isComplete
                              ? const Color(0xFFC9A227)
                              : const Color(0xFF1B5E4B),
                          width: 6,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '${_tasbeeh.counter}',
                            style: TextStyle(
                              fontSize: 72,
                              fontWeight: FontWeight.bold,
                              color: _tasbeeh.isComplete
                                  ? const Color(0xFFC9A227)
                                  : const Color(0xFF12352C),
                            ),
                          ),
                          Text(
                            'of ${_tasbeeh.target}',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: progress.clamp(0.0, 1.0),
                        minHeight: 10,
                        backgroundColor: Colors.grey.shade300,
                        color: _tasbeeh.isComplete
                            ? const Color(0xFFC9A227)
                            : const Color(0xFF1B5E4B),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _showCompleteBanner
                          ? 'Target reached! Vibration triggered.'
                          : 'Tap the circle to count',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: _showCompleteBanner
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: _showCompleteBanner
                            ? const Color(0xFF8A6D1D)
                            : const Color(0xFF12352C),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _onReset,
                        icon: const Icon(Icons.refresh),
                        label: const Text('Reset'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF1B5E4B),
                          side: const BorderSide(color: Color(0xFF1B5E4B)),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: _onCountTap,
                        icon: const Icon(Icons.add),
                        label: const Text('Count'),
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFF1B5E4B),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                    ),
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
