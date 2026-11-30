# 07. Use Case Diagram & Specifications (Sơ đồ Use Case & Đặc tả Chi tiết theo Chuẩn UML 2.5)

> **Mã tài liệu**: `BA-GTDH-07`  
> **Phiên bản**: `1.0`  
> **Giai đoạn BABOK**: Requirements Analysis and Design Definition (UML Behavioral Modeling)  
> **Chuẩn ký hiệu**: OMG UML® 2.5.1 Use Case Modeling  
> **Mục đích**: Cung cấp bức tranh tổng thể về các chức năng hệ thống dưới góc nhìn Tác nhân (Actors) thông qua **Sơ đồ Use Case** (kèm quan hệ `<<include>>` và `<<extend>>`), đồng thời đặc tả chi tiết **8 Use Case cốt lõi (`UC-01`..`UC-08`)** bao gồm Tiền điều kiện, Hậu điều kiện, Luồng chính, Luồng rẽ nhánh và Luồng ngoại lệ kỹ thuật.

---

## 1. Hướng dẫn Đọc & Vẽ Use Case Diagram chuẩn UML 2.5 (Góc học tập BA & IT)

### 💡 Phân biệt rõ `<<include>>` và `<<extend>>` trong UML Use Case
Đây là câu hỏi kinh điển trong mọi buổi phỏng vấn IT BA và bảo vệ đồ án Công nghệ phần mềm:
1. **Quan hệ `<<include>>` (Bắt buộc gọi / Hàm con dùng chung)**:
   - **Chiều mũi tên**: Từ **Use Case Gốc (Base UC)** $\xrightarrow{\text{<<include>>}}$ **Use Case Được gọi (Included UC)**.
   - **Bản chất IT**: Giống như việc hàm `approveRefund()` lúc nào chạy cũng **bắt buộc** phải gọi hàm `writeAuditLog()` hoặc `collectAutoEvidence()`. Nếu Use Case con thất bại, Use Case gốc không thể hoàn thành.
2. **Quan hệ `<<extend>>` (Mở rộng có điều kiện / Nhánh tùy chọn)**:
   - **Chiều mũi tên**: Ngược lại! Từ **Use Case Mở rộng (Extending UC)** $\xrightarrow{\text{<<extend>>}}$ **Use Case Gốc (Base UC)**.
   - **Bản chất IT**: Use Case gốc tự nó đã chạy hoàn chỉnh. Chỉ khi **một điều kiện đặc biệt (Extension Point)** xảy ra thì Use Case mở rộng mới nhảy vào. Ví dụ: Khi `Gửi yêu cầu hỗ trợ (UC-01)`, nếu `age_group == 'UNDER_16'` thì mới kích hoạt `Xác thực OTP Người giám hộ (UC-01A)`. Hoặc khi `Xem hồ sơ 360°`, chỉ khi nhân viên bấm nút giải mã thì mới kích hoạt `Giải mã xem PII gốc (UC-08A)`.

### 1.1. Sơ đồ Use Case Tổng thể Hệ thống (UML System Use Case Diagram)

