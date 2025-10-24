import 'package:flutter/material.dart';
import '../widgets/homework_field.dart';
import '../services/preferences_service.dart';

class GradeCalculatorScreen extends StatefulWidget {
  const GradeCalculatorScreen({super.key});

  @override
  State<GradeCalculatorScreen> createState() => _GradeCalculatorScreenState();
}

class _GradeCalculatorScreenState extends State<GradeCalculatorScreen> {
  final _prefs = PreferencesService();
  List<double> _homeworks = [100];
  double _midterm1 = 100;
  double _midterm2 = 100;
  double _participation = 100;
  double _presentation = 100;
  double _finalProject = 100;
  double? _finalGrade;

  @override
  void initState() {
    super.initState();
    _loadSavedData();
  }

  Future<void> _loadSavedData() async {
    final data = await _prefs.loadGrades();
    setState(() {
      _homeworks = List<double>.from(data['homeworks']);
      _midterm1 = data['midterm1'];
      _midterm2 = data['midterm2'];
      _participation = data['participation'];
      _presentation = data['presentation'];
      _finalProject = data['finalProject'];
    });
  }

  void _calculateGrade() {
    final homeworkAvg =
    _homeworks.isNotEmpty ? _homeworks.reduce((a, b) => a + b) / _homeworks.length : 0;

    final grade = (_participation * 0.1) +
        (homeworkAvg * 0.2) +
        (_presentation * 0.1) +
        (_midterm1 * 0.1) +
        (_midterm2 * 0.2) +
        (_finalProject * 0.3);

    setState(() {
      _finalGrade = grade;
    });

    _prefs.saveGrades(
      homeworks: _homeworks,
      midterm1: _midterm1,
      midterm2: _midterm2,
      participation: _participation,
      presentation: _presentation,
      finalProject: _finalProject,
    );
  }

  void _addHomework() {
    if (_homeworks.length >= 4) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Maximum of 4 homework fields allowed')),
      );
      return;
    }
    setState(() => _homeworks.add(100));
  }

  void _resetHomeworks() {
    setState(() => _homeworks = [100]);
    _prefs.clearHomeworks();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Homeworks reset')),
    );
  }

  Widget _buildGradeField(String label, double value, ValueChanged<double> onChanged) {
    return TextField(
      keyboardType:
      const TextInputType.numberWithOptions(decimal: true, signed: false),
      decoration: InputDecoration(labelText: '$label (0–100)', border: const OutlineInputBorder()),
      controller: TextEditingController(text: value.toString()),
      onChanged: (val) {
        final double? parsed = double.tryParse(val);
        if (parsed == null || parsed < 0 || parsed > 100) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Enter a number between 0 and 100')),
          );
          return;
        }
        onChanged(parsed);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Final Grade Calculator')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Homework${_homeworks.length > 1 ? 's' : ''} = ${_homeworks.map((e) => e.toStringAsFixed(1)).join(', ')}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                ElevatedButton(onPressed: _resetHomeworks, child: const Text('RESET')),
              ],
            ),
            const SizedBox(height: 8),
            ..._homeworks.asMap().entries.map((entry) {
              final i = entry.key;
              final val = entry.value;
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: HomeworkField(
                  index: i,
                  initialValue: val,
                  onChanged: (newVal) => _homeworks[i] = newVal,
                ),
              );
            }),
            ElevatedButton(onPressed: _addHomework, child: const Text('ADD HOMEWORK')),
            const SizedBox(height: 16),
            _buildGradeField('Midterm 1', _midterm1, (v) => _midterm1 = v),
            const SizedBox(height: 8),
            _buildGradeField('Midterm 2', _midterm2, (v) => _midterm2 = v),
            const SizedBox(height: 8),
            _buildGradeField('Participation', _participation, (v) => _participation = v),
            const SizedBox(height: 8),
            _buildGradeField('Group Presentation', _presentation, (v) => _presentation = v),
            const SizedBox(height: 8),
            _buildGradeField('Final Project', _finalProject, (v) => _finalProject = v),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _calculateGrade,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple),
              child: const Text('CALCULATE'),
            ),
            if (_finalGrade != null) ...[
              const SizedBox(height: 16),
              Text(
                'Final Grade: ${_finalGrade!.toStringAsFixed(2)}',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ]
          ],
        ),
      ),
    );
  }
}
