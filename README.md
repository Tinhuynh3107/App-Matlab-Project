# Ứng dụng Giải bài toán Phương pháp tính bằng MATLAB

Ứng dụng giao diện đồ họa (GUI) xây dựng trên nền tảng MATLAB (`uifigure`), hỗ trợ giải nhanh và trực quan hóa đồ thị cho 5 nhóm bài toán cơ bản trong môn học **Phương pháp tính (Giải tích số)**.

---

## 1. Cấu trúc thư mục dự án

Toàn bộ các tệp mã nguồn cần được đặt **cùng một thư mục** để chương trình hoạt động chính xác. Khi chụp ảnh minh họa, bạn hãy tạo thêm thư mục `images/` ngang hàng với các tệp `.m` như sơ đồ dưới đây:

```text
PhuongPhapTinh_MATLAB/
├── src/                         # Thư mục chứa mã nguồn
    ├── PhuongPhapTinhApp.m      # Tệp chạy chính (Khởi tạo giao diện 6 tab)
    ├── chia_doi.m               # Thuật toán tìm nghiệm bằng phương pháp Chia đôi
    ├── lap_don.m                # Thuật toán tìm nghiệm bằng phương pháp Lặp đơn
    ├── newton_raphson.m         # Thuật toán tìm nghiệm bằng phương pháp Newton-Raphson
    ├── noi_suy_lagrange.m       # Thuật toán tìm đa thức nội suy Lagrange
    ├── noi_suy_newton.m         # Thuật toán tìm đa thức nội suy Newton (tỷ sai phân)
    ├── hoi_quy.m                # Hồi quy tuyến tính, hàm mũ, mũ cơ số e, logarit & tính R²
    ├── dao_ham.m                # Tính đạo hàm số (Xấp xỉ tiến, lùi, trung tâm)
    ├── tp_hinh_thang.m          # Tính tích phân số theo quy tắc Hình thang
    ├── tp_simpson13.m           # Tính tích phân số theo quy tắc Simpson 1/3
    ├── tp_simpson38.m           # Tính tích phân số theo quy tắc Simpson 3/8
    ├── padd.m                   # Hàm phụ trợ cộng hai vector đa thức
    ├── poly_to_str.m            # Hàm phụ trợ chuyển hệ số đa thức sang chuỗi hiển thị
    ├── parse_ham.m              # Hàm phụ trợ chuyển chuỗi biểu thức thành function_handle
    ├── parse_vec.m              # Hàm phụ trợ chuyển chuỗi số thành vector hàng
├── README.md                # Tài liệu hướng dẫn sử dụng
└── images/                  # Nơi lưu ảnh chụp màn hình minh họa
    ├── 01_tab_nghiem.png
    ├── 02_tab_noisuy.png
    ├── 03_tab_hoiquy.png
    ├── 04_tab_daoham.png
    ├── 05_tab_tichphan.png
    └── 06_tab_gioithieu.png
```

---

## 2. Yêu cầu hệ thống & Hướng dẫn chạy chương trình

* **Yêu cầu phần mềm:** MATLAB phiên bản **R2018b trở lên** (hỗ trợ đầy đủ `uifigure`, `uigridlayout`, `uitabgroup` và `uiaxes`). Không yêu cầu cài đặt thêm Toolbox ngoài.
* **Các bước khởi chạy:**
  1. Mở phần mềm **MATLAB**.
  2. Trên thanh địa chỉ **Current Folder**, trỏ đường dẫn đến thư mục chứa toàn bộ 15 tệp `.m` của dự án.
  3. Tại cửa sổ dòng lệnh **Command Window**, gõ lệnh sau và nhấn `Enter`:
     ```matlab
     PhuongPhapTinhApp
     ```
  4. Cửa sổ ứng dụng sẽ hiện ra với 6 thẻ (tab) chức năng để bạn thao tác và kiểm thử.

---

## 3. Hướng dẫn chi tiết & Hình ảnh minh họa từng chức năng

> **Hướng dẫn chèn ảnh:** Bạn hãy chạy thử từng tab trên MATLAB, chụp ảnh cửa sổ ứng dụng (có thể dùng phím tắt `Win + Shift + S` trên Windows hoặc `Cmd + Shift + 4` trên macOS), lưu vào thư mục `images/` theo đúng tên tệp gợi ý bên dưới. Ảnh sẽ tự động hiển thị trên GitHub/VS Code/Markdown Viewer.

