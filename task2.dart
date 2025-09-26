void main() {
  List<String> cart = ["티셔츠", "바지", "모자", "티셔츠", "바지"];

  int total = 0;

  // cart 요소들의 각 금액의 합산을 구한다.

  for (int a = 0; a < cart.length; a++) {
    String b = cart[a];
    switch (b) {
      case "티셔츠":
        total += 10000;
      case "바지":
        total += 8000;
      case "모자":
        total += 4000;
    }
    if (a == cart.length - 1) {
      print("장바구니에 $total원 어치를 담으셨네요!");
    }
  }

  // 총액이 20000원이 넘어가면 할인율을 10% 적용하고,
  // 그렇지 않으면 원래대로 결제값을 준다.

  if (total >= 20000) {
    int sale = (total * 0.1).toInt();
    int finalValue = (total - sale).toInt();

    print("할인 금액 : $sale원");
    print("최종 결제 금액은 $finalValue원 입니다!");
  } else {
    print("최종 결제 금액은 $total원 입니다!");
  }
}
