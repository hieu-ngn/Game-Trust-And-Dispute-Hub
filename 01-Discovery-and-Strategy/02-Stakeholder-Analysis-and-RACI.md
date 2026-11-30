# 02. Stakeholder Analysis & RACI Matrix (Phân tích Bên liên quan & Ma trận RACI)

> **Mã tài liệu**: `BA-GTDH-02`  
> **Phiên bản**: `1.0`  
> **Giai đoạn BABOK**: Business Analysis Planning & Monitoring / Elicitation Preparation  
> **Mục đích**: Xác định đầy đủ các bên liên quan, mức độ ảnh hưởng, xung đột lợi ích giữa các phòng ban, ánh xạ sang mô hình Phân quyền Kỹ thuật (RBAC) và phân định trách nhiệm RACI cho 20 hoạt động cốt lõi của hệ thống.

---

## 1. Hồ sơ Chi tiết 7 Nhóm Stakeholder (Stakeholder Profiles)

Dựa trên bối cảnh nhà phát hành **VinaPlay Studio**, hệ thống có 7 nhóm Stakeholder chính (được chia thành 3 lớp: *Bên ngoài / Người yêu cầu*, *Vận hành trực tiếp*, và *Giám sát / Đối tác*):

| Mã SH | Tên Stakeholder | Nhóm / Phân loại | Vai trò trong Hệ thống (System Role) | Mối quan tâm & Động lực chính (Key Drivers & KPIs) | Nỗi đau Hiện tại (AS-IS Pain Points) |
| :---: | :--- | :---: | :--- | :--- | :--- |
| **`SH-01`** | **Người chơi & Người giám hộ** (Players & Legal Guardians) | External / Requester | `ROLE_PLAYER`<br>`ROLE_GUARDIAN` | - Nhận lại tiền nhanh khi giao dịch lỗi.<br>- Lấy lại tài khoản bị hack mà không bị mất đồ.<br>- Tố cáo kẻ lừa đảo và biết rõ yêu cầu đang ở bước nào. | - Gửi ticket xong như "ném đá ao bèo", không biết trạng thái.<br>- Phải gửi lại cùng một bộ ảnh hóa đơn, CCCD nhiều lần khi chuyển từ CSKH sang Kế toán.<br>- Phụ huynh có con `< 16 tuổi` nạp nhầm hoặc bị mất nick không có luồng xác minh riêng. |
| **`SH-02`** | **Nhân viên CSKH** (Customer Support Tier 1 & Tier 2) | Internal / Operational | `ROLE_CS_AGENT`<br>`ROLE_CS_LEAD` | - Giảm thời gian xử lý mỗi ca (AHT).<br>- Giữ điểm hài lòng người chơi (CSAT >= 85%).<br>- Có kịch bản (Playbook) và gợi ý rõ ràng để không bị phạt QA. | - Phải mở 4 tab khác nhau (Web Admin Game, Cổng nạp, DB KYC, Excel) để tra 1 người chơi.<br>- Không có thước đo chuẩn thế nào là "đủ bằng chứng chủ tài khoản" $\rightarrow$ mỗi ca trực quyết định một kiểu.<br>- Bị người chơi chửi khi ca kẹt ở bên Kế toán hoặc Trust & Safety. |
| **`SH-03`** | **Kế toán Đối soát** (Finance & Reconciliation Specialist) | Internal / Operational | `ROLE_FINANCE` | - Kháng cáo (Representment) thắng các ca Chargeback.<br>- Đảm bảo 100% ca tranh chấp được phản hồi trước hạn của Google Play / Ngân hàng.<br>- Đối soát khớp doanh thu thực nhận và vật phẩm đã thu hồi. | - Gom bằng chứng thủ công (phải nhờ IT hoặc CSKH chụp log nhân vật đã tiêu Kim cương).<br>- Thường xuyên trễ hạn phản hồi (chỉ có 7–14 ngày làm việc tùy cổng).<br>- Chưa kết nối dữ liệu với **Google Play Review Refund API** dẫn đến thua oan các ca sau 03/08/2026. |
| **`SH-04`** | **Chuyên viên Trust & Safety** (Fraud & Abuse Investigator) | Internal / Operational | `ROLE_TRUST_SAFETY` | - Phát hiện nhanh và khóa kịp thời các tài khoản lừa đảo trước khi vật phẩm bị tẩu tán.<br>- Triệt phá cả "chùm" tài khoản (Mule network) thay vì chỉ khóa 1 acc lẻ.<br>- Phân biệt đúng nạn nhân bị hack và kẻ bán acc rồi báo mất (RMT Recall). | - Báo cáo lừa đảo nằm rời rạc từng ticket; chỉ khi có 10-20 người cùng kêu mới biết có 1 kẻ lừa đảo.<br>- Không có công cụ nhìn thấy liên kết trùng Device ID, IP hay luồng chuyển đồ giữa các tài khoản.<br>- Khóa nhầm người mua tài khoản ngay tình hoặc trả nhầm tài khoản cho kẻ vừa bán acc xong. |
| **`SH-05`** | **Pháp chế & Tuân thủ / DPO** (Legal, Compliance & Data Protection Officer) | Internal / Governance | `ROLE_COMPLIANCE_DPO` | - Đảm bảo tuân thủ **Nghị định 147/2024/NĐ-CP** (xác thực SĐT, quản lý trẻ vị thành niên).<br>- Tuân thủ **Luật BVDLCN 91/2025/QH15 & NĐ 356/2025/NĐ-CP**.<br>- Đạt chuẩn **PCI DSS v4.0.1** (không lộ dữ liệu thẻ) và sẵn sàng hồ sơ khi cơ quan công an yêu cầu phối hợp điều tra các vụ lừa đảo lớn. | - Nhân viên CSKH/Kế toán tải file chứa đầy đủ SĐT, CCCD, ảnh sao kê thẻ về máy cá nhân.<br>- Không có Nhật ký kiểm toán (Audit Log) thống nhất để biết ai đã xem/sửa thông tin nhạy cảm của người chơi.<br>- Lo ngại hệ thống vô tình bị coi là "trung gian bảo hộ mua bán tài khoản/vật phẩm ảo". |
| **`SH-06`** | **Quản lý Vận hành** (Head of Game Operations / Product Owner) | Internal / Executive | `ROLE_OPS_MANAGER` | - Giữ tỷ lệ **Visa VAMP < 0,65%** (tuyệt đối không chạm ngưỡng phạt 1,5% APAC).<br>- Cân bằng giữa bảo vệ doanh thu và giữ chân người chơi VIP (Whales).<br>- Tối ưu năng suất đội ngũ vận hành. | - Không có Dashboard thời gian thực; cuối tháng nhận báo cáo từ cổng thanh toán thì tỷ lệ chargeback đã tăng vọt.<br>- Khi muốn đổi chính sách hoàn tiền (ví dụ: siết chặt sau sự kiện lớn) phải họp phổ biến thủ công và mất cả tuần để nhân viên làm quen. |
| **`SH-07`** | **Đối tác Thanh toán & Store** (Google Play, Apple App Store, Visa/Acquirer, Ví điện tử) | External / Partner | `SYSTEM_INTEGRATION_PARTNER` | - Nhận phản hồi tranh chấp và bằng chứng đúng cấu trúc JSON/PDF chuẩn, đúng hạn.<br>- Giảm tỷ lệ gian lận trên toàn mạng lưới thanh toán. | - Mỗi kênh có quy chuẩn bằng chứng và hạn SLA khác nhau (Google Play Review Refund API dùng cấu trúc trường khác với hồ sơ kháng cáo Visa TC15). |

