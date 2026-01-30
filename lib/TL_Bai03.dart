import 'dart:io';
import 'dart:math';

// Nhập và xuất danh sách
void danhsach(List<int> ds) {
  print('Nhập số lượng phần tử: ');
  int n = int.parse(stdin.readLineSync()!);
  for (int i = 0; i < n; i++) {
    print('Nhập phần tử thứ ${i + 1}: ');
    ds.add(int.parse(stdin.readLineSync()!));
  }
  print('Danh sách hiện tại: $ds');
}

// Tính tổng
int tong(List<int> ds) {
  int t = 0;
  for (int x in ds) {
    t += x;
  }
  return t;
}

// Kiểm tra số nguyên tố
bool ktrasnt(int n) {
  if (n < 2) return false;
  int can = sqrt(n).floor();

  for (int i = 2; i <= can; i++) {
    if (n % i == 0) return false;
  }
  return true;
}

void bai03() {
  List<int> ds = [];
  int chon;
  do {
    print('\n----- MENU -----');
    print('1. Nhập xất danh sách số nguyên'); 
    print('2. Tính tổng các phần tử trong danh sách'); 
    print('3. Xuất các phần tử là số nguyên tố'); 
    print('4. Nhập một giá trị bất kì, thêm vào danh sách nếu chưa có, cho biết vị trí nếu đã có');
    print('0. Thoát');
    print('Chọn: ');
    chon = int.parse(stdin.readLineSync()!);
    switch (chon) {
      case 1:
        danhsach(ds);
        break;
      case 2:
        print('Tổng các phần tử: ${tong(ds)}');
        break;
      case 3:
        print('Các số nguyên tố:'); 
        for (int x in ds) 
        { 
          if (ktrasnt(x)) print(x); 
        }
        break;
      case 4:
        print('Nhập giá trị cần kiểm tra: ');
        int k = int.parse(stdin.readLineSync()!);
        int vt = ds.indexOf(k);
        if (vt == -1) {
          ds.insert(0, k);
          print('Không tồn tại, đã thêm vào đầu danh sách');
        } else {
          print('Tồn tại tại vị trí: $vt');
        }
        print('Danh sách hiện tại: $ds');
        break;
      case 0:
        print('Đã thoát chương trình');
        break;

      default:
        print('Lựa chọn không hợp lệ');
    }
  } while (chon != 0);
}
