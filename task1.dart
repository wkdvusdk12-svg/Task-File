void main() {
  int score = 99;
  String grade;

  if (score >= 90 && score <= 100) {
    grade = 'A';
  } else if (score < 90 && score >= 80) {
    grade = 'B';
  } else {
    grade = 'C';
  }
  print("이 학생의 점수는 $score점 이며, 등급은 $grade등급입니다!");
}