---

## 2. Bản đồ Quyền lực – Mức độ Quan tâm (Power / Interest Grid)

### 💡 Góc học tập BA & IT: Cách đọc và ứng dụng Sơ đồ Quadrant Chart
Trong BABOK, **Power/Interest Grid** giúp BA quyết định chiến lược giao tiếp và thiết kế:
- **Góc phần tư thứ nhất (High Power, High Interest — Manage Closely)**: Đây là những người có quyền **chặn Go-live (Veto Power)** hoặc là người quyết định ngân sách và quy tắc cốt lõi. Trong dự án này, **Quản lý Vận hành**, **Pháp chế (DPO)** và **Kế toán Đối soát / Trust & Safety Lead** nằm ở đây. Nếu thiết kế tính năng mà vi phạm Luật BVDLCN hoặc PCI DSS, Pháp chế sẽ chặn dự án ngay lập tức.
- **Góc phần tư thứ tư (Low Power, High Interest — Keep Informed & Empower)**: **Nhân viên CSKH** và **Người chơi** có quyền lực tổ chức thấp hơn nhưng lại sử dụng hệ thống hàng ngày. Nếu UX của màn hình Quản lý ca quá rườm rà, CSKH sẽ chống đối ngầm (quay lại dùng Excel).

```mermaid
quadrantChart
    title Ma tran Quyen luc - Muc do Quan tam (Stakeholder Power / Interest Grid)
    x-axis "Muc do Quan tam Thap (Low Interest)" --> "Muc do Quan tam Cao (High Interest)"
    y-axis "Quyen luc Thap (Low Power)" --> "Quyen luc Cao (High Power)"
    quadrant-1 "Quan ly Chat che (Manage Closely)"
    quadrant-2 "Giu Hai long (Keep Satisfied)"
    quadrant-3 "Theo doi Toi thieu (Monitor)"
    quadrant-4 "Thong tin & Toi uu UX (Keep Informed)"
    "SH-06: Quan ly Van hanh": [0.88, 0.90]
    "SH-05: Phap che & DPO": [0.78, 0.86]
    "SH-03: Ke toan Doi soat": [0.85, 0.72]
    "SH-04: Trust & Safety": [0.82, 0.68]
    "SH-07: Google Play & Visa Acquirer": [0.30, 0.92]
    "SH-02: Nhan vien CSKH": [0.92, 0.40]
    "SH-01: Nguoi choi & Giam ho": [0.75, 0.30]
```