### 3.1. Tab Nghiệm (Tìm nghiệm gần đúng phương trình $f(x) = 0$)
* **Chức năng:** Tìm nghiệm trên khoảng phân ly $[a, b]$ bằng 3 phương pháp: **Chia đôi**, **Lặp đơn**, và **Newton (tiếp tuyến)**. Vẽ đồ thị hàm số $y = f(x)$ và đánh dấu vị trí nghiệm tìm được.
* **Dữ liệu chạy thử mẫu:**
  * Phương trình: `x^3 - x - 2`
  * Khoảng phân ly: `1 2` | Sai số: `1e-6`
  * Kết quả kỳ vọng: $x \approx 1.521379707$
* **Hình minh họa:**
  * *Phương pháp chia đôi*
  
    ![Minh họa Phương pháp Chia đôi](image/chia_doi.png)

  * *Phương pháp Lặp đơn*
  
    ![Minh họa Phương pháp Chia đôi](image/lap.png)

  * *Phương pháp Newton*

    ![Minh họa Phương pháp Chia đôi](image/newton(tiep_tuyen).png)
---

### 3.2. Tab Nội suy (Nội suy đa thức)
* **Chức năng:** Xây dựng đa thức nội suy $P(x)$ đi qua tập điểm rời rạc $(x_i, y_i)$ bằng **Nội suy Newton** hoặc **Nội suy Lagrange**, đồng thời tính giá trị nội suy tại điểm $x_q$ bất kỳ.
* **Dữ liệu chạy thử mẫu:**
  * Dữ liệu `x`: `1 2 4 5` | Dữ liệu `y`: `1 4 16 25`
  * Giá trị cần nội suy: `3`
  * Kết quả kỳ vọng: Đa thức $P(x) = x^2$, giá trị tại $x = 3$ là `9`.
* **Hình minh họa:**
  * *Nội suy Lagrange*
    ![Minh họa Tab Nội suy](image/noi_suy_lagrange.png)

  * *Nội suy Newton*
    ![Minh họa Tab Nội suy](image/noi_suy_newton.png)

---

### 3.3. Tab Hồi quy (Khớp đường cong thực nghiệm)
* **Chức năng:** Tìm phương trình hồi quy theo 4 mô hình (**Tuyến tính**, **Hàm mũ**, **Mũ cơ số $e$**, **Logarit**), tính hệ số xác định $R^2$ đánh giá độ phù hợp và dự đoán giá trị tại $x_q$.
* **Dữ liệu chạy thử mẫu:**
  * Dữ liệu `x`: `1 2 3 4 5` | Dữ liệu `y`: `2.1 3.9 6.2 7.8 10.1`
  * Phương pháp: `Tuyến tính` | Giá trị dự đoán: `6`
* **Hình minh họa**
  * *Hồi quy Tuyến tính*
    
    ![Minh họa Tab Hồi quy](image/hoi_quy_tuyen_tinh.png)

  * *Hồi quy Hàm mũ*
 
    ![Minh họa Tab Hồi quy](image/hoi_quy_ham_mu.png)
 
  * *Hồi quy Hàm mũ cơ số e*
 
    ![Minh họa Tab Hồi quy](image/hoi_quy_mu_e.png)
 
  * *Hồi quy Hàm logarit*
 
    ![Minh họa Tab Hồi quy](image/hoi_quy_logarit.png)
---

### 3.4. Tab Đạo hàm (Tính gần đúng đạo hàm cấp 1)

