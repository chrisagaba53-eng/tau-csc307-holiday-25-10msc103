import 'package:flutter/material.dart';

void main() {
  runApp(const CgpaCalculatorApp());
}

class CgpaCalculatorApp extends StatelessWidget {
  const CgpaCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Unit & CGPA Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0F4C81)),
        useMaterial3: true,
      ),
      home: const CgpaScreen(),
    );
  }
}

class _CourseEntry {
  _CourseEntry({required this.code, required this.units, required this.grade});

  String code;
  int units;
  String grade;
}

class CgpaScreen extends StatefulWidget {
  const CgpaScreen({super.key});

  @override
  State<CgpaScreen> createState() => _CgpaScreenState();
}

class _CgpaScreenState extends State<CgpaScreen> {
  static const Map<String, int> _gradePoints = {
    'A': 5,
    'B': 4,
    'C': 3,
    'D': 2,
    'E': 1,
    'F': 0,
  };

  final TextEditingController _codeController = TextEditingController();
  final TextEditingController _priorUnitsController = TextEditingController(text: '0');
  final TextEditingController _priorCgpaController = TextEditingController(text: '0.00');

  int _selectedUnits = 3;
  String _selectedGrade = 'A';

  final List<_CourseEntry> _courses = [
    _CourseEntry(code: 'CSC 307', units: 3, grade: 'A'),
    _CourseEntry(code: 'CSC 301', units: 3, grade: 'B'),
  ];

  @override
  void dispose() {
    _codeController.dispose();
    _priorUnitsController.dispose();
    _priorCgpaController.dispose();
    super.dispose();
  }

  void _addCourse() {
    final code = _codeController.text.trim().toUpperCase();
    if (code.isEmpty) return;

    setState(() {
      _courses.add(
        _CourseEntry(code: code, units: _selectedUnits, grade: _selectedGrade),
      );
      _codeController.clear();
    });
  }

  double get _semesterUnits =>
      _courses.fold(0, (sum, item) => sum + item.units).toDouble();

  double get _semesterPoints => _courses.fold(
        0.0,
        (sum, item) => sum + (item.units * (_gradePoints[item.grade] ?? 0)),
      );

  double get _gpa => _semesterUnits == 0 ? 0.0 : _semesterPoints / _semesterUnits;

  double get _cgpa {
    final priorUnits = double.tryParse(_priorUnitsController.text.trim()) ?? 0.0;
    final priorCgpa = (double.tryParse(_priorCgpaController.text.trim()) ?? 0.0)
        .clamp(0.0, 5.0);

    final totalUnits = priorUnits + _semesterUnits;
    if (totalUnits <= 0) return 0.0;

    final totalPoints = (priorUnits * priorCgpa) + _semesterPoints;
    return totalPoints / totalUnits;
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Unit & CGPA Calculator'),
        actions: [
          IconButton(
            tooltip: 'Clear courses',
            onPressed: () => setState(() => _courses.clear()),
            icon: const Icon(Icons.delete_sweep_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: scheme.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _MetricTile(label: 'GPA', value: _gpa.toStringAsFixed(2)),
                  _MetricTile(label: 'CGPA', value: _cgpa.toStringAsFixed(2)),
                  _MetricTile(
                    label: 'Sem Units',
                    value: _semesterUnits.toStringAsFixed(0),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _priorUnitsController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Prior Units',
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: _priorCgpaController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: const InputDecoration(
                        labelText: 'Prior CGPA',
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                flex: 2,
                child: TextField(
                  controller: _codeController,
                  textCapitalization: TextCapitalization.characters,
                  decoration: const InputDecoration(
                    labelText: 'Course Code (e.g. CSC 305)',
                    border: OutlineInputBorder(),
                  ),
                  onSubmitted: (_) => _addCourse(),
                ),
              ),
              const SizedBox(width: 8),
              DropdownButton<int>(
                value: _selectedUnits,
                items: [1, 2, 3, 4, 5, 6]
                    .map((u) => DropdownMenuItem(value: u, child: Text('${u}u')))
                    .toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _selectedUnits = val);
                },
              ),
              const SizedBox(width: 8),
              DropdownButton<String>(
                value: _selectedGrade,
                items: _gradePoints.keys
                    .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                    .toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _selectedGrade = val);
                },
              ),
              IconButton.filled(
                onPressed: _addCourse,
                icon: const Icon(Icons.add),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...List.generate(_courses.length, (index) {
            final course = _courses[index];
            return Card(
              child: ListTile(
                title: Text(course.code),
                subtitle: Text('${course.units} units • Grade ${course.grade}'),
                trailing: IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => setState(() => _courses.removeAt(index)),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        Text(label),
      ],
    );
  }
}