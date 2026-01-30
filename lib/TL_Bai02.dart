import 'dart:io';

void bai02() {
  print('Nhập số nguyên dương > 10: ');
  int n = int.parse(stdin.readLineSync()!);
  int tmp = n;
  int dem = 0;
  int tong = 0;
  bool sole = false;
  while (tmp > 0) {
    int chuso = tmp % 10;
    //đếm chữ số
    dem++;
    //tính tổng các chữ số
    tong += chuso;
    //kiểm tra chữ số lẻ
    if (chuso % 2 != 0) {
      sole = true;
    }
    tmp ~/= 10;
  }
  print('Số chữ số: $dem');
  print('Tổng các chữ số: $tong');
  if(sole)
  {
     print('Số có chứa chữ số lẻ');
  }
  else
  {
    print('Số không chứa chữ số lẻ');
  }
}
