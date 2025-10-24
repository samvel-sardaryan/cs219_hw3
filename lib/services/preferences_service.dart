import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService {
  static const _homeworksKey = 'homeworks';
  static const _midterm1Key = 'midterm1';
  static const _midterm2Key = 'midterm2';
  static const _participationKey = 'participation';
  static const _presentationKey = 'presentation';
  static const _finalProjectKey = 'finalProject';

  Future<void> saveGrades({
    required List<double> homeworks,
    required double midterm1,
    required double midterm2,
    required double participation,
    required double presentation,
    required double finalProject,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setStringList(
        _homeworksKey, homeworks.map((e) => e.toString()).toList());
    prefs.setDouble(_midterm1Key, midterm1);
    prefs.setDouble(_midterm2Key, midterm2);
    prefs.setDouble(_participationKey, participation);
    prefs.setDouble(_presentationKey, presentation);
    prefs.setDouble(_finalProjectKey, finalProject);
  }

  Future<Map<String, dynamic>> loadGrades() async {
    final prefs = await SharedPreferences.getInstance();
    final homeworks = prefs.getStringList(_homeworksKey)
        ?.map((e) => double.tryParse(e) ?? 100)
        .toList();
    return {
      'homeworks': homeworks ?? [100],
      'midterm1': prefs.getDouble(_midterm1Key) ?? 100,
      'midterm2': prefs.getDouble(_midterm2Key) ?? 100,
      'participation': prefs.getDouble(_participationKey) ?? 100,
      'presentation': prefs.getDouble(_presentationKey) ?? 100,
      'finalProject': prefs.getDouble(_finalProjectKey) ?? 100,
    };
  }

  Future<void> clearHomeworks() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.remove(_homeworksKey);
  }
}