```mermaid
flowchart LR
    subgraph Actors_Left["TÁC NHÂN NGƯỜI DÙNG (PRIMARY ACTORS)"]
        A_PLY["👤 Người chơi\n(ROLE_PLAYER)"]
        A_GRD["👨‍👩‍👧 Người giám hộ\n(ROLE_GUARDIAN)"]
        A_CS["🎧 Nhân viên CSKH\n(ROLE_CS_AGENT / LEAD)"]
        A_FIN["💳 Kế toán Đối soát\n(ROLE_FINANCE)"]
        A_TS["🕵️ Trust & Safety\n(ROLE_TRUST_SAFETY)"]
        A_OPS["📊 Quản lý Vận hành\n(ROLE_OPS_MANAGER)"]
        A_DPO["⚖️ Pháp chế / DPO\n(ROLE_COMPLIANCE_DPO)"]
    end

    subgraph SystemBoundary["RANH GIỚI HỆ THỐNG: GAME TRUST & DISPUTE HUB"]
        direction TB
        
        subgraph Pkg_Intake["1. Phân hệ Tiếp nhận & Tự phục vụ"]
            UC01(["UC-01: Gửi yêu cầu hỗ trợ\n& Tra cứu tiến độ ca"])
            UC01A(["UC-01A: Xác thực OTP\nNgười giám hộ (<16 tuổi)"])
        end

        subgraph Pkg_Core["2. Phân hệ Lõi Tự động & Quản lý Ca"]
            UC02(["UC-02: Tự động gom bằng chứng\n& Chấm điểm phân luồng ca"])
            UC08A(["UC-08A: Giải mã xem PII gốc\n(Just-in-Time Unmasking)"])
            UC_AUD(["UC-SYS-01: Ghi Nhật ký\nKiểm toán Bất biến (Audit Log)"])
        end

        subgraph Pkg_Modules["3. Ba Module Nghiệp vụ Chuyên biệt"]
            UC03(["UC-03: Xử lý Hoàn tiền IAP\n& Thu hồi vật phẩm (Rollback)"])
            UC04(["UC-04: Lập gói Kháng cáo Chargeback\n& Đồng bộ Google Play API"])
            UC05(["UC-05: Thẩm định Khôi phục Tài khoản\n& Chống RMT Recall"])
            UC06(["UC-06: Điều tra Lừa đảo, Phân tích\nLink Graph & Khóa cụm"])
        end

        subgraph Pkg_Gov["4. Phân hệ Quản trị & Tuân thủ"]
            UC07(["UC-07: Giám sát Dashboard KPI,\nCảnh báo Visa VAMP & Cấu hình Rule"])
            UC08(["UC-08: Tra cứu Audit Log &\nXuất báo cáo Tuân thủ Pháp lý"])
        end
    end

    subgraph Actors_Right["HỆ THỐNG NGOÀI (SECONDARY ACTORS)"]
        EXT_GAME["🎮 Game Server &\nTelemetry API"]
        EXT_KYC["🔐 Identity & KYC\nSystem (NĐ 147)"]
        EXT_PAY["🏦 Payment Ledger &\nGoogle Play / Visa API"]
    end

    %% Kết nối Actor -> Use Case
    A_PLY --> UC01
    A_GRD --> UC01A
    A_CS --> UC03 & UC05
    A_FIN --> UC03 & UC04 & UC07
    A_TS --> UC05 & UC06
    A_OPS --> UC07
    A_DPO --> UC08

    %% Quan hệ <<include>> và <<extend>> chuẩn UML
    UC01A -. "<<extend>>\n[Khi tuổi < 16 (NĐ 147)]" .-> UC01
    UC01 -. "<<include>>" .-> UC02
    UC03 & UC04 & UC05 & UC06 -. "<<include>>" .-> UC02
    UC08A -. "<<extend>>\n[Khi bấm nút 👁️ Unmask 30s]" .-> UC05
    UC08A -. "<<extend>>" .-> UC06
    UC03 & UC04 & UC05 & UC06 & UC07 & UC08A -. "<<include>>" .-> UC_AUD

    %% Kết nối Hệ thống ngoài
    UC02 --> EXT_GAME & EXT_KYC & EXT_PAY
    UC03 --> EXT_GAME & EXT_PAY
    UC04 --> EXT_PAY
    UC05 --> EXT_KYC & EXT_GAME
    UC06 --> EXT_GAME
```

---

## 2. Đặc tả Chi tiết 8 Use Cases Trọng tâm (Full Use Case Specifications)

### 2.1. `UC-01`: Gửi yêu cầu hỗ trợ & Tra cứu tiến độ ca ( kèm `UC-01A`: Xác thực OTP Người giám hộ)

