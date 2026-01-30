import 'dart:io';

// Nhập và xuất chuỗi
String nhapxuatchuoi() {
  stdout.write('Nhập chuỗi: ');
  String s = stdin.readLineSync()!;
  print('Chuỗi vừa nhập: $s');
  return s;
}

// Đếm số nguyên âm
int demsonguyenam(String s) {
  int dem = 0;
  String nguyenAm = 'aeiouAEIOU';
  for (int i = 0; i < s.length; i++) {
    if (nguyenAm.contains(s[i])) {
      dem++;
    }
  }
  return dem;
}

// Đếm số từ trong chuỗi
int demsotu(String s) {
  List<String> tu = s.trim().split(RegExp(r'\s+'));
  return tu.length;
}

// Kiểm tra chuỗi đối xứng
void ktradoixung(String s) {
  String kt = s.split('').reversed.join('');
  if (s == kt) {
    print('Chuỗi là đối xứng');
  } else {
    print('Chuỗi không đối xứng');
  }
}

// Đảo ngược thứ tự các từ
void daochuoi(String s) {
  List<String> tu = s.split(' ');
  String ketQua = tu.reversed.join(' ');
  print('Chuỗi sau khi đảo: $ketQua');
}

void bai02() {
  String chuoi = '';
  int chon;
  do {
    print('\n----- MENU -----');
    print('1. Nhập và xuất chuỗi');
    print('2. Cho biết chuỗi có bao nhiêu kí tự là nguyên âm');
    print('3. Cho biết chuỗi có bao nhiêu từ');
    print('4. Cho biết chuỗi có đối xứng hay không');
    print('5. Đảo ngược từ trong chuỗi');
    print('0. Thoát');
    stdout.write('Chọn chức năng: ');
    chon = int.parse(stdin.readLineSync()!);
    switch (chon) {
      case 1:
        chuoi = nhapxuatchuoi();
        break;
      case 2:
        print('Số nguyên âm: ${demsonguyenam(chuoi)}');
        break;
      case 3:
        print('Số từ: ${demsotu(chuoi)}');
        break;
      case 4:
        ktradoixung(chuoi);
        break;
      case 5:
        daochuoi(chuoi);
        break;
      case 0:
        print('Đã thoát chương trình');
        break;
      default:
        print('Lựa chọn không hợp lệ');
    }
  } while (chon != 0);
}
