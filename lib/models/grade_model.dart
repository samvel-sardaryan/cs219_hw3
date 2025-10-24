class GradeModel {
  List<double> homeworks;
  double midterm1;
  double midterm2;
  double participation;
  double presentation;
  double finalProject;

  GradeModel({
    this.homeworks = const [100, 100, 100, 100],
    this.midterm1 = 100,
    this.midterm2 = 100,
    this.participation = 100,
    this.presentation = 100,
    this.finalProject = 100,
  });

  double calculateFinalGrade() {
    final homeworkAvg = homeworks.isNotEmpty
        ? homeworks.reduce((a, b) => a + b) / homeworks.length
        : 0.0;

    return (participation * 0.10) +
        (homeworkAvg * 0.20) +
        (presentation * 0.10) +
        (midterm1 * 0.10) +
        (midterm2 * 0.20) +
        (finalProject * 0.30);
  }
}