| Hạng mục | Nội dung Đặc tả Kỹ thuật |
| :--- | :--- |
| **Mã & Tên Use Case** | **`UC-01`: Gửi yêu cầu hỗ trợ & Tra cứu tiến độ ca** |
| **Tác nhân chính (Primary Actor)** | Người chơi (`ROLE_PLAYER`), Người giám hộ (`ROLE_GUARDIAN` — trong luồng mở rộng `UC-01A`). |
| **Tác nhân phụ (Secondary Actors)** | Identity & KYC System (NĐ 147), Payment Ledger API, SMS/Email Notification Gateway. |
| **User Stories & Rules liên kết** | `US-01`..`US-05`, `US-25`..`US-27` · `BR-INT-01`..`BR-INT-04`, `BR-REC-03`, `BR-CMP-01`, `BR-CMP-04`. |
| **Tiền điều kiện (Pre-conditions)** | Người chơi truy cập Cổng hỗ trợ (trên Web hoặc In-game WebView); đối với yêu cầu khôi phục tài khoản bị mất quyền đăng nhập, người chơi có thể gửi form ở chế độ Guest kèm định danh tài khoản cần khôi phục. |
| **Hậu điều kiện (Post-conditions)** | - **Thành công**: Bản ghi mới được tạo trong bảng `cases` (hoặc gộp vào ca đang mở); sự đồng ý xử lý dữ liệu (`consent_timestamp`) được lưu; tiến trình `UC-02` (Tự động gom bằng chứng & Chấm điểm) được kích hoạt.<br>- **Thất bại**: Không tạo ca rác; hiển thị thông báo lỗi rõ ràng cho người chơi. |
| **Luồng sự kiện chính (Basic Flow — Happy Path)** | **1.** Người chơi chọn 1 trong 3 phân loại sự việc: `(A) Hoàn tiền IAP`, `(B) Khôi phục tài khoản`, hoặc `(C) Báo cáo lừa đảo`.<br>**2.** Hệ thống kiểm tra tuổi của tài khoản từ hồ sơ KYC Nghị định 147 (`age_group = 'ADULT'` hoặc `'TEEN_16_18'`).<br>**3.** Hệ thống hiển thị các trường dữ liệu động tương ứng với loại ca (ví dụ: hiển thị danh sách 5 giao dịch nạp gần nhất nếu chọn Hoàn tiền).<br>**4.** Người chơi điền thông tin, tải lên tệp đính kèm (tối đa 5MB/file, định dạng `PNG/JPG/PDF`), tích chọn ô đồng ý xử lý dữ liệu cá nhân theo **Luật BVDLCN 91/2025/QH15** (`BR-CMP-01`) và bấm **`Gửi yêu cầu`**.<br>**5.** Hệ thống chạy bộ lọc Regex Luhn-check tự động che mọi chuỗi 16 số thẻ ngân hàng trong văn bản (`BR-CMP-04`), kiểm tra định dạng mã đơn (`BR-INT-01`) và kiểm tra chống trùng lặp 72 giờ (`BR-INT-02`).<br>**6.** Hệ thống khởi tạo mã ca (ví dụ: `CASE-2026-0105`), gọi bất đồng bộ `UC-02` để gom bằng chứng và hiển thị màn hình **Case Tracker** kèm thời gian dự kiến xử lý (ETA). |
| **Luồng rẽ nhánh (Alternative Flows)** | - **`A1 — Extension UC-01A` (Tài khoản người chơi dưới 16 tuổi theo Nghị định 147/2024)**:<br>  *Tại bước 2*, nếu hệ thống phát hiện `age_group == 'UNDER_16'` và loại ca là Hoàn tiền hoặc Khôi phục/Đổi SĐT định danh:<br>  `A1.1.` Hệ thống hiển thị thông báo: *"Tài khoản thuộc nhóm dưới 16 tuổi theo Nghị định 147/2024/NĐ-CP. Yêu cầu này cần sự xác nhận của Người giám hộ đã đăng ký."*<br>  `A1.2.` Hệ thống gửi mã OTP 6 chữ số tới số điện thoại Người giám hộ (`guardian_phone_masked`).<br>  `A1.3.` Người giám hộ nhập đúng mã OTP $\rightarrow$ Hệ thống đánh dấu `guardian_otp_verified = TRUE` và tiếp tục sang Bước 6. Nếu chưa nhập OTP, ca được lưu tạm ở trạng thái `AWAITING_GUARDIAN_OTP` trong tối đa 48 giờ.<br>- **`A2` (Gộp ca trùng lặp trong 72 giờ — `BR-INT-02`)**:<br>  *Tại bước 5*, nếu đã có một ca đang mở cho cùng mã giao dịch/tài khoản, hệ thống tự động nối nội dung mới vào lịch sử ca cũ và chuyển người chơi tới trang theo dõi ca cũ. |
| **Luồng ngoại lệ (Exception Flows)** | - **`E1` (Mã giao dịch không tồn tại hoặc quá 90 ngày — `BR-INT-01`)**: Hệ thống báo lỗi `ERR_TXN_NOT_ELIGIBLE` và tô đỏ trường mã đơn.<br>- **`E2` (Vi phạm Rate Limit > 5 yêu cầu/giờ — `BR-INT-03`)**: Hệ thống trả về HTTP `429 Too Many Requests`, chặn gửi tự động và gắn cờ `ABUSE_THROTTLED`. |

---

### 2.2. `UC-02`: Tự động gom bằng chứng & Chấm điểm phân luồng ca (Auto-Evidence & Rule Triage)

| Hạng mục | Nội dung Đặc tả Kỹ thuật |
| :--- | :--- |
| **Mã & Tên Use Case** | **`UC-02`: Tự động gom bằng chứng & Chấm điểm phân luồng ca** |
| **Tác nhân chính** | Hệ thống (`SYSTEM_EVENT_WORKER` — được kích hoạt bởi `UC-01` hoặc Webhook từ Google Play/Cổng thanh toán). |
| **Tác nhân phụ** | Payment Ledger API, Game Server Telemetry API, Identity & KYC DB (NĐ 147). |
| **User Stories & Rules liên kết** | `US-07`, `US-11`..`US-14`, `US-16` · `BR-REF-01`, `BR-REF-02`, `BR-REC-01`, `BR-REC-02`, `BR-SCM-01`, `NFR-01` (`<= 3 giây`). |
| **Tiền điều kiện** | Một ca mới được tạo ở trạng thái `NEW` hoặc một Webhook tranh chấp `CHARGEBACK_OPENED` hợp lệ vừa được nhận. |
| **Hậu điều kiện** | Snapshot bằng chứng được lưu vào bảng `case_evidences`; kết quả chấm điểm được lưu vào `rule_evaluations`; ca được chuyển sang trạng thái tự động xử lý hoặc định tuyến vào đúng hàng đợi chuyên viên kèm hạn SLA. |
| **Luồng sự kiện chính (Basic Flow)** | **1.** Hệ thống thực thi 3 lời gọi API song song (`Parallel Fetch` với timeout `2.500ms`):<br>   - Gọi **Payment Ledger API**: lấy `amount_vnd`, `channel`, `masked_pan`, `settled_at`, `prior_refund_count_90d`.<br>   - Gọi **Game Server Telemetry API**: lấy trạng thái giao đồ (`delivery_status`), log tiêu thụ vật phẩm (`consumption_ratio`), lịch sử thiết bị/IP 30 ngày và sự kiện đổi bảo mật.<br>   - Gọi **Identity & KYC DB**: lấy trạng thái đối chiếu SĐT định danh NĐ 147, CCCD hash, nhóm tuổi `age_group` và thông tin giám hộ.<br>**2.** Nếu `case_type == 'REFUND'` và vật phẩm chưa tiêu thụ hết ($CR < 100\%$), hệ thống gọi ngay API Game Server để **Khóa tạm thời số dư vật phẩm (`LOCKED_FOR_REFUND` theo `BR-REF-01`)**.<br>**3.** Hệ thống lưu toàn bộ snapshot JSON vào bảng `case_evidences`.<br>**4.** Hệ thống đưa snapshot vào **Rule & Risk Engine**:<br>   - Nếu là ca Hoàn tiền: Tính $CR\%$ và chạy bảng quyết định `DT-REF-01`.<br>   - Nếu là ca Khôi phục tài khoản: Tính điểm kép $(S_{\text{own}}, S_{\text{rmt}})$ và chạy bảng quyết định `DT-REC-01`.<br>   - Nếu là ca Lừa đảo: Kiểm tra ngưỡng tố cáo & đồ thị liên kết bậc 1 theo `BR-SCM-01`.<br>**5.** Hệ thống gán `sla_due_at` theo quy tắc `BR-SLA-01`, gán nhãn `VIP` nếu thỏa `BR-INT-04`, và định tuyến ca sang bước tiếp theo (`UC-03`, `UC-04`, `UC-05` hoặc `UC-06`). |
| **Luồng ngoại lệ (Exception Flows)** | - **`E1` (Một trong các API nguồn dữ liệu bị timeout > 2,5 giây — `NFR-05`)**: Hệ thống kích hoạt cơ chế **Retry Exponential Backoff (3 lần)**; nếu vẫn lỗi, đánh dấu `evidence_status = PARTIAL_FETCH_RETRYING` và đẩy ca vào hàng đợi CSKH Tier 2 kèm nút `🔄 Thu thập lại bằng chứng`. |

