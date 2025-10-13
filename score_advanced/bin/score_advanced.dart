// 1. 프로그램 시작 시 students.txt 읽기
// 2. 학생 이름 입력받아 점수 조회 (올바를 때까지 반복)
// 3. 결과를 result.txt로 저장
// 4. 도전문제: 메뉴(1=우수생, 2=전체 평균, 3=종료)

import 'dart:io';
import 'dart:convert';

import '../lib/student_score.dart';

// 파일에서 학생 목록을 읽어 List<StudentScore>로 반환
// 파일 형식은 "이름,점수"
List<StudentScore> loadStudentData(String filePath) {
  try {
    final file = File(filePath);

    // 파일 있는지 확인
    if (!file.existsSync()) {
      stderr.writeln('학생 데이터 파일을 찾을 수 없습니다: $filePath');
      exit(1); // 끝
    }

    // encoding: utf8 한글 깨지는 것 방지
    final lines = file.readAsLinesSync(encoding: utf8);
    final List<StudentScore> result = [];

    for (final raw in lines) {
      final line = raw.trim();
      if (line.isEmpty) continue; // 빈 줄 건너뛰기

      final parts = line.split(',');
      if (parts.length != 2) {
        // 형식이 다르면 바로 예외
        throw FormatException('잘못된 형식: "$line" (이름,점수)');
      }

      final name = parts[0].trim();
      final scoreStr = parts[1].trim();

      final score = int.tryParse(scoreStr);
      if (score == null) {
        throw FormatException('점수가 숫자가 아닙니다: "$scoreStr"');
      }

      result.add(StudentScore(name, score));
    }

    if (result.isEmpty) {
      stderr.writeln('학생 데이터가 비어 있습니다.');
      exit(1);
    }
    return result;
  } catch (e) {
    // 예외 상황은 안내한 후 종료
    stderr.writeln('학생 데이터를 불러오는 데 실패했습니다: $e');
    exit(1);
  }
}

// 리스트에서 이름이 정확히 일치하는 학생 찾기. 없으면 null
StudentScore? findStudentByName(List<StudentScore> list, String name) {
  for (final s in list) {
    if (s.name == name) return s;
  }
  return null;
}

// 조회 결과 result.txt에 저장
void saveResult(String filePath, StudentScore target) {
  try {
    final file = File(filePath);
    file.writeAsStringSync(
      '이름: ${target.name}, 점수: ${target.score}',
      encoding: utf8,
    );
    print('저장이 완료되었습니다.'); // 저장 완료 메시지
  } catch (e) {
    stderr.writeln('저장에 실패했습니다: $e');
  }
}

// 우수생 반환
StudentScore topStudent(List<StudentScore> list) {
  // reduce로 두 명씩 비교, 더 높은 점수를 가진 학생 출력
  return list.reduce((a, b) => a.score >= b.score ? a : b);
}

// 전체 평균
double averageScore(List<StudentScore> list) {
  // map으로 점수만 추출, fold로 합산 후 나누기
  final sum = list.map((s) => s.score).fold<int>(0, (a, b) => a + b);
  return sum / list.length;
}

// 한 줄 읽고 앞뒤 공백 제거. 한글 지원..
String? readLine() => stdin.readLineSync(encoding: utf8)?.trim();

// 메뉴 출력
void printMenu() {
  print('\n메뉴를 선택하세요:');
  print('1. 우수생 출력');
  print('2. 전체 평균 점수 출력');
  print('3. 종료');
  stdout.write('\n입력: ');
}

void main() {
  // students.txt 읽어서 리스트 구성
  final students = loadStudentData('students.txt');

  // 사용자에게 누구의 점수을 볼 것인지 다시 질문
  StudentScore? chosen;
  while (chosen == null) {
    stdout.write('어떤 학생의 통계를 확인하시겠습니까? ');
    final input = readLine();

    if (input == null || input.isEmpty) {
      print('입력이 비었습니다. 다시 입력해주세요.');
      continue;
    }

    final found = findStudentByName(students, input);
    if (found == null) {
      print('잘못된 학생 이름을 입력하셨습니다. 다시 입력해주세요.');
    } else {
      chosen = found;
    }
  }

  // 결과 출력 - 클래스의 showInfo 사용
  chosen.showInfo();

  // result.txt로 저장
  saveResult('result.txt', chosen);

  // 도전 과제
  while (true) {
    printMenu();
    final sel = readLine();

    if (sel == '1') {
      final best = topStudent(students);
      print('우수생: ${best.name} (평균 점수: ${best.score.toStringAsFixed(1)})');
    } else if (sel == '2') {
      final avg = averageScore(students);
      print('전체 평균 점수: ${avg.toStringAsFixed(1)}');
    } else if (sel == '3') {
      print('프로그램을 종료합니다.');
      break;
    } else {
      print('잘못된 입력입니다. 1/2/3 중에서 선택하세요.');
    }
  }
}