---

## 3. Phân tích Xung đột Lợi ích & Giải pháp Thiết kế Kỹ thuật (Stakeholder Conflict Resolution)

Điểm cốt lõi của đề bài nhấn mạnh: *"Điểm khó của nghiệp vụ nằm ở sự giằng co: phải xử lý nhanh để giữ người chơi, nhưng phải đủ bằng chứng để không hoàn tiền nhầm hoặc trả tài khoản nhầm người."*

Là một **IT BA**, chúng ta không giải quyết xung đột bằng lời nói suông mà phải hóa giải nó bằng **Kiến trúc Quy tắc (Rule Engine) và Thiết kế Hệ thống**:

| Xung đột Nghiệp vụ (Conflict) | Bên A (Ưu tiên Tốc độ / Trải nghiệm) | Bên B (Ưu tiên Kiểm soát / Tuân thủ) | Giải pháp Hóa giải bằng Thiết kế Hệ thống (BA & IT Architectural Resolution) |
| :--- | :--- | :--- | :--- |
| **1. Tốc độ hoàn tiền vs. Rủi ro thất thoát (Friendly Fraud)** | **Người chơi & CSKH**: Muốn hoàn tiền ngay trong vài giờ để người chơi không bỏ game hoặc đánh giá 1 sao trên Store. | **Kế toán Đối soát**: Muốn giữ lại kiểm tra kỹ log tiêu thụ vật phẩm vì sợ người chơi đã tiêu hết Kim cương rồi vẫn được hoàn tiền. | **Thiết kế Phân luồng Tự động theo Điểm Rủi ro (Risk-based Triage) + Real-time Inventory Lock**:<br>- Hệ thống tự động gọi API sang Game Server kiểm tra trong `< 2 giây`.<br>- Nếu `delivery_status = FAILED` hoặc (`consumption_ratio = 0%` VÀ `prior_refund_count = 0` VÀ `amount <= 200.000đ`): Hệ thống **Tự động thu hồi vật phẩm (Rollback) + Duyệt hoàn tiền ngay lập tức (< 5 phút)**.<br>- Nếu `consumption_ratio > 0%`: Tự động chặn hoàn tiền nhanh, đóng gói log tiêu thụ đẩy sang **Google Play Review Refund API** hoặc chuyển Kế toán kháng cáo. |
| **2. Khôi phục tài khoản nhanh vs. Chiêu trò "Bán nick rồi báo hack đòi lại"** | **Người chơi & CSKH**: Muốn cấp lại mật khẩu/SĐT ngay khi người gửi đọc đúng SĐT đăng ký ban đầu và CCCD. | **Trust & Safety**: Cảnh báo rằng kẻ bán nick chính là chủ gốc nên nắm toàn bộ SĐT/CCCD ban đầu; trả ngay sẽ tiếp tay cho lừa đảo RMT. | **Thiết kế Thuật toán Đối chiếu Đa chiều (Original Owner Score vs. RMT Anomaly Signal)**:<br>- Không chỉ nhìn KYC tĩnh (SĐT/CCCD theo NĐ 147), Rule Engine tự động quét **Tín hiệu Mua bán tài khoản (RMT Signals)**: Thay đổi đồng loạt SĐT + Email + Thiết bị sang tỉnh/thành phố khác ngay sau khi có biến động kết bạn/chat hoặc đổi mật khẩu chủ động mà không có log bruteforce.<br>- Nếu `KYC_Match = High` nhưng `RMT_Signal = High`: Hệ thống tự động gắn cờ **`SUSPECTED_RMT_RECALL`**, tạm khóa giao dịch tài khoản và chuyển thẳng cho **Trust & Safety** thẩm định, không cho CSKH Tier 1 tự trả nick. |
| **3. Tra cứu thông tin360° cho CSKH vs. Bảo vệ dữ liệu cá nhân (Luật BVDLCN 91/2025)** | **Nhân viên CSKH**: Muốn nhìn thấy toàn bộ SĐT, CCCD, Họ tên, IP, Thẻ nạp trên 1 màn hình để đối chiếu nhanh với người chơi. | **Pháp chế (DPO)**: Cấm hiển thị tràn lan dữ liệu cá nhân nhạy cảm (PII) và cấm lưu số thẻ ngân hàng (PCI DSS v4.0.1). | **Thiết kế Cơ chế Field-Level Masking & Just-in-Time Unmasking Audit**:<br>- Trên giao diện 360°, Hệ thống so khớp tự động ở tầng Backend và hiển thị trạng thái kết quả bằng Badge: `✅ SĐT Khớp 100% với KYC NĐ 147`, `✅ CCCD Khớp` mà CSKH **không cần nhìn thấy chuỗi số thật**.<br>- Dữ liệu hiển thị mặc định bị che: `098***123`, `079201***89`, Thẻ `VISA **** 4242`.<br>- Khi thật sự cần xem (ví dụ gọi điện xác minh), nhân viên có quyền bấm nút `👁️ Hiển thị (30s)` $\rightarrow$ Hệ thống bắt chọn lý do và ghi ngay 1 dòng bất biến vào bảng `audit_logs`. |