---

### 2.3. `UC-03`: Xử lý Hoàn tiền IAP & Thu hồi Vật phẩm (Automated & Manual Refund Processing)

| Hạng mục | Nội dung Đặc tả Kỹ thuật |
| :--- | :--- |
| **Mã & Tên Use Case** | **`UC-03`: Xử lý Hoàn tiền IAP & Thu hồi Vật phẩm (Rollback)** |
| **Tác nhân chính** | Hệ thống (`SYSTEM` cho luồng tự động `R1/R3/R5`), Nhân viên CSKH Tier 2 (`ROLE_CS_LEAD`) & Kế toán đối soát (`ROLE_FINANCE`) cho luồng thẩm định `R2/R4/R6`. |
| **Tác nhân phụ** | Game Server API (Item Rollback), Payment Gateway / Google Play Review Refund API, Audit Log Service. |
| **User Stories & Rules liên kết** | `US-12`, `US-13`, `US-16`, `US-17`, `US-20` · `BR-REF-01`..`BR-REF-04`, `DT-REF-01`. |
| **Tiền điều kiện** | Ca thuộc loại `REFUND`, đã hoàn tất bước gom bằng chứng `UC-02` và có khuyến nghị từ bảng quyết định `DT-REF-01`. |
| **Hậu điều kiện** | Vật phẩm được thu hồi (nếu duyệt hoàn) hoặc mở khóa (nếu từ chối); lệnh hoàn tiền hoặc bản tin từ chối được đồng bộ với cổng thanh toán/Google Play; `audit_logs` ghi vết đầy đủ. |
| **Luồng sự kiện chính (Basic Flow — Luồng thẩm định & Duyệt hoàn tiền có thu hồi đồ)** | **1.** Nhân viên CSKH Tier 2 / Kế toán mở màn hình **Chi tiết Ca 360°**, xem dòng thời gian giao dịch & tiêu thụ vật phẩm (`Evidence Timeline`) và khuyến nghị của Rule Engine.<br>**2.** Nhân viên xác nhận giao dịch thỏa điều kiện hoàn tiền (ví dụ: người chơi chưa tiêu thụ vật phẩm $CR = 0\%$ đang ở trạng thái `LOCKED_FOR_REFUND`) và bấm **`Phê duyệt Hoàn tiền & Thu hồi đồ`**.<br>**3.** Hệ thống gọi đồng bộ API Game Server (`POST /inventory/rollback`) để trừ vĩnh viễn gói vật phẩm khỏi túi đồ nhân vật (`BR-REF-04`).<br>**4.** Game Server trả về mã `ROLLBACK_SUCCESS` kèm `rollback_txn_id`.<br>**5.** Hệ thống gửi lệnh hoàn tiền (`ISSUE_REFUND`) tới Cổng thanh toán / Store API.<br>**6.** Hệ thống cập nhật trạng thái ca thành `RESOLVED_REFUNDED`, ghi bản ghi vào `audit_logs` và gửi thông báo kết quả cho người chơi. |
| **Luồng rẽ nhánh (Alternative Flows)** | - **`A1` (Luồng Tự động Duyệt 100% — Rule `R1` & `R3` trong `< 5 phút`)**: Nếu `DT-REF-01` trả về `AUTO_APPROVE_WITH_ROLLBACK`, Hệ thống tự động thực hiện từ Bước 3 đến Bước 6 mà không cần con người can thiệp.<br>- **`A2` (Luồng Tự động Từ chối do đã tiêu thụ vật phẩm — Rule `R5`)**: Nếu $CR > 0\%$ (không thuộc ngoại lệ trẻ em `<16t` lần đầu), Hệ thống tự động chuyển ca sang `REJECTED_CONSUMED`, gọi **Google Play Review Refund API** gửi `consumptionState = CONSUMED` & `refundRecommendation = REJECT_REFUND` (`BR-REF-03`), và gửi bằng chứng log thời điểm tiêu đồ cho người chơi.<br>- **`A3` (Nhân viên ghi đè quyết định của Rule Engine — `US-20`)**: Nếu nhân viên chọn quyết định ngược với Rule Engine, hệ thống bật popup bắt buộc nhập `override_reason` và chuyển trạng thái thành `PENDING_LEAD_APPROVAL` chờ `ROLE_CS_LEAD` hoặc `ROLE_FINANCE` duyệt. |
| **Luồng ngoại lệ (Exception Flows)** | - **`E1` (Thu hồi vật phẩm thất bại `ROLLBACK_FAILED` tại Bước 4)**: Hệ thống lập tức **hủy lệnh hoàn tiền** (Atomic Rollback Guard theo `BR-REF-04`), chuyển trạng thái ca sang `REJECTED_CONSUMED` và cảnh báo cho Kế toán. |

---

### 2.4. `UC-04`: Lập Hồ sơ Kháng cáo Chargeback & Đồng bộ Google Play / Ngân hàng

| Hạng mục | Nội dung Đặc tả Kỹ thuật |
| :--- | :--- |
| **Mã & Tên Use Case** | **`UC-04`: Lập gói Kháng cáo Chargeback (Representment) & Xử lý Nợ Chargeback** |
| **Tác nhân chính** | Kế toán Đối soát (`ROLE_FINANCE`). |
| **Tác nhân phụ** | Google Play Review Refund API, Visa/Acquirer Dispute Portal API, Game Server API (Clawback). |
| **User Stories & Rules liên kết** | `US-15`, `US-17`, `US-18` · `BR-REF-03`, `BR-REF-05`, `BR-REF-06`, `BR-SLA-01`, `BR-SLA-03`. |
| **Tiền điều kiện** | Hệ thống nhận được Webhook `CHARGEBACK_OPENED` (mã TC15 từ cổng thẻ hoặc Dispute từ Google Play cho đơn hàng sau 03/08/2026) và đã tự động chạy `UC-02`. |
| **Hậu điều kiện** | Hồ sơ kháng cáo (`Representment Evidence Pack`) được nộp trước hạn SLA; tỷ lệ Visa VAMP được cập nhật; tài khoản gian lận bị trừ âm vật phẩm nếu thua tranh chấp. |
| **Luồng sự kiện chính (Basic Flow)** | **1.** Hệ thống nhận thông báo Chargeback, tự động gom gói bằng chứng và đặt đồng hồ đếm ngược SLA nội bộ (`48 giờ` với Google Play, `72 giờ` với Visa/MC).<br>**2.** Kế toán đối soát mở ca trong hàng đợi **`Chargeback & Representment`**, kiểm tra bảng tổng hợp bằng chứng tự động gồm: Hóa đơn gốc (`masked_pan`), IP & Device ID lúc nạp, Log giao vật phẩm (`DELIVERED`), Log nhân vật đã tiêu thụ vật phẩm ($CR\%$), và lịch sử các giao dịch hợp lệ trước đó trên cùng thiết bị.<br>**3.** Kế toán bấm **`Tạo & Nộp Gói Kháng cáo (Submit Representment Pack)`**.<br>**4.** Hệ thống xuất file biên bản chuẩn (PDF + JSON payload), tự động che mọi trường PII không cần thiết (như số CCCD theo `RSK-02`), đẩy qua API đối tác thanh toán / **Google Play Review Refund API** và chuyển trạng thái ca sang `REPRESENTMENT_SUBMITTED`.<br>**5.** Khi Đối tác trả kết quả `DISPUTE_WON` (Thắng kháng cáo): Hệ thống đóng ca (`RESOLVED_WON`), giữ nguyên doanh thu cho nhà phát hành và ghi `audit_logs`. |
| **Luồng rẽ nhánh (Alternative Flows)** | - **`A1` (Thua kháng cáo `DISPUTE_LOST` khi người chơi đã tiêu thụ hết vật phẩm — `BR-REF-06`)**:<br>  *Tại bước 5*, nếu ngân hàng/Store vẫn xử thắng cho chủ thẻ trong khi $CR > 0\%$, hệ thống tự động gọi API Game Server thực thi **Chargeback Clawback**: trừ âm số dư Kim cương của nhân vật, khóa tạm tài khoản (`SUSPENDED_CHARGEBACK_DEBT`) và đưa thẻ/thiết bị vào `Payment Blocklist`.<br>- **`A2` (Chủ động hoàn tiền sớm khi tỷ lệ Visa VAMP chạm ngưỡng Vàng >= 0,8% — `BR-SLA-03`)**:<br>  Nếu giao dịch đang ở giai đoạn cảnh báo sớm (Pre-dispute / Early Fraud Warning) và đồng hồ Visa VAMP đang ở vùng Vàng/Đỏ, Kế toán chọn **`Proactive Refund`** để hoàn tiền ngay trước khi biến thành mã `TC15` chính thức. |

