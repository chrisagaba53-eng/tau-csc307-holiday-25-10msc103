import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const StudentDigitalIdApp());
}

class StudentDigitalIdApp extends StatelessWidget {
  const StudentDigitalIdApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TAU Student Digital ID',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0F4C81),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const DigitalIdScreen(),
    );
  }
}

class DigitalIdScreen extends StatefulWidget {
  const DigitalIdScreen({super.key});

  @override
  State<DigitalIdScreen> createState() => _DigitalIdScreenState();
}

class _DigitalIdScreenState extends State<DigitalIdScreen> {
  bool _showQrPlaceholder = false;

  static const String _fullName = 'Agaba Christopher Okpe';
  static const String _matricNumber = '25/10MSC103';
  static const String _department = 'Computer Science';
  static const String _university = 'Thomas Adewumi University';
  static const String _course = 'TAU-CSC 307';
  static const String _session = '2026/2027';

  Future<void> _copyMatric(BuildContext context) async {
    await Clipboard.setData(const ClipboardData(text: _matricNumber));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Matric number copied: $_matricNumber')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Digital ID'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: scheme.primary,
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 30,
                            backgroundColor: scheme.onPrimary,
                            child: Text(
                              'ACO',
                              style: TextStyle(
                                color: scheme.primary,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _university,
                                  style: TextStyle(
                                    color: scheme.onPrimary.withValues(alpha: 0.9),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  _fullName,
                                  style: TextStyle(
                                    color: scheme.onPrimary,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          _InfoRow(label: 'Matric No.', value: _matricNumber),
                          _InfoRow(label: 'Department', value: _department),
                          _InfoRow(label: 'Course', value: _course),
                          _InfoRow(label: 'Session', value: _session),
                          const Divider(height: 28),
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 200),
                            child: _showQrPlaceholder
                                ? Container(
                                    key: const ValueKey('qr'),
                                    padding: const EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: scheme.outlineVariant,
                                      ),
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: Column(
                                      children: [
                                        Icon(
                                          Icons.qr_code_2_rounded,
                                          size: 96,
                                          color: scheme.primary,
                                        ),
                                        const SizedBox(height: 6),
                                        const Text(
                                          'VERIFIED: $_matricNumber',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w600,
                                            letterSpacing: 0.8,
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                : const Text(
                                    key: ValueKey('hint'),
                                    'Tap "Verify Pass" to display offline verification code.',
                                    textAlign: TextAlign.center,
                                  ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _copyMatric(context),
                      icon: const Icon(Icons.copy_rounded),
                      label: const Text('Copy Matric'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () {
                        setState(() => _showQrPlaceholder = !_showQrPlaceholder);
                      },
                      icon: Icon(
                        _showQrPlaceholder
                            ? Icons.visibility_off_rounded
                            : Icons.qr_code_scanner_rounded,
                      ),
                      label: Text(_showQrPlaceholder ? 'Hide Pass' : 'Verify Pass'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}