---

## 4. Ma trận Phân quyền Truy cập Kỹ thuật (RBAC Permission Matrix)

Bảng dưới đây kết nối trực tiếp kết quả Phân tích Stakeholder với thiết kế **Role-Based Access Control (RBAC)** trong Cơ sở dữ liệu và Giao diện:

| Phân hệ / Thao tác Hệ thống | Người chơi / Giám hộ (`PLAYER`) | CSKH Tier 1/2 (`CS_AGENT`) | Kế toán Đối soát (`FINANCE`) | Trust & Safety (`TRUST_SAFETY`) | Pháp chế / DPO (`COMPLIANCE`) | Quản lý Vận hành (`OPS_MANAGER`) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| Gửi yêu cầu mới & Tải lên bằng chứng | ✅ (Chỉ ca của mình) | ✅ (Tạo hộ ca) | ❌ | ❌ | ❌ | ❌ |
| Xem danh sách & Chi tiết ca (Case 360°) | ✅ (Trạng thái rút gọn) | ✅ (Tất cả ca CS) | ✅ (Ca Refund / Chargeback) | ✅ (Ca Scam / RMT / ATO) | ✅ (Read-only toàn bộ) | ✅ (Read-only toàn bộ) |
| Xem dữ liệu PII đã che (`Masked PII`) | ✅ (Của mình) | ✅ | ✅ | ✅ | ✅ | ✅ |
| **Giải mã xem PII gốc (`Unmask PII - Ghi Audit Log`)** | ❌ | ⚠️ (Chỉ CS Tier 2 / Lead) | ❌ (Không cần xem CCCD) | ✅ (Phục vụ điều tra) | ✅ (Phục vụ thanh tra) | ❌ |
| Phê duyệt Hoàn tiền rủi ro thấp / Lỗi giao hàng | ❌ | ✅ (`<= 500.000đ`) | ✅ (Mọi hạn mức) | ❌ | ❌ | ✅ (Hạn mức đặc biệt VIP) |
| Xuất gói kháng cáo Chargeback & Đẩy API Store | ❌ | ❌ | ✅ | ❌ | ❌ | ❌ |
| Thực thi đổi SĐT/Email khôi phục tài khoản | ❌ | ✅ (Ca chuẩn, không dính cờ RMT) | ❌ | ✅ (Ca phức tạp / ATO) | ❌ | ❌ |
| Xem Đồ thị liên kết (Link Graph) & Khóa cụm tài khoản | ❌ | ❌ (Chỉ xem cờ cảnh báo) | ❌ | ✅ (Toàn quyền Freeze/Ban) | ✅ (Read-only) | ✅ (Xem báo cáo) |
| Cấu hình ngưỡng Rule Engine & Cảnh báo VAMP | ❌ | ❌ | ❌ | ⚠️ (Đề xuất quy tắc) | ❌ | ✅ (Phê duyệt áp dụng) |
| Tra cứu & Xuất Nhật ký Kiểm toán (`Immutable Audit Log`) | ❌ | ❌ | ❌ | ❌ | ✅ (Độc quyền xuất báo cáo) | ✅ (Chỉ xem) |

---

## 5. Ma trận Phân định Trách nhiệm RACI (RACI Matrix)

> **Quy ước RACI**:
> - **R (Responsible)**: Người trực tiếp thực hiện công việc (hoặc `SYS` nếu hệ thống tự động thực hiện).
> - **A (Accountable)**: Người chịu trách nhiệm giải trình cuối cùng và có quyền phê duyệt (mỗi dòng chỉ có **duy nhất 1 chữ A**).
> - **C (Consulted)**: Người được tham vấn, cung cấp thông tin hai chiều trước khi ra quyết định.
> - **I (Informed)**: Người được thông báo kết quả một chiều sau khi hoàn tất.

| Mã HĐ | Nhóm Quy trình | Hoạt động Nghiệp vụ Cụ thể | Người chơi / Giám hộ (`SH-01`) | Nhân viên CSKH (`SH-02`) | Kế toán Đối soát (`SH-03`) | Trust & Safety (`SH-04`) | Pháp chế / DPO (`SH-05`) | Quản lý Vận hành (`SH-06`) | Hệ thống / Đối tác (`SH-07/SYS`) |
| :---: | :--- | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **`ACT-01`** | **1. Tiếp nhận & Phân luồng** | Điền form yêu cầu, cung cấp mã giao dịch / thông tin tài khoản và bằng chứng ban đầu | **R / A** | C | — | — | — | — | I |
| **`ACT-02`** | **1. Tiếp nhận & Phân luồng** | Xác thực OTP Người giám hộ đối với yêu cầu từ tài khoản người chơi dưới 16 tuổi (NĐ 147) | **R** (Giám hộ) | I | — | — | **A** (Quy định) | — | **R** (Gửi OTP) |
| **`ACT-03`** | **1. Tiếp nhận & Phân luồng** | Tự động gom bằng chứng (Log nạp, Log tiêu thụ, KYC, Device/IP) và chấm điểm rủi ro (Risk Score) | I | I | I | I | — | **A** | **R** (Auto) |
| **`ACT-04`** | **2. Hoàn tiền & Chargeback** | Tự động duyệt hoàn tiền & thu hồi vật phẩm cho giao dịch lỗi / chưa tiêu thụ (Low Risk) | I | I | **A** | — | — | I | **R** (Auto) |
| **`ACT-05`** | **2. Hoàn tiền & Chargeback** | Thẩm định yêu cầu hoàn tiền có điều kiện / ngoại lệ (Medium Risk, người chơi VIP) | C | **R** | **A** | C | — | I | I |
| **`ACT-06`** | **2. Hoàn tiền & Chargeback** | Đồng bộ trạng thái giao hàng & tiêu thụ vật phẩm sang **Google Play Review Refund API** | — | — | **A** | — | — | I | **R** (API Sync) |
| **`ACT-07`** | **2. Hoàn tiền & Chargeback** | Đóng gói hồ sơ bằng chứng (Evidence Pack) và nộp kháng cáo Chargeback lên Store / Ngân hàng | I | C | **R / A** | C | — | I | C (Webhook) |
| **`ACT-08`** | **2. Hoàn tiền & Chargeback** | Khấu trừ / Thu hồi vật phẩm (Item Rollback) hoặc khóa tài khoản nợ cước sau khi thua Chargeback | I | I | **A** | **R** | — | I | **R** (Game API) |
| **`ACT-09`** | **3. Khôi phục Tài khoản** | Đối chiếu thông tin đăng ký gốc, SĐT NĐ 147, thiết bị gốc để chấm điểm chủ sở hữu (`Ownership Score`) | C | **R** | — | C | I | **A** | **R** (Auto) |
| **`ACT-10`** | **3. Khôi phục Tài khoản** | Xử lý khôi phục tài khoản chuẩn (bị hack rõ ràng, điểm chủ sở hữu cao, không có cờ mua bán RMT) | I | **R / A** | — | I | — | — | **R** (Reset Auth) |
| **`ACT-11`** | **3. Khôi phục Tài khoản** | Điều tra ca tranh chấp phức tạp ("Chủ cũ bán tài khoản rồi báo mất đòi lại" — RMT Recall Dispute) | C | C | — | **R / A** | C | I | I |
| **`ACT-12`** | **4. Điều tra Lừa đảo (Scam)** | Tiếp nhận báo cáo lừa đảo / phishing và tự động tạm khóa (Quarantine 24h) tài khoản nghi phạm trùng cụm | I | **R** | — | **A** | — | I | **R** (Auto-Rule) |
| **`ACT-13`** | **4. Điều tra Lừa đảo (Scam)** | Phân tích Đồ thị liên kết (Link Graph: Device, IP, Trade Log) để truy vết đường đi vật phẩm bị chiếm đoạt | — | I | — | **R / A** | I | I | C |
| **`ACT-14`** | **4. Điều tra Lừa đảo (Scam)** | Ra quyết định khóa vĩnh viễn cụm tài khoản lừa đảo & hoàn trả (hoặc hỗ trợ) vật phẩm cho nạn nhân | I | I | — | **R** | C | **A** | **R** (Game API) |
| **`ACT-15`** | **4. Điều tra Lừa đảo (Scam)** | Trích xuất hồ sơ bằng chứng lừa đảo quy mô lớn theo yêu cầu của Cơ quan Công an / Pháp luật | — | — | — | **R** | **A** | I | — |
| **`ACT-16`** | **5. Quản trị & Tuân thủ** | Giám sát chỉ số SLA, tỷ lệ thắng Chargeback và ngưỡng cảnh báo sớm **Visa VAMP (< 1,5%)** | — | I | C | C | — | **R / A** | **R** (Dashboard) |
| **`ACT-17`** | **5. Quản trị & Tuân thủ** | Cập nhật, tinh chỉnh ngưỡng điểm trong Bảng Quyết định (Decision Tables / Rule Engine) | — | I | C | C | C | **R / A** | — |
| **`ACT-18`** | **5. Quản trị & Tuân thủ** | Kiểm toán lịch sử giải mã dữ liệu cá nhân (Unmask PII Audit Log) & tuân thủ Luật BVDLCN 91/2025 | — | I | I | I | **R / A** | I | **R** (Audit Log) |
| **`ACT-19`** | **5. Quản trị & Tuân thủ** | Rà soát định kỳ việc che dấu dữ liệu thẻ (`Masked PAN`) đảm bảo tuân thủ chuẩn **PCI DSS v4.0.1** | — | — | C | — | **R / A** | I | C |
| **`ACT-20`** | **5. Quản trị & Tuân thủ** | Thực thi chính sách ẩn danh hóa / xóa dữ liệu quá thời hạn lưu trữ (Data Retention & Purge Policy) | I | — | — | — | **A** | I | **R** (CronJob) |