---

### 2.5. `UC-05`: Thẩm định Khôi phục Tài khoản & Chống RMT Recall (kèm `UC-08A`: Giải mã PII)

| Hạng mục | Nội dung Đặc tả Kỹ thuật |
| :--- | :--- |
| **Mã & Tên Use Case** | **`UC-05`: Thẩm định Khôi phục Tài khoản, Xác minh Chủ sở hữu & Chống RMT Recall** |
| **Tác nhân chính** | Nhân viên CSKH (`ROLE_CS_AGENT` / `ROLE_CS_LEAD`) cho ca chuẩn; Chuyên viên Trust & Safety (`ROLE_TRUST_SAFETY`) cho ca nghi vấn mua bán RMT. |
| **Tác nhân phụ** | Identity & KYC System (NĐ 147), Game Server Auth API, Audit Log Service. |
| **User Stories & Rules liên kết** | `US-14`, `US-19`, `US-20`, `US-32` · `BR-REC-01`..`BR-REC-03`, `DT-REC-01`, `BR-CMP-02`, `BR-CMP-03`. |
| **Tiền điều kiện** | Ca thuộc loại `ACCOUNT_RECOVERY`; nếu tài khoản `< 16 tuổi` thì đã hoàn tất xác thực OTP Người giám hộ (`UC-01A`); hệ thống đã chấm xong bộ điểm kép $(S_{\text{own}}, S_{\text{rmt}})$. |
| **Hậu điều kiện** | Tài khoản được trả về đúng chủ sở hữu gốc hợp pháp (nếu bị hack thật) HOẶC bị khóa xử lý vi phạm (nếu phát hiện chủ cũ bán tài khoản rồi báo mất đòi lại). |
| **Luồng sự kiện chính (Basic Flow — Luồng Xanh `RC2`: Chủ thật bị hack, $S_{\text{own}} \ge 80$ và $S_{\text{rmt}} < 40$)** | **1.** Nhân viên CSKH mở màn hình ca khôi phục, xem thẻ **Ma trận Định danh & Tín nhiệm**:<br>   - Điểm Chủ sở hữu gốc: `$S_own = 90/100 (HIGH_MATCH)` với các huy hiệu xanh: `✅ SĐT NĐ 147 Khớp`, `✅ CCCD Khớp`, `✅ Thiết bị gốc Khớp`, `✅ Hóa đơn nạp Khớp`.<br>   - Điểm Bất thường Mua bán: `$S_rmt = 15/100 (LOW_RMT_RISK)` (ghi nhận có IP lạ từ nước ngoài đăng nhập sai mật khẩu nhiều lần $\rightarrow$ Bị hack thật).<br>   - Khuyến nghị của `DT-REC-01`: **`FAST_TRACK_RECOVERY (RC2)`**.<br>**2.** Nhân viên CSKH không cần mở xem chuỗi số CCCD gốc (dữ liệu vẫn ở dạng `Masked PII` theo `BR-CMP-02`), bấm nút **`Phê duyệt Khôi phục về SĐT Định danh Gốc`**.<br>**3.** Hệ thống gọi API Identity/Game Server để thu hồi toàn bộ phiên đăng nhập hiện tại (`Revoke Active Tokens`), đặt lại SĐT/Email liên kết về thông tin gốc NĐ 147 và gửi link đặt lại mật khẩu cho chủ tài khoản.<br>**4.** Hệ thống chuyển trạng thái ca sang `RESOLVED_RECOVERED` và ghi bản ghi vào `audit_logs`. |
| **Luồng rẽ nhánh (Alternative Flows)** | - **`A1 — Rule RC3` (Phát hiện "Chủ cũ bán nick rồi báo mất đòi lại": $S_{\text{own}} \ge 80$ nhưng $S_{\text{rmt}} \ge 60$)**:<br>  `A1.1.` Hệ thống tự động khóa nút phê duyệt của CSKH, gắn cờ đỏ `SUSPECTED_RMT_RECALL`, tạm khóa tài khoản 72 giờ và đẩy ca sang hàng đợi của **Trust & Safety**.<br>  `A1.2.` Chuyên viên Trust & Safety kiểm tra log Telemetry (`SIG-RMT-1..4`: chủ cũ tự đọc OTP đổi SĐT, chụp ảnh kho đồ trước khi đổi, người mua mới ở tỉnh khác đã nạp thêm tiền 5 ngày qua).<br>  `A1.3.` Nếu cần gọi điện đối chất, chuyên viên bấm nút **`👁️ Giải mã xem PII gốc (30s)` (`Extension UC-08A`)** $\rightarrow$ Chọn lý do `RMT_INVESTIGATION` $\rightarrow$ Hệ thống ghi ngay vào `audit_logs` và hiển thị SĐT/Họ tên đầy đủ trong 30 giây.<br>  `A1.4.` Chuyên viên xác nhận đây là hành vi bán tài khoản rồi lừa lấy lại $\rightarrow$ Bấm **`Từ chối trả nick & Khóa tài khoản vi phạm RMT`** theo Điều khoản dịch vụ và Nghị định 147/2024.<br>- **`A2 — Rule RC4` (Bằng chứng trung bình $50 \le S_{\text{own}} < 80$)**: Hệ thống gửi yêu cầu bổ sung đúng trường còn thiếu và chuyển trạng thái `PENDING_PLAYER_INFO`. |