* **Chức năng:** Tính gần đúng đạo hàm cấp 1 \(f'(x_0)\) từ bảng số liệu rời rạc hoặc biểu thức hàm số bằng 3 phương pháp: **Xấp xỉ tiến**, **Xấp xỉ lùi** và **Xấp xỉ trung tâm**. Hỗ trợ các công thức có bậc sai số \(O(h)\) và \(O(h^2)\).
* **Dữ liệu chạy thử mẫu:**
  * Dữ liệu `x`: `0 0.5 1 1.5 2` | Dữ liệu `y`: `0 0.25 1 2.25 4`
  * Điểm cần tính: `1` | Sai số: `O(h^2)`
  * Phương pháp: `Xấp xỉ trung tâm`
  * Kết quả kỳ vọng: \(f'(1) \approx 2\).
* **Hình minh họa:**
  * *Phương pháp xấp xỉ tiến O(h)*

    ![Minh họa Phương pháp xấp xỉ tiến](image/xap_xi_tien_O(h).png)
   
  * *Phương pháp xấp xỉ tiến O(h2)*

    ![Minh họa Phương pháp xấp xỉ tiến](image/xap_xi_tien_O(h2).png)

  * *Phương pháp xấp xỉ lùi O(h)*

    ![Minh họa Phương pháp xấp xỉ lùi](image/xap_xi_lui_O(h).png)
 
  * *Phương pháp xấp xỉ lùi O(h2)*

    ![Minh họa Phương pháp xấp xỉ lùi](image/xap_xi_lui_O(h2).png)

  * *Phương pháp xấp xỉ trung tâm O(h)*

    ![Minh họa Phương pháp xấp xỉ trung tâm](image/xap_xi_trung_tam_O(h).png)
 
  * *Phương pháp xấp xỉ trung tâm O(h2)*

    ![Minh họa Phương pháp xấp xỉ trung tâm](image/xap_xi_trung_tam_O(h2).png)


---

### 3.5. Tab Tích phân (Tính gần đúng tích phân xác định)

* **Chức năng:** Tính gần đúng tích phân \(\int_a^b f(x)\,dx\) từ biểu thức hàm số hoặc bảng dữ liệu rời rạc bằng 3 phương pháp: **Hình thang**, **Simpson 1/3** và **Simpson 3/8**. Hỗ trợ nhập cận tích phân, số đoạn chia và trực quan hóa vùng diện tích tích phân trên đồ thị.
* **Dữ liệu chạy thử mẫu:**
  * Hàm số: `x^2`
  * Cận tích phân: `0 3` | Số đoạn chia: `6`
  * Phương pháp: `Simpson 1/3`
  * Kết quả kỳ vọng: \(I \approx 9\).
* **Hình minh họa:**
  * *Phương pháp Hình thang*

    ![Minh họa Phương pháp Hình thang](image/tp_hinh_thang.png)

  * *Phương pháp Simpson 1/3*

    ![Minh họa Phương pháp Simpson 1/3](image/tp_simpson13.png)

  * *Phương pháp Simpson 3/8*

    ![Minh họa Phương pháp Simpson 3/8](image/tp_simpson38.png)

---


## 4. Quy tắc nhập liệu cần lưu ý

1. **Nhập biểu thức hàm số:**
   * Sử dụng biến độc lập `x`.
   * Hỗ trợ các hàm toán học chuẩn của MATLAB như `sin(x)`, `cos(x)`, `exp(x)`, `log(x)`, `sqrt(x)`, `abs(x)`.
   * Hàm `log(x)` tương ứng với logarit tự nhiên \(\ln x\).
   * Có thể nhập biểu thức theo cú pháp thông thường, ví dụ: `x^3 - 2*x`. Chương trình sẽ tự động chuyển đổi sang phép toán mảng (`.^`, `.*`, `./`).

2. **Nhập dãy số liệu:**
   * Áp dụng cho dữ liệu `x`, `y` và cận tích phân `[a b]`.
   * Các phần tử có thể được phân cách bằng dấu cách (`1 2 3 4`), dấu phẩy (`1, 2, 3, 4`) hoặc đặt trong ngoặc vuông (`[1 2 3 4]`).

3. **Điều kiện dữ liệu:**
   * **Phương pháp Chia đôi:** Hai giá trị \(f(a)\) và \(f(b)\) phải trái dấu.
   * **Hồi quy Hàm mũ và Mũ cơ số \(e\):** Dữ liệu \(y\) phải dương để thực hiện phép biến đổi logarit.
   * **Hồi quy Logarit:** Dữ liệu \(x\) phải dương.
   * **Đạo hàm số:** Khi tính từ bảng dữ liệu, các điểm lân cận cần thiết cho công thức xấp xỉ phải tồn tại trong bảng dữ liệu đã nhập.
   * **Tích phân Simpson 1/3:** Số đoạn chia \(N\) phải là số chẵn.
   * **Tích phân Simpson 3/8:** Số đoạn chia \(N\) phải chia hết cho 3.
   * **Nội suy và Hồi quy:** Số lượng phần tử của hai dãy dữ liệu `x` và `y` phải bằng nhau.
