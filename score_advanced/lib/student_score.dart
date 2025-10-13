// StudentScore는 Score 물려받아 이름이랑 같이 다루는 클래스
import 'score.dart';

class StudentScore extends Score {
  // 학생 이름
  String name;

  // 생성자: 이름은 여기서, 점수는 부모 생성자로 전달받음
  StudentScore(this.name, int score) : super(score);

  // 부모 출력, 학생 정보 형태로 다시 선언
  @override
  void showInfo() {
    print('이름: $name, 점수: $score');
  }
}
