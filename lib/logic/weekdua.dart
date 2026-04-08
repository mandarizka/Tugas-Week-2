import 'dart:math';

class WeekDua {
  static List<List<int>> buatData() {
    List<List<int>> data = [];

    List<int> baris1 = [];
    for (int i = 0; i < 4; i++) {
      baris1.add(6 * (i + 1));
    }

    List<int> baris2 = [];
    int ganjil = 3;
    for (int i = 0; i < 5; i++) {
      baris2.add(ganjil);
      ganjil += 2;
    }

    List<int> baris3 = [];
    for (int i = 4; i < 10; i++) {
      baris3.add(pow(i, 3).toInt());
    }

    List<int> baris4 = [];
    int angka = 3;
    for (int i = 0; i < 7; i++) {
      baris4.add(angka);
      angka += 7;
    }

    data.addAll([baris1, baris2, baris3, baris4]);

    return data;
  }

  static int fpb(int a, int b) {
    while (b != 0) {
      int temp = b;
      b = a % b;
      a = temp;
    }
    return a;
  }
}