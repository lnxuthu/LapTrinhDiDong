import 'dart:io';

void bai01() {
  print('Nhập số que kem: ');
  int quekem = int.parse(stdin.readLineSync()!);
  print('Nhập giá tiền 1 que kem: ');
  double gia = double.parse(stdin.readLineSync()!);
  double tongTien = quekem * gia;
  if (quekem > 10) {
    tongTien = tongTien * 0.9;
  } else if (quekem >= 5 && quekem <= 10) {
    tongTien = tongTien * 0.95;
  }
  print('Số tiền phải trả: $tongTien');
}