---

### 2.6. `UC-06`: Điều tra Báo cáo Lừa đảo, Phân tích Đồ thị Liên kết & Khóa Cụm

| Hạng mục | Nội dung Đặc tả Kỹ thuật |
| :--- | :--- |
| **Mã & Tên Use Case** | **`UC-06`: Điều tra Lừa đảo, Phân tích Đồ thị Liên kết (Account Link Graph) & Khóa Cụm** |
| **Tác nhân chính** | Chuyên viên Trust & Safety (`ROLE_TRUST_SAFETY`). |
| **Tác nhân phụ** | Quản lý Vận hành (`ROLE_OPS_MANAGER` — đồng phê duyệt hoàn trả tài sản lớn), Game Server API, Pháp chế (`ROLE_COMPLIANCE_DPO`). |
| **User Stories & Rules liên kết** | `US-21`..`US-24` · `BR-SCM-01`..`BR-SCM-04`, `NFR-02`, `NFR-03`. |
| **Tiền điều kiện** | Ca báo cáo lừa đảo `SCAM_REPORT` được tạo; nếu thỏa ngưỡng khẩn cấp `BR-SCM-01`, tài khoản nghi phạm đã được hệ thống tự động khóa giao dịch tạm thời (`QUARANTINED_24H`) trong vòng `< 10 giây`. |
| **Hậu điều kiện** | Mạng lưới tài khoản lừa đảo (Lure, Mule, Vault) bị khóa vĩnh viễn theo cụm; vật phẩm bị chiếm đoạt chưa kịp tiêu hủy được thu hồi trả cho nạn nhân; hồ sơ pháp lý được lưu trữ. |
| **Luồng sự kiện chính (Basic Flow)** | **1.** Chuyên viên Trust & Safety mở ca lừa đảo đang ở trạng thái `QUARANTINED_24H` trên Bàn làm việc.<br>**2.** Hệ thống tự động truy vấn và vẽ **Đồ thị Liên kết Tài khoản 2 bậc (`Account Link Graph` theo `BR-SCM-02`)** trong `< 2,5 giây`, hiển thị:<br>   - Các ca báo cáo khác đang cùng trỏ vào nghi phạm này.<br>   - Các tài khoản phụ có cạnh nối **`SHARED_DEVICE`** (cùng mã máy giả lập), **`SHARED_IP_SUBNET`** và **`UNBALANCED_ASSET_FLOW`** (chuyển vật phẩm 1 chiều).<br>**3.** Chuyên viên kiểm tra bằng chứng log chat và đường đi của vật phẩm từ tài khoản Nạn nhân $\rightarrow$ Acc đi lừa (`Lure`) $\rightarrow$ Acc trung gian (`Mule`) $\rightarrow$ Acc kho chứa (`Vault`).<br>**4.** Chuyên viên tích chọn toàn bộ cụm tài khoản vi phạm trên đồ thị và bấm **`Thực thi Khóa Cụm & Thu hồi Vật phẩm (Cluster Ban & Asset Clawback)`**.<br>**5.** Hệ thống gọi API Game Server khóa vĩnh viễn (`PERMANENT_BAN`) các tài khoản trong cụm, chuyển vật phẩm tang vật đang bị đóng băng về lại hộp thư nhân vật của nạn nhân (`BR-SCM-03`), cập nhật trạng thái ca thành `RESOLVED_SANCTIONED` và ghi `audit_logs`. |
| **Luồng rẽ nhánh (Alternative Flows)** | - **`A1` (Giá trị vật phẩm hoàn trả > 5.000.000 VNĐ — `BR-SCM-03`)**: Hệ thống yêu cầu chữ ký đồng phê duyệt (Dual-Approval) của `ROLE_OPS_MANAGER` trước khi gửi lệnh trả đồ vào Game Server.<br>- **`A2` (Lừa đảo mua bán RMT bằng tiền mặt ngoài game — `BR-SCM-04`)**: Hệ thống áp dụng mẫu phản hồi chuẩn theo Nghị định 147/2024: Khóa cụm tài khoản kẻ lừa đảo để làm sạch game, thông báo không bồi hoàn giao dịch tiền mặt tự phát ngoài luồng, và đóng gói sẵn tệp hồ sơ định danh (`Law Enforcement Export Pack`) phòng khi Cơ quan Công an yêu cầu trích xuất (`ACT-15`). |

---

### 2.7. `UC-07`: Giám sát Dashboard KPI, Cảnh báo Ngưỡng Visa VAMP & Cấu hình Rule Engine

| Hạng mục | Nội dung Đặc tả Kỹ thuật |
| :--- | :--- |
| **Mã & Tên Use Case** | **`UC-07`: Giám sát Dashboard KPI, Cảnh báo Ngưỡng Visa VAMP & Cấu hình Ngưỡng Quy tắc** |
| **Tác nhân chính** | Quản lý Vận hành (`ROLE_OPS_MANAGER`), Kế toán Đối soát (`ROLE_FINANCE` — chỉ xem Dashboard & VAMP). |
| **User Stories & Rules liên kết** | `US-28`..`US-30` · `BR-SLA-03`, `NFR-10`. |
| **Tiền điều kiện** | Người dùng đăng nhập với quyền `ROLE_OPS_MANAGER` hoặc `ROLE_FINANCE`. |
| **Hậu điều kiện** | Các chỉ số vận hành và ngưỡng VAMP được giám sát theo thời gian thực; mọi thay đổi tham số cấu hình Rule Engine đều được áp dụng nóng (Hot-reload qua Redis cache) và ghi vào `audit_logs`. |
| **Luồng sự kiện chính (Basic Flow)** | **1.** Quản lý vận hành mở **Dashboard KPI & Giám sát Rủi ro**.<br>**2.** Hệ thống tổng hợp và hiển thị theo thời gian thực (có bộ lọc theo Game, Kênh thanh toán, Khoảng thời gian):<br>   - **Đồng hồ đo Visa VAMP Ratio**: Hiển thị tỷ lệ hiện tại (ví dụ: `0,62%` — Vùng Xanh an toàn so với mốc Cảnh báo Vàng `0,80%`, Cảnh báo Đỏ `1,00%` và Trần phạt Visa APAC `1,50%`).<br>   - **Các thẻ KPI mục tiêu**: MTTR Hoàn tiền (`< 12h`), MTTR Khôi phục tài khoản (`< 24h`), Tỷ lệ thắng Chargeback (`>= 65%`), Tỷ lệ tuân thủ SLA (`>= 99%`).<br>**3.** Quản lý vận hành chuyển sang tab **`Cấu hình Tham số Rule Engine`**, điều chỉnh tham số (ví dụ: hạ ngưỡng `CFG_AUTO_REFUND_MAX_VND` từ `200.000đ` xuống `100.000đ` trong tuần lễ sự kiện Gacha) và bấm **`Lưu Cấu hình`**.<br>**4.** Hệ thống lưu giá trị cũ và giá trị mới vào bảng `audit_logs`, làm mới cache cấu hình và áp dụng ngay cho các ca tiếp theo. |

---

### 2.8. `UC-08`: Tra cứu Nhật ký Kiểm toán Bất biến (Audit Log) & Xuất Báo cáo Tuân thủ Pháp lý

| Hạng mục | Nội dung Đặc tả Kỹ thuật |
| :--- | :--- |
| **Mã & Tên Use Case** | **`UC-08`: Tra cứu Nhật ký Kiểm toán (Immutable Audit Log) & Kiểm tra Tuân thủ** |
| **Tác nhân chính** | Chuyên viên Pháp chế & Bảo vệ Dữ liệu (`ROLE_COMPLIANCE_DPO`). |
| **User Stories & Rules liên kết** | `US-31`..`US-35` · `BR-CMP-01`..`BR-CMP-05`, `NFR-06`..`NFR-09`. |
| **Tiền điều kiện** | Người dùng đăng nhập với quyền `ROLE_COMPLIANCE_DPO`. |
| **Hậu điều kiện** | Toàn bộ lịch sử truy cập PII và quyết định nhạy cảm được kiểm chứng tính toàn vẹn chuỗi băm (`Hash Chain Integrity`); xuất được báo cáo thanh tra theo Luật BVDLCN 91/2025 và Nghị định 356/2025. |
| **Luồng sự kiện chính (Basic Flow)** | **1.** Chuyên viên Pháp chế / DPO truy cập phân hệ **`Kiểm toán & Tuân thủ (Compliance & Audit Log)`**.<br>**2.** DPO lọc nhật ký theo Loại hành động (`UNMASK_PII`, `OVERRIDE_RULE`, `APPROVE_REFUND`, `CLUSTER_BAN`, `EXPORT_EVIDENCE`, `PURGE_EXPIRED_PII`), theo Nhân viên thực hiện hoặc theo Mã ca.<br>**3.** Hệ thống hiển thị danh sách bản ghi kiểm toán kèm cột **`Trạng thái Toàn vẹn Hash Chain (✅ Verified SHA-256)`**.<br>**4.** DPO kiểm tra chi tiết từng lần nhân viên bấm xem dữ liệu gốc (`Unmask PII`): đối chiếu xem `case_id` và `reason_code` có hợp lệ không.<br>**5.** DPO bấm **`Xuất Báo cáo Thanh tra Tuân thủ (PDF/CSV có chữ ký số)`** để lưu hồ sơ định kỳ theo Nghị định 356/2025/NĐ-CP và Nghị định 147/2024/NĐ-CP. |
