import 'dart:io';
import 'dart:math';
// Tạo danh sách ngẫu nhiên
void taodanhsach(List<int> ds) {
  Random rd = Random();
  print('Nhập số lượng phần tử: ');
  int n = int.parse(stdin.readLineSync()!);
  for (int i = 0; i < n; i++) {
    ds.add(rd.nextInt(96) + 5);
  }
  print('Danh sách: $ds');
}

// Trung bình cộng số lẻ
void tbcsole(List<int> ds) {
  int tong = 0, dem = 0;
  for (int x in ds) {
    if (x % 2 != 0) {
      tong += x;
      dem++;
    }
  }
  if (dem == 0) {
    print('Danh sách không có số lẻ');
  } else {
    print('Trung bình cộng các số lẻ: ${tong / dem}');
  }
}

// Kiểm tra danh sách đối xứng
void ktradoixung(List<int> ds) {
  bool doixung = true;
  for (int i = 0; i < ds.length/2; i++) {
    if (ds[i] != ds[ds.length - 1 - i]) {
      doixung = false;
      break;
    }
  }
  if(doixung){
    print('Danh sách là danh sách đối xứng');
  } 
  else {
    print('Danh sách không phải danh sách đối xứng');
  }
}

// Kiểm tra tăng dần
void ktratangdan(List<int> ds) {
  bool tangdan = true;
  for (int i = 0; i < ds.length - 1; i++) {
    if (ds[i] > ds[i + 1]) {
      tangdan = false;
      break;
    }
  }
  if(tangdan){
    print('Danh sách được sắp xếp tăng dần');
  } 
  else
  {
    print('Danh sách không được sắp xếp tăng dần');
  }
}

// Phần tử lớn nhất
void ptmax(List<int> ds) {
  int max = ds[0];
  for (int x in ds) {
    if (x > max) max = x;
  }
  print('Phần tử lớn nhất: $max');
}

// Số chẵn lớn nhất
void ptmaxchan(List<int> ds) {
  int maxChan = -1;

  for (int x in ds) {
    if (x % 2 == 0 && x > maxChan) {
      maxChan = x;
    }
  }

  if (maxChan == -1) {
    print('Danh sách không có số chẵn');
  } else {
    print('Số chẵn lớn nhất: $maxChan');
  }
}

// Tìm & xóa phần tử
void timxoa(List<int> ds) {
  print('Nhập giá trị cần tìm: ');
  int k = int.parse(stdin.readLineSync()!);
  if (!ds.contains(k)) {
    print('Không tìm thấy');
  } 
  else {
    ds.removeWhere((x) => x == k);
    print('Đã xóa các phần tử có giá trị $k');
    print('Danh sách hiện tại: $ds');
  }
}

void bai01() {
  List<int> ds = [];
  int chon;
  do {
    print('\n----- MENU -----');
    print('1. Tạo và xuất danh sách ngẫu nhiên từ 5-100');
    print('2. Tính trung bình cộng các số lẻ trong danh sách');
    print('3. Kiểm tra danh sách có đối xứng không');
    print('4. Kiểm tra danh sách có tăng dần không');
    print('5. Tìm phần tử lớn nhất');
    print('6. Tìm phần tử là số chẵn lớn nhất');
    print('7. Tìm và xóa phần tử nhập từ bán phím');
    print('0. Thoát');
    print('Chọn: ');
    chon = int.parse(stdin.readLineSync()!);
    switch (chon) {
      case 1:
        taodanhsach(ds);
        break;
      case 2:
        tbcsole(ds);
        break;
      case 3:
        ktradoixung(ds);
        break;
      case 4:
        ktratangdan(ds);
        break;
      case 5:
        ptmax(ds);
        break;
      case 6:
        ptmaxchan(ds);
        break;
      case 7:
        timxoa(ds);
        break;
      case 0:
        print('Đã thoát chương trình');
        break;
      default:
        print('Lựa chọn không hợp lệ');
    }
  } while (chon != 0);
}
