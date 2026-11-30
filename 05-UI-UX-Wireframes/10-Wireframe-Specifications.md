# 10. Wireframe Specifications & UI/UX Architecture (Đặc tả Giao diện & Luồng Màn hình)

> **Mã tài liệu**: `BA-GTDH-10`  
> **Phiên bản**: `1.0`  
> **Giai đoạn BABOK**: Requirements Analysis and Design Definition (Interface Analysis & Prototype Design)  
> **Nguyên mẫu Tương tác (Interactive HTML Prototype)**: [interactive-prototype.html](file:///d:/Project/Trust%20&%20Dispute%20Hub/05-UI-UX-Wireframes/interactive-prototype.html)  
> **Mục đích**: Đặc tả luồng điều hướng màn hình (Screen Navigation Flow), bố cục giao diện, quy tắc kiểm tra trường dữ liệu (Field Validation Rules) và cơ chế phân quyền hiển thị dữ liệu nhạy cảm (`PII Masking & Unmasking Audit`) cho **3 màn hình trọng tâm** của hệ thống.

---

## 1. Sơ đồ Luồng Điều hướng Màn hình (UI Screen Navigation Flow)

### 💡 Góc học tập BA & IT: Tại sao phải có Screen Flow trước khi đưa Wireframe cho Frontend Dev?
Khi làm việc với Frontend Developer (React/Vue/Next.js), một tấm ảnh chụp màn hình tĩnh là không đủ. Lập trình viên cần biết:
1. **State-Driven UI**: Khi người dùng chọn một giá trị ở Dropdown A (ví dụ: chọn loại yêu cầu `Khôi phục tài khoản` hoặc khi Backend trả về cờ `age_group = UNDER_16`), những khối giao diện (Components) nào sẽ **Ẩn đi (`hidden`)**, **Hiện ra (`visible`)**, hoặc **Khóa cứng (`disabled`)**?
2. **Role-Based UI Rendering**: Cùng một màn hình Chi tiết Ca (`SCR-02`), nếu đăng nhập bằng quyền `ROLE_CS_AGENT` thì nút `Phê duyệt` bị khóa khi gặp cờ đỏ `RMT_RECALL`, còn nếu đăng nhập bằng quyền `ROLE_TRUST_SAFETY` thì hiện thêm tab `Đồ thị Liên kết (Link Graph)` và nút `👁️ Giải mã xem PII gốc (30s)`.

```mermaid
flowchart TB
    subgraph Screen1["MÀN HÌNH 1: CỔNG NGƯỜI CHƠI (PLAYER PORTAL - SCR-01)"]
        S1_SEL["1.1 Chọn Loại Yêu cầu:\n- Hoàn tiền IAP\n- Khôi phục Tài khoản\n- Báo cáo Lừa đảo"]
        S1_AGE{"Kiểm tra KYC NĐ 147:\nage_group == UNDER_16?"}
        S1_OTP["1.2 Modal Xác thực OTP Giám hộ\n(Gửi SMS tới SĐT Cha/Mẹ - BR-REC-03)"]
        S1_FORM["1.3 Form Động + Lọc Luhn 16 số thẻ PAN\n+ Checkbox Consent Luật BVDLCN 91/2025"]
        S1_TRACK["1.4 Thanh Tiến trình Case Tracker\n(4 bước thời gian thực + ETA)"]
    end

    subgraph Screen2["MÀN HÌNH 2: BÀN LÀM VIỆC QUẢN LÝ CA 360° (AGENT WORKSPACE - SCR-02)"]
        S2_QUEUE["2.1 Hàng đợi Ca thông minh:\nLọc theo SLA Countdown, VIP, Quarantined"]
        S2_EV["2.2 Khung Bằng chứng Tự động (< 3s):\n- Dòng thời gian Nạp -> Giao đồ -> Tiêu thụ (CR%)\n- Huy hiệu khớp KYC NĐ 147 (Masked PII)\n- Điểm kép: Ownership Score vs. RMT Anomaly Score"]
        S2_GRAPH["2.3 Đồ thị Liên kết Lừa đảo (Account Link Graph):\nHiển thị cụm Acc Lure -> Mule -> Vault"]
        S2_UNMASK["2.4 Modal Giải mã PII 30 giây:\nChọn Reason Code -> Ghi Immutable Audit Log"]
        S2_ACT["2.5 Thanh Hành động theo Khuyến nghị Rule Engine:\n- Duyệt Rollback & Hoàn tiền\n- Xuất gói Kháng cáo Google Play / Visa\n- Khóa cụm Lừa đảo & Hoàn trả vật phẩm"]
    end

    subgraph Screen3["MÀN HÌNH 3: DASHBOARD KPI & GIÁM SÁT RỦI RO (OPS & COMPLIANCE - SCR-03)"]
        S3_VAMP["3.1 Đồng hồ đo Visa VAMP Ratio:\nHiển thị mức 0.62% vs Cảnh báo 0.8% / 1.0% / Trần 1.5%"]
        S3_KPI["3.2 Biểu đồ KPI Vận hành:\nMTTR 3 luồng, Chargeback Win-rate (68%), Tỷ lệ Auto"]
        S3_CFG["3.3 Bảng Cấu hình Tham số Rule Engine & Nhật ký Audit Log SHA-256"]
    end

    S1_SEL --> S1_AGE
    S1_AGE -- "Dưới 16 tuổi" --> S1_OTP --> S1_FORM
    S1_AGE -- ">= 16 tuổi" --> S1_FORM
    S1_FORM --> S1_TRACK
    S1_FORM -. "Tạo ca & Trigger Auto-Evidence" .-> S2_QUEUE
    S2_QUEUE --> S2_EV & S2_GRAPH --> S2_ACT
    S2_EV -. "Bấm 👁️ Xem PII gốc" .-> S2_UNMASK
    S2_ACT -. "Cập nhật chỉ số thời gian thực" .-> S3_VAMP & S3_KPI & S3_CFG
```

---

## 2. Đặc tả Chi tiết Màn hình 1: Cổng Tiếp nhận & Tra cứu Người chơi (`SCR-01: Player Trust & Dispute Portal`)

### 2.1. Bảng Đặc tả Thành phần Giao diện & Quy tắc Kiểm tra (Field Specs & Validation Rules)

| Mã Phần tử | Tên Thành phần UI | Loại Control | Điều kiện Hiển thị (`Visibility`) | Quy tắc Kiểm tra Đầu vào & Xử lý Bảo mật (`Validation & Security Rules`) |
| :---: | :--- | :---: | :--- | :--- |
| **`UI-01.1`** | Bộ chọn Loại Yêu cầu (`Case Type Selector`) | 3 Radio Cards | Luôn hiển thị | Bắt buộc chọn 1 trong 3: `REFUND` (Hoàn tiền & Sự cố nạp), `ACCOUNT_RECOVERY` (Khôi phục tài khoản), `SCAM_REPORT` (Báo cáo lừa đảo). |
| **`UI-01.2`** | Cảnh báo & Ô nhập OTP Người giám hộ (`Guardian OTP Banner`) | Alert Box + 6-digit OTP Input | Chỉ hiển thị khi `player.age_group == 'UNDER_16'` (`BR-REC-03`) | Hiển thị rõ: *"Tài khoản người chơi dưới 16 tuổi theo Nghị định 147/2024/NĐ-CP. Đã gửi mã OTP tới SĐT Người giám hộ `0912***789`"*. Nếu chưa xác thực đúng 6 số OTP, nút `Gửi yêu cầu` bị `disabled`. |
| **`UI-01.3`** | Danh sách Giao dịch Nạp Gần nhất (`1-Click Transaction Picker`) | Selectable Table / Dropdown | Chỉ hiển thị khi `caseType == 'REFUND'` | Tự động nạp 5 giao dịch `SETTLED` trong 90 ngày qua của người chơi (`US-02`). Nếu nhập tay mã đơn ngoài, kiểm tra Regex `^GPA\.\d{4}-\d{4}-\d{4}-\d{5}` hoặc `^VPAY-` (`BR-INT-01`). |
| **`UI-01.4`** | Khung Thông tin Chứng minh Chủ sở hữu (`Ownership Proof Fields`) | Text Inputs | Chỉ hiển thị khi `caseType == 'ACCOUNT_RECOVERY'` | Gồm: `SĐT đăng ký gốc NĐ 147`, `4 số cuối CCCD`, `Dòng máy đăng ký đầu tiên`. Dữ liệu gửi lên được băm `SHA-256` để đối chiếu ngầm với `player_kyc_profiles` (`BR-REC-01`). |
| **`UI-01.5`** | Trường Tài khoản Nghi phạm & Phân loại Lừa đảo | Text Input + Dropdown | Chỉ hiển thị khi `caseType == 'SCAM_REPORT'` | Gồm: `Tên nhân vật / ID kẻ lừa đảo`, `Hình thức lừa đảo` (`Giả mạo Admin`, `Link Phishing`, `Lừa mua bán RMT`). Nếu chọn `Lừa mua bán RMT`, hiển thị ngay hộp cảnh báo pháp lý Nghị định 147/2024 (`BR-SCM-04`). |
| **`UI-01.6`** | Ô Mô tả Chi tiết có Bộ lọc Che Số thẻ Tự động (`PCI-Safe Textarea`) | Textarea (`max 1000 chars`) | Luôn hiển thị | Gắn sự kiện `onInput / onBlur`: Tự động chạy Regex phát hiện chuỗi 13–19 chữ số thẻ ngân hàng và thay thế tức thời trên màn hình thành `[REDACTED-CARD-PCI-DSS]` kèm thông báo bảo vệ thẻ (`BR-CMP-04`). |
| **`UI-01.7`** | Checkbox Đồng thuận Xử lý Dữ liệu Cá nhân (`PDPD Consent`) | Checkbox | Luôn hiển thị | Bắt buộc tích chọn (`required = true`) theo **Luật BVDLCN 91/2025/QH15 & Nghị định 356/2025/NĐ-CP** (`BR-CMP-01`). |
| **`UI-01.8`** | Thanh Theo dõi Tiến độ Ca (`Live Case Tracker`) | 4-Step Progress Stepper | Hiển thị sau khi gửi hoặc ở Tab Tra cứu | Hiển thị 4 mốc: `1. Đã tiếp nhận` $\rightarrow$ `2. Gom bằng chứng & Khóa bảo vệ (<3s)` $\rightarrow$ `3. Đang thẩm định / Kháng cáo` $\rightarrow$ `4. Kết quả & Phản hồi`. |

---

## 3. Đặc tả Chi tiết Màn hình 2: Bàn làm việc Quản lý Ca 360° (`SCR-02: Agent 360° Case Workspace`)

Màn hình này được thiết kế theo bố cục **3 cột (3-Pane Split Layout)** tối ưu cho màn hình Desktop của nhân viên CSKH, Kế toán đối soát và chuyên viên Trust & Safety:

1. **Cột Trái (25% chiều rộng) — Hàng đợi Ca thông minh (`Smart SLA Queue`)**:
   - Bộ lọc nhanh theo Phân hệ: `Tất cả`, `Hoàn tiền & Chargeback`, `Khôi phục Tài khoản`, `Lừa đảo (Quarantined)`.
   - Mỗi thẻ ca hiển thị: Mã ca (`CASE-2026-xxxx`), Huy hiệu Loại ca, Nhãn `🌟 VIP` hoặc `🔒 QUARANTINED 24H`, và **Đồng hồ đếm ngược SLA (`SLA Timer`)** đổi màu tự động (Xanh: `< 75%`, Vàng: `75%–90%`, Đỏ nhấp nháy: `> 90%`).
2. **Cột Giữa (45% chiều rộng) — Hồ sơ Bằng chứng Tự động 360° & Đồ thị Liên kết (`Auto-Evidence & Link Graph`)**:
   - **Khối A — Thông tin Người chơi & KYC Nghị định 147 (`Default Masked PII`)**:
     - Hiển thị Họ tên `Ngô Văn C*`, SĐT `038***887`, CCCD `079200****99`, Nhóm tuổi `ADULT` (hoặc `UNDER_16` kèm trạng thái `✅ Đã xác thực OTP Giám hộ`).
     - Hiển thị các **Huy hiệu Đối chiếu Tự động ở Backend**: `✅ SĐT Gốc NĐ 147: Khớp 100%`, `✅ CCCD: Khớp 100%`, `⚠️ Thiết bị hiện tại: Khác tỉnh/thành (Đà Nẵng vs TP.HCM)`.
     - Nút **`👁️ Giải mã PII gốc (30s)`**: Khi bấm vào sẽ mở Modal yêu cầu chọn `Mã lý do (Reason Code)`, ghi ngay 1 dòng vào bảng `Immutable Audit Log` và đếm ngược 30 giây trước khi tự động che lại (`BR-CMP-03`).
   - **Khối B — Dòng thời gian Giao dịch & Tiêu thụ Vật phẩm (`Transaction & Consumption Timeline`)**:
     - Hiển thị rõ: `Thanh toán thành công` $\rightarrow$ `Đã giao 10.000 Kim Cương (DELIVERED)` $\rightarrow$ `Tỷ lệ tiêu thụ CR = 100% (Đã quay Gacha hết lúc 14:28:10)` $\rightarrow$ `Trạng thái đồng bộ Google Play Review Refund API: ✅ Đã gửi CONSUMED`.
   - **Khối C — Đồ thị Liên kết Tài khoản Lừa đảo (`Interactive Account Link Graph`)**:
     - Hiển thị trực quan mạng lưới các nút tài khoản nối với nhau qua cạnh `SHARED_DEVICE (DEV-EMU-LD666)`, `SHARED_IP_SUBNET` và `UNBALANCED_ASSET_FLOW` (`PLY-9991 [Acc đi lừa]` $\rightarrow$ `PLY-9992/9993 [Acc Mule]` $\rightarrow$ `PLY-9999 [Acc Kho chứa 85.000 KC]`).
3. **Cột Phải (30% chiều rộng) — Hộp Khuyến nghị Rule Engine & Quyết định (`Rule Engine Copilot & Actions`)**:
   - Hiển thị **Điểm số Định lượng** (ví dụ: `Ownership Score: 95/100` vs. `RMT Anomaly Score: 82/100 - CẢNH BÁO BÁN NICK ĐÒI LẠI!`).
   - Hiển thị **Quyết định Khuyến nghị của Bảng Quyết định (`DT-REF-01` / `DT-REC-01`)** kèm giải thích từng điều kiện khớp.
   - Các nút hành động ngữ cảnh:
     - Với ca Hoàn tiền/Chargeback: `Phê duyệt Rollback & Hoàn tiền`, `Xuất gói Kháng cáo Representment (PDF/JSON)`, `Đồng bộ Google Play Review Refund API`.
     - Với ca Khôi phục tài khoản: `Khôi phục về SĐT Gốc NĐ 147` (Bị khóa cứng đối với CSKH nếu dính cờ đỏ `RC3 - RMT Recall`!), `Chuyển Trust & Safety / Khóa vi phạm RMT`.
     - Với ca Lừa đảo: `Khóa Cụm 4 Tài khoản (Cluster Ban) & Thu hồi Vật phẩm trả Nạn nhân`.

---

## 4. Đặc tả Chi tiết Màn hình 3: Dashboard KPI, Cảnh báo Visa VAMP & Kiểm toán (`SCR-03: Operations, VAMP & Compliance Dashboard`)

1. **Khu vực 1 — Đồng hồ Giám sát Ngưỡng Visa VAMP Thời gian thực (`Visa VAMP Ratio Monitor`)**:
   - Hiển thị công thức trực quan: $\frac{\text{TC40 Fraud (42)} + \text{TC15 Disputes (32)}}{\text{Settled Visa CNP Transactions (12.000)}} = \mathbf{0,62\%}$.
   - Thanh thước đo màu (Gauge Bar) chia 4 vùng rõ rệt:
     - `0.00% – 0.79%`: 🟢 **An toàn** (Hiện tại: `0.62%` — Đạt mục tiêu `< 0.65%`).
     - `0.80% – 0.99%`: 🟡 **Cảnh báo Vàng** (Tự động gợi ý `Proactive Refund`).
     - `1.00% – 1.49%`: 🔴 **Cảnh báo Đỏ** (Tự động bật `3DS2 bắt buộc`).
     - `>= 1.50%`: ⬛ **Ngưỡng phạt Visa APAC (01/04/2026)**.
   - Cho phép người dùng bấm nút **Mô phỏng Biến động VAMP (Simulate Spike)** ngay trên Prototype để xem hệ thống kích hoạt banner Cảnh báo Vàng/Đỏ như thế nào.
2. **Khu vực 2 — 4 Thẻ Chỉ số KPI Chiến lược (`BO-01`..`BO-05`)**:
   - **MTTR Hoàn tiền**: `4.2 giờ` (Giảm từ `72 giờ` AS-IS; 66% ca xử lý tự động `< 5 phút`).
   - **Tỷ lệ Thắng Kháng cáo Chargeback (Win-rate)**: `68.4%` (Tăng từ `18%` AS-IS; tiết kiệm `480 triệu VNĐ/tháng`).
   - **Độ chính xác Khôi phục Tài khoản**: `97.2%` (Chặn đứng 19 vụ chủ cũ bán nick rồi báo mất đòi lại trong tháng).
   - **Tuân thủ Pháp lý & SLA**: `99.4% đúng hạn SLA` · `100% ca <16 tuổi có OTP Giám hộ (NĐ 147)` · `0 bản ghi lưu Full PAN (PCI DSS v4.0.1)`.
3. **Khu vực 3 — Bảng Nhật ký Kiểm toán Bất biến (`Immutable Audit Log — Luật BVDLCN 91/2025`)**:
   - Hiển thị trực tiếp các bản ghi kiểm toán theo thời gian thực (bao gồm cả các bản ghi mới sinh ra khi bạn bấm nút `👁️ Giải mã PII` hoặc bấm `Xử lý ca` ở Màn hình 2!), kèm mã băm **`SHA-256 Hash Chain Verified`**.
