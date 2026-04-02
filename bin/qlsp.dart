import 'dart:io';

void main() {
  int choice = 0;
  QuanLySP manager = QuanLySP();

  do {
    huongDanSD();
    stdout.write('Nhap so de chon: ');
    String? input = stdin.readLineSync();

    if (input == null || input.trim().isEmpty) {
      continue;
    }

    choice = int.tryParse(input.trim()) ?? 0;

    switch (choice) {
      case 1:
        print('\n--- THEM SAN PHAM MOI ---');
        stdout.write('Nhap ten san pham: ');
        String name = stdin.readLineSync() ?? "Khong ten";

        stdout.write('Nhap gia tien: ');
        double price = double.tryParse(stdin.readLineSync() ?? "0") ?? 0.0;

        stdout.write('Nhap so luong: ');
        int quantity = int.tryParse(stdin.readLineSync() ?? "0") ?? 0;

        manager.themSanPham(SanPham(name, price, quantity));
        break;

      case 2:
        print('\n--- DANH SACH SAN PHAM TRONG KHO ---');
        manager.hienThi();
        print('------------------------------------');
        break;

      case 3:
        stdout.write('\nNhap ten sp de tim kiem: ');
        String nameSearch = stdin.readLineSync() ?? "";
        print(manager.search(nameSearch));
        break;

      case 4:
        print('\n--- BAN SAN PHAM ---');
        stdout.write('Nhap ten sp can ban: ');
        String nameSell = stdin.readLineSync() ?? "";
        
        // BƯỚC 1: Tìm xem sản phẩm có tồn tại không
        SanPham? spFound = manager.timSanPhamTheoTen(nameSell);

        if (spFound != null) {
          // BƯỚC 2: Nếu có thì mới hỏi số lượng
          stdout.write('Tim thay san pham! Nhap so luong muon ban: ');
          int sl = int.tryParse(stdin.readLineSync() ?? "0") ?? 0;
          
          if (sl <= 0) {
            print('Loi: So luong ban phai lon hon 0.');
          } else {
            manager.thucHienBan(spFound, sl);
          }
        } else {
          // Nếu không có thì báo lỗi ngay
          print('Loi: Khong tim thay san pham "$nameSell" trong he thong.');
        }
        break;

      case 5:
        print('Cam on ban da su dung phan mem. Thoat...');
        exit(0);

      default:
        print('Lua chon khong hop le, vui long nhap tu 1 den 5.');
    }
  } while (choice != 5);
}

class SanPham {
  String tenSp;
  double giaTien;
  int soLuongTrongKho;

  SanPham(this.tenSp, this.giaTien, this.soLuongTrongKho);

  void inSp() {
    print('Ten: ${tenSp.padRight(15)} | Gia: ${giaTien.toString().padRight(8)} | Kho: $soLuongTrongKho');
  }
}

class QuanLySP {
  List<SanPham> listSp = [];

  // Thêm sản phẩm
  void themSanPham(SanPham sp) {
    listSp.add(sp);
    print('>> Da them san pham "${sp.tenSp}" thanh cong.');
  }

  // Hiển thị danh sách
  void hienThi() {
    if (listSp.isEmpty) {
      print('Danh sach dang rong.');
    } else {
      for (var sp in listSp) {
        sp.inSp();
      }
    }
  }

  // Tìm kiếm sản phẩm (trả về chuỗi thông báo)
  String search(String name) {
    SanPham? sp = timSanPhamTheoTen(name);
    if (sp != null) {
      return 'Ket qua: [${sp.tenSp}] - Gia: ${sp.giaTien} - Ton kho: ${sp.soLuongTrongKho}';
    }
    return 'Khong tim thay san pham: $name';
  }

  // Hàm quan trọng: Tìm và trả về đối tượng SanPham nếu thấy, ngược lại trả về null
  SanPham? timSanPhamTheoTen(String name) {
    for (var sp in listSp) {
      if (sp.tenSp.toLowerCase() == name.toLowerCase().trim()) {
        return sp;
      }
    }
    return null;
  }

  // Hàm xử lý trừ số lượng khi bán
  void thucHienBan(SanPham sp, int sl) {
    if (sp.soLuongTrongKho >= sl) {
      sp.soLuongTrongKho -= sl;
      print('>> BAN THANH CONG: $sl');
      print('>> Ton kho hien tai: ${sp.soLuongTrongKho}');
    } else {
      print('>> THAT BAI: Khong du hang trong kho (Chi con ${sp.soLuongTrongKho})');
    }
  }
}

void huongDanSD() {
  print('\n======= QUAN LY BAN HANG =======');
  print('1. Them san pham');
  print('2. Hien thi danh sach');
  print('3. Tim kiem san pham');
  print('4. Ban san pham');
  print('5. Thoat');
  print('================================');
} 