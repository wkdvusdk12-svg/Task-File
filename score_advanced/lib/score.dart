
// 점수만 다루는 클래스 선언
class Score {
  // 학생 점수
  int score;

  // 생성자
  Score(this.score);

  // 점수 출력
  void showInfo() {
    print('점수: $score');
  }
}