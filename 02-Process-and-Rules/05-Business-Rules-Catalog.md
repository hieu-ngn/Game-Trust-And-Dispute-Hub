# 05. Business Rules Catalog (Danh mục Quy tắc Nghiệp vụ & Bảng Quyết định)

> **Mã tài liệu**: `BA-GTDH-05`  
> **Phiên bản**: `1.0`  
> **Giai đoạn BABOK**: Requirements Analysis and Design Definition (Business Rules Analysis & Decision Modeling)  
> **Chuẩn áp dụng**: OMG DMN™ (Decision Model and Notation) — Decision Tables & Scoring Formulas  
> **Mục đích**: Định nghĩa tường minh **32 Quy tắc Nghiệp vụ (`BR-*`)**, các công thức chấm điểm định lượng và Bảng quyết định (Decision Tables) cho Động cơ Quy tắc (**Rule & Risk Engine**) của hệ thống Game Trust & Dispute Hub, đảm bảo lập trình viên Backend có thể chuyển hóa 1-1 thành mã nguồn mà không phải tự suy diễn.

---

## 1. Hướng dẫn Thiết kế Business Rules & Decision Tables (Góc học tập BA & IT)

### 💡 Tại sao IT BA không nên viết quy tắc bằng văn xuôi dài dòng?
Nếu BA viết trong tài liệu: *"Nếu người chơi chưa tiêu vật phẩm thì cho hoàn tiền, còn nếu tiêu rồi hoặc nạp nhiều tiền quá thì từ chối hoặc chuyển kế toán"*, lập trình viên sẽ hỏi ngay 4 câu:
1. Thế nào là *"nạp nhiều tiền"* (`> 200.000đ` hay `> 500.000đ`)?
2. Nếu người chơi *chưa tiêu vật phẩm (`0%`)*, số tiền *nhỏ (`50.000đ`)*, nhưng tài khoản đó *đã xin hoàn tiền 4 lần trong tháng này* thì sao? (Tổ hợp điều kiện bị sót!).
3. Thứ tự ưu tiên (Rule Precedence) khi 2 điều kiện xung đột là gì?
4. Nếu sau này Quản lý vận hành muốn đổi mốc `200.000đ` thành `300.000đ` thì có phải sửa code rồi build lại server không?

Để giải quyết triệt để, chuẩn **BABOK & OMG DMN** sử dụng **3 kỹ thuật bắt buộc**:
1. **Decision Table (Bảng Quyết định)**: Liệt kê các biến đầu vào (*Conditions*) và hành động đầu ra (*Actions*). Mỗi dòng là một tổ hợp độc lập (Rule Row), đảm bảo **Đầy đủ (Completeness)** và **Không mâu thuẫn (Non-overlapping)** theo chính sách **Hit Policy = `FIRST` hoặc `UNIQUE`**.
2. **Weighted Scoring Model (Mô hình Chấm điểm Trọng số)**: Biến các dấu hiệu định tính (như "khớp SĐT", "đổi IP sang tỉnh khác", "chuyển đồ bất thường") thành điểm số từ `0` đến `100`, giúp hệ thống phân loại tự động theo 3 ngưỡng: `LOW_RISK` (Tự động), `MEDIUM_RISK` (CSKH thẩm định), `HIGH_RISK` (Chuyển Kế toán / Trust & Safety).
3. **Parameterized Configuration (Tham số hóa)**: Mọi con số ngưỡng (`200.000 VNĐ`, `16 tuổi`, `0,8% VAMP`) đều được tách thành biến cấu hình (`CFG_*`) lưu trong Database thay vì hard-code.

### Sơ đồ Kiến trúc Luồng Chạy của Động cơ Quy tắc (Rule Engine Pipeline)

```mermaid
flowchart LR
    subgraph Input["1. DỮ LIỆU ĐẦU VÀO (FACTS)"]
        F1["Payload Yêu cầu\n(Loại ca, Mã đơn, Lý do)"]
        F2["Auto-Evidence Snapshot\n(Log nạp, Log tiêu đồ,\nKYC NĐ 147, Device/IP)"]
    end

    subgraph Guard["2. LỚP KIỂM TRA PHÁP LÝ & ĐẦU VÀO"]
        G1["BR-INT-01..03:\nValidation & Dedup"]
        G2["BR-REC-03 & BR-CMP-*:\nKiểm tra Tuổi <16 (OTP Giám hộ),\nConsent & PCI Masking"]
    end

    subgraph Scoring["3. LỚP CHẤM ĐIỂM ĐỊNH LƯỢNG"]
        S1["Refund Risk Score\n(0 - 100)"]
        S2["Ownership Score (0-100)\nvs. RMT Anomaly Score (0-100)"]
        S3["Scam Link & Velocity Score\n(0 - 100)"]
    end

    subgraph Decision["4. BẢNG QUYẾT ĐỊNH (DECISION TABLES)"]
        DT["Đánh giá theo Hit Policy = FIRST:\n- AUTO_APPROVE (Tự động duyệt)\n- AUTO_REJECT (Tự động từ chối)\n- AUTO_QUARANTINE (Khóa tạm 24h)\n- ESCALATE_CS / FINANCE / T&S"]
    end

    subgraph Output["5. THỰC THI & GHI VẾT"]
        ACT["Gọi API Game Server (Lock/Rollback)\nĐẩy Google Play Review Refund API\nTính SLA & Ghi Audit Log"]
    end

    F1 & F2 --> G1 --> G2 --> S1 & S2 & S3 --> DT --> ACT
```

---

## 2. Nhóm 1: Quy tắc Tiếp nhận, Kiểm tra Đầu vào & Chống Trùng lặp (`BR-INT-*`)

| Mã Quy tắc | Tên Quy tắc | Logic & Điều kiện Kỹ thuật (IF / THEN / ELSE) | Tham số Cấu hình | Hành động Hệ thống & Thông báo Lỗi |
| :---: | :--- | :--- | :--- | :--- |
| **`BR-INT-01`** | Kiểm tra định dạng & Sự tồn tại của Mã giao dịch nạp | **IF** `case_type IN ('REFUND', 'CHARGEBACK')` **THEN** bắt buộc trường `transaction_id` phải khớp biểu thức chính quy theo kênh:<br>- Google Play: `^GPA\.\d{4}-\d{4}-\d{4}-\d{5}(\.\.\d+)?$`<br>- Apple App Store: `^[0-9]{15}$`<br>- Webshop/Cổng nội địa: `^VPAY-[0-9]{8}-[A-Z0-9]{6}$`<br>**AND** `transaction_id` phải tồn tại trong bảng `payment_transactions` với trạng thái `SETTLED`. | `CFG_TXN_MAX_AGE_DAYS = 90` | Nếu không tồn tại hoặc giao dịch đã quá `90 ngày`: Chặn gửi form, trả về mã lỗi `ERR_TXN_NOT_ELIGIBLE` và gợi ý danh sách 5 giao dịch gần nhất của tài khoản. |
| **`BR-INT-02`** | Chống gửi trùng ca (Idempotency & Deduplication) | **IF** tồn tại một ca `existing_case` đang ở trạng thái mở (`status NOT IN ('CLOSED', 'RESOLVED', 'REJECTED')`) có cùng `(player_id, case_type, transaction_id)` hoặc cùng `(target_account_id, 'ACCOUNT_RECOVERY')` trong vòng `72 giờ` qua **THEN** không tạo mã ca mới. | `CFG_DEDUP_WINDOW_HOURS = 72` | Tự động gộp thông tin/tệp đính kèm mới vào ca đang mở `existing_case.case_id`, ghi `Audit Log` và điều hướng người chơi sang trang theo dõi của ca đó. |
| **`BR-INT-03`** | Giới hạn tần suất gửi yêu cầu (Rate Limiting chống Spam) | **IF** một `player_id` hoặc một địa chỉ `client_ip` gửi quá `5 yêu cầu` trong vòng `1 giờ` hoặc có `>= 3 ca bị kết luận là FALSE_CLAIM / ABUSE` trong `30 ngày` gần nhất **THEN** gắn cờ `ABUSE_THROTTLED`. | `CFG_MAX_REQ_PER_HOUR = 5` | Chặn tạo ca tự động trong `24 giờ` đối với luồng hoàn tiền tự động; mọi yêu cầu từ tài khoản này tự động bị đẩy vào hàng đợi `LOW_PRIORITY` cần kiểm tra thủ công. |
| **`BR-INT-04`** | Tự động phân loại mức độ ưu tiên VIP (VIP Tier Routing) | **IF** tổng doanh thu nạp tích lũy của người chơi `lifetime_spend_vnd >= 20.000.000 VNĐ` (`VIP_TIER >=GOLD`) **AND** tài khoản không bị gắn cờ `SCAM_SUSPECT` **THEN** nâng độ ưu tiên ca lên `PRIORITY = HIGH` và rút ngắn 50% thời gian SLA mục tiêu. | `CFG_VIP_GOLD_THRESHOLD = 20000000` | Gắn nhãn `🌟 VIP Player` trên Bàn làm việc Quản lý Ca và phân công ưu tiên cho `ROLE_CS_LEAD` hoặc chuyên viên Senior. |

---

## 3. Nhóm 2: Quy tắc Hoàn tiền, Kháng cáo Chargeback & Google Play API (`BR-REF-*`)

### 3.1. Danh mục Quy tắc Hoàn tiền & Chargeback

| Mã Quy tắc | Tên Quy tắc | Logic & Điều kiện Kỹ thuật | Nguồn Pháp lý / Chính sách |
| :---: | :--- | :--- | :--- |
| **`BR-REF-01`** | Khóa tạm thời số dư vật phẩm ngay khi mở ca (Real-time Inventory Lock) | Khi một ca `REFUND` được tạo cho giao dịch `T`, hệ thống lập tức gọi API sang Game Server để kiểm tra gói vật phẩm của giao dịch `T`. Nếu số lượng vật phẩm chưa sử dụng còn lại trong túi đồ `remaining_qty > 0`, hệ thống thực hiện **Tạm khóa (`LOCKED_FOR_REFUND`)** số lượng đó để ngăn người chơi vừa gửi đơn xin hoàn tiền xong liền vào game tiêu hết trong lúc chờ duyệt. | Giải quyết điểm nghẽn `BN-01.4` & Rủi ro `RSK-03`. |
| **`BR-REF-02`** | Tính Tỷ lệ Tiêu thụ Vật phẩm (`Consumption Ratio`) | Với mỗi giao dịch nạp `T` cấp cho người chơi tập vật phẩm $\{I_1, I_2, \dots, I_n\}$ (bao gồm Kim cương gốc, Kim cương khuyến mãi, Vé quay Gacha):<br>$$\text{Consumption Ratio } (CR) = \frac{\text{Giá trị quy đổi vật phẩm đã tiêu dùng / chuyển đi}}{\text{Tổng giá trị gói vật phẩm đã giao}} \times 100\%$$<br>- $CR = 0\%$: `UNCONSUMED` (Chưa tiêu thụ).<br>- $0\% < CR < 100\%$: `PARTIALLY_CONSUMED` (Đã tiêu thụ một phần).<br>- $CR = 100\%$: `FULLY_CONSUMED` (Đã tiêu thụ toàn bộ). | Chuẩn dữ liệu của **Google Play Review Refund API** (`consumptionState`). |
| **`BR-REF-03`** | Đồng bộ tự động sang **Google Play Review Refund API** | Đối với mọi đơn hàng kênh `GOOGLE_PLAY` (đặc biệt là đơn sau **03/08/2026**):<br>1. Ngay khi Game Server xác nhận đã cộng đồ vào túi (`in_game_deliveries.status = DELIVERED`) hoặc khi tỷ lệ tiêu thụ $CR > 0\%$, hoặc khi Google Play gọi webhook truy vấn hoàn tiền, Hub tự động đẩy bản tin JSON qua endpoint `reviewRefund` gồm: `orderId`, `deliveryStatus`, `consumptionState`, `consumptionRatio`, `accountAgeDays`, và `priorRefundCount`.<br>2. Nếu $CR > 0\%$ và `deliveryStatus = DELIVERED`, kèm khuyến nghị `refundRecommendation = REJECT_REFUND`. | Chính sách Chargeback & Review Refund API của Google Play (03/08/2026). |
| **`BR-REF-04`** | Tự động Thu hồi Vật phẩm khi Duyệt Hoàn tiền (Atomic Rollback) | Một lệnh duyệt hoàn tiền (`APPROVE_REFUND`) **chỉ được phép thực thi thanh toán** sau khi Game Server trả về mã xác nhận `ROLLBACK_SUCCESS` (đã trừ thành công 100% vật phẩm của gói nạp đó khỏi túi đồ người chơi). Nếu `ROLLBACK_FAILED` (do người chơi đã lách tiêu mất đồ), ca lập tức chuyển sang trạng thái `REJECTED_CONSUMED` hoặc đẩy sang Kế toán kiểm tra. | Bảo vệ tài sản ảo & chống lỗi Race Condition. |
| **`BR-REF-05`** | Tự động kích hoạt Kháng cáo Chargeback (`Auto-Representment`) | Khi nhận Webhook `CHARGEBACK_OPENED` (mã TC15 từ Visa/Mastercard hoặc Dispute từ Google Play/Apple):<br>- **IF** `delivery_status = DELIVERED` **AND** (`consumption_ratio > 0%` **OR** `login_device_match = TRUE` trên thiết bị quen thuộc của người chơi) **THEN** hệ thống tự động tạo gói bằng chứng **Representment Evidence Pack** (gồm Log giao dịch, IP, Device ID, Timestamp nhận đồ, Timestamp tiêu đồ, Lịch sử 3 giao dịch nạp thành công trước đó trên cùng thiết bị) và chuyển Kế toán duyệt nộp kháng cáo. | Chính sách Google Play (08/2026) & Quy trình kháng cáo Visa/Mastercard. |
| **`BR-REF-06`** | Xử lý Tài khoản Thua Chargeback hoặc Cố tình Quỵt tiền (`Chargeback Debt & Clawback`) | **IF** một giao dịch đã bị Ngân hàng/Store cưỡng chế trừ tiền (`CHARGEBACK_LOST` hoặc `FORCED_REFUND`) trong khi người chơi **đã tiêu thụ vật phẩm ($CR > 0\%$)** **THEN**:<br>1. Hệ thống trừ âm số dư Kim cương của nhân vật (`negative_balance_clawback`).<br>2. Tạm khóa đăng nhập tài khoản (`SUSPENDED_CHARGEBACK_DEBT`) cho đến khi người chơi nạp bù số dư âm, đồng thời đưa `device_fingerprint` và `masked_pan_token` vào danh sách hạn chế thanh toán (`Payment Blocklist`). | Chống trục lợi nạp tiền quay Gacha rồi báo ngân hàng hủy giao dịch. |

### 3.2. Bảng Quyết định Phân luồng Hoàn tiền (`DT-REF-01`: Refund Decision Table)

> **Hit Policy**: `FIRST` (Đánh giá từ dòng `R1` xuống `R7`, khớp dòng nào đầu tiên sẽ thực thi ngay hành động của dòng đó).

| Rule ID | Trạng thái Giao đồ (`delivery_status`) | Tỷ lệ Tiêu thụ ($CR$) | Thời gian từ lúc nạp ($\Delta t$) | Số tiền giao dịch (`amount_vnd`) | Số lần đã Refund trong 90 ngày | Cờ Rủi ro / Gian lận (`fraud_flag`) | **Quyết định của Rule Engine (`Decision`)** | **Hành động Tự động của Hệ thống (`System Action`)** |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :--- | :--- |
| **`R1`** | `FAILED` (Lỗi chưa giao đồ) | `0%` | `<= 48 giờ` | `<= 500.000đ` | `< 3 lần` | `FALSE` | 🟢 **`AUTO_APPROVE_OR_RETRY`** | Hỏi người chơi muốn **Nhận bù vật phẩm + 5% quà xin lỗi** hay **Hoàn tiền 100%**. Nếu chọn hoàn tiền $\rightarrow$ Hoàn tự động trong `< 5 phút`. |
| **`R2`** | `FAILED` (Lỗi chưa giao đồ) | `0%` | Bất kỳ | `> 500.000đ` | Bất kỳ | Bất kỳ | 🟡 **`ESCALATE_FINANCE_PRIORITY`** | Chuyển thẳng Kế toán đối soát kiểm tra cổng thanh toán (SLA `< 4 giờ`) để hoàn tiền hoặc cộng bù đồ. |
| **`R3`** | `DELIVERED` | `0%` (Chưa tiêu) | `<= 24 giờ` | `<= 200.000đ` | `0 lần` | `FALSE` | 🟢 **`AUTO_APPROVE_WITH_ROLLBACK`** | Gọi API thu hồi 100% vật phẩm (`BR-REF-04`) $\rightarrow$ Thành công thì tự động duyệt hoàn tiền (`< 5 phút`). |
| **`R4`** | `DELIVERED` | `0%` (Chưa tiêu) | `<= 48 giờ` | `200.000đ - 2.000.000đ` | `<= 1 lần` | `FALSE` | 🟡 **`ESCALATE_CS_TIER2`** | Khóa tạm số dư vật phẩm (`BR-REF-01`), chuyển CSKH Tier 2 / Kế toán duyệt thu hồi đồ & hoàn tiền (SLA `< 12 giờ`). |
| **`R5`** | `DELIVERED` | `> 0%` (Đã tiêu 1 phần hoặc hết) | Bất kỳ | Bất kỳ | Bất kỳ | `FALSE` (Không phải trẻ em `<16t` nạp lén lần đầu) | 🔴 **`AUTO_REJECT_CONSUMED`** | Tự động từ chối hoàn tiền; đồng bộ `consumptionState = CONSUMED` sang **Google Play Review Refund API** (`BR-REF-03`); gửi thông báo kèm log thời điểm tiêu đồ cho người chơi. |
| **`R6`** | `DELIVERED` | `> 0%` | `<= 72 giờ` | Bất kỳ | `0 lần` | `MINOR_UNAUTH_CLAIM` (Phụ huynh báo trẻ `<16t` nạp không phép lần đầu) | 🟠 **`ESCALATE_FINANCE_GUARDIAN`** | Yêu cầu xác thực OTP Người giám hộ (`BR-REC-03`); chuyển Kế toán & CS Lead xem xét hỗ trợ thiện chí 1 lần duy nhất (thu hồi đồ/trừ âm Kim cương + khóa tính năng nạp của tài khoản trẻ em). |
| **`R7`** | `DELIVERED` | Bất kỳ | `> 48 giờ` hoặc Bất kỳ | Bất kỳ | `>= 2 lần` | `TRUE` | 🔴 **`AUTO_REJECT_AND_FLAG`** | Từ chối hoàn tiền; tạo sẵn gói bằng chứng phòng trường hợp người chơi mở Chargeback ngân hàng (`BR-REF-05`). |

---

## 4. Nhóm 3: Quy tắc Khôi phục Tài khoản, Chấm điểm Chủ sở hữu & Chống RMT Recall (`BR-REC-*`)

### 💡 Góc học tập BA & IT: Cách thiết kế Thuật toán Kép chống "Chủ cũ bán nick rồi báo mất đòi lại"
Như đã phát hiện trong buổi phỏng vấn Trưởng nhóm Trust & Safety (`EL-03`), nếu hệ thống chỉ tính **1 điểm số duy nhất** dựa trên giấy tờ gốc (CCCD, SĐT đăng ký đầu tiên), kẻ bán tài khoản sẽ luôn đạt `100/100 điểm` và dễ dàng qua mặt hệ thống để cướp lại tài khoản từ người mua!
Vì vậy, chúng ta thiết kế **Mô hình Chấm điểm 2 Trục Độc lập (2D Scoring Matrix)**:
- **Trục X — `Ownership Verification Score` ($S_{\text{own}} \in [0, 100]$)**: Đo mức độ khớp thông tin định danh gốc của người yêu cầu.
- **Trục Y — `RMT & Account Selling Anomaly Score` ($S_{\text{rmt}} \in [0, 100]$)**: Đo xác suất tài khoản này vừa được chủ cũ **chủ động bàn giao/bán** chứ không phải bị hacker tấn công.

```mermaid
quadrantChart
    title Ma tran Phan luong Khoi phuc Tai khoan (Ownership Score vs. RMT Anomaly Score)
    x-axis "Ownership Score Thap (< 50)" --> "Ownership Score Cao (>= 80)"
    y-axis "RMT Anomaly Thap (< 40: Bi hack that)" --> "RMT Anomaly Cao (>= 60: Dau hieu Mua ban RMT)"
    quadrant-1 "CANH BAO DO: Nghi van Chu cu ban nick roi doi lai! -> Chuyen Trust & Safety"
    quadrant-2 "Tu choi + Canh bao Gian lan"
    quadrant-3 "Tu dong Tu choi hoac Yeu cau Bo sung Bang chung"
    quadrant-4 "LUONG XANH: Chu that bi hack -> Cho phep CSKH Khoi phuc nhanh"
    "Ca A: Chu that bi hack (Own=90, RMT=15)": [0.88, 0.18]
    "Ca B: Chu cu ban nick roi bao mat (Own=95, RMT=82)": [0.92, 0.84]
    "Ca C: Ke gian mo thong tin (Own=25, RMT=20)": [0.25, 0.22]
    "Ca D: Nguoi mua nick doi doi SDT (Own=35, RMT=75)": [0.35, 0.76]
```

### 4.1. Quy tắc `BR-REC-01`: Công thức Tính Điểm Xác minh Chủ sở hữu Gốc ($S_{\text{own}}$)

Hệ thống tự động đối chiếu thông tin người yêu cầu cung cấp với dữ liệu gốc trong `player_kyc_profiles` (Nghị định 147/2024), `player_devices_ips` và `payment_transactions`:

$$S_{\text{own}} = W_1 \cdot M_{\text{phone}} + W_2 \cdot M_{\text{kyc}} + W_3 \cdot M_{\text{device}} + W_4 \cdot M_{\text{receipt}} + W_5 \cdot M_{\text{history}}$$

| Biến số | Tiêu chí Đối chiếu Tự động ở Backend | Trọng số Điểm tối đa | Điều kiện Ghi nhận Điểm |
| :---: | :--- | :---: | :--- |
| $M_{\text{phone}}$ | **SĐT định danh gốc theo Nghị định 147/2024** | **30 điểm** | - **30đ**: Nhập đúng SĐT đăng ký đầu tiên VÀ xác thực được OTP trên SĐT đó (sim vẫn giữ).<br>- **15đ**: Nhập đúng SĐT đăng ký đầu tiên nhưng báo mất SIM (không nhận được OTP).<br>- **0đ**: Nhập sai SĐT gốc. |
| $M_{\text{kyc}}$ | **Họ tên, Ngày sinh & Số CCCD/Định danh (NĐ 147)** | **25 điểm** | - **25đ**: Khớp 100% Số CCCD + Họ tên + Ngày sinh đã xác thực trong hồ sơ NĐ 147.<br>- **10đ**: Khớp Họ tên + Ngày sinh (đối với tài khoản cũ chưa cập nhật đủ CCCD).<br>- **0đ**: Sai thông tin định danh. |
| $M_{\text{device}}$ | **Thiết bị gốc thường dùng (`Historical Trusted Device`)** | **20 điểm** | - **20đ**: Gửi yêu cầu trực tiếp từ `device_fingerprint` đã chơi `> 30 ngày` trên tài khoản đó.<br>- **10đ**: Nêu đúng Model máy đăng ký đầu tiên (`first_device_model`) và khu vực IP quen thuộc.<br>- **0đ**: Thiết bị và IP hoàn toàn lạ. |
| $M_{\text{receipt}}$ | **Hóa đơn nạp IAP đầu tiên / gần nhất (`Historical Receipt`)** | **15 điểm** | - **15đ**: Cung cấp đúng tối thiểu 2 mã giao dịch `GPA.xxxx` / `VPAY-xxxx` cách thời điểm mất nick `> 14 ngày`.<br>- **0đ**: Không có hoặc chỉ cung cấp giao dịch vừa nạp trong 3 ngày gần đây (người mua nick cũng có thể tự nạp mới). |
| $M_{\text{history}}$ | **Câu hỏi bảo mật hành vi trong game** | **10 điểm** | - **10đ**: Trả lời đúng Ngày/Tháng tạo nhân vật và Tên nhân vật phụ / Bang hội đầu tiên. |
| **Tổng** | **Điểm Xác minh Chủ sở hữu ($S_{\text{own}}$)** | **100 điểm** | - $S_{\text{own}} \ge 80$: **Cao (`HIGH_MATCH`)**<br>- $50 \le S_{\text{own}} < 80$: **Trung bình (`PARTIAL_MATCH`)**<br>- $S_{\text{own}} < 50$: **Thấp (`LOW_MATCH`)** |

### 4.2. Quy tắc `BR-REC-02`: Công thức Tính Điểm Bất thường Mua bán Tài khoản ($S_{\text{rmt}}$)

Hệ thống tự động quét lịch sử sự kiện bảo mật (`security_telemetry_logs`) trong vòng `30 ngày` trước thời điểm báo mất tài khoản để tính điểm $S_{\text{rmt}}$:

| Mã Tín hiệu | Dấu hiệu Kỹ thuật trong Telemetry Log (RMT Recall Signatures) | Điểm cộng vào $S_{\text{rmt}}$ | Giải thích Nghiệp vụ (Tại sao đây là dấu hiệu bán nick chứ không phải bị hack?) |
| :---: | :--- | :---: | :--- |
| **`SIG-RMT-1`** | Đổi SĐT/Email liên kết thành công bằng **mã OTP gửi về chính thiết bị/SĐT gốc của chủ cũ** mà không có bất kỳ lần đăng nhập sai mật khẩu nào trước đó. | **`+35 điểm`** | Khi bán nick, chủ cũ trực tiếp đọc mã OTP cho người mua hoặc trung gian để đổi SĐT sang số của người mua một cách hợp lệ. |
| **`SIG-RMT-2`** | Ngay trước khi đổi SĐT (`trong vòng 24h`), chủ cũ đăng nhập trên thiết bị gốc mở xem toàn bộ kho đồ, bảng tướng, trang bị nhưng không đánh trận nào. | **`+15 điểm`** | Hành vi điển hình của người bán nick vào game chụp ảnh màn hình kho đồ để đăng bài rao bán trên Facebook/Zalo. |
| **`SIG-RMT-3`** | Sau khi đổi sang thiết bị mới ở Tỉnh/Thành phố khác, tài khoản hoạt động bình thường và **phát sinh giao dịch nạp IAP mới** trong `>= 3 ngày`, sau đó chủ cũ mới gửi đơn báo "bị hack". | **`+30 điểm`** | Nếu bị hack thật, chủ tài khoản báo mất ngay lập tức hoặc hacker sẽ tẩu tán đồ ngay. Việc để người mới chơi và nạp thêm tiền nhiều ngày rồi mới báo mất là chiêu đợi người mua nạp thêm tiền rồi cướp lại nick! |
| **`SIG-RMT-4`** | Thiết bị mới hoặc SĐT mới từng xuất hiện trên các tài khoản khác có lịch sử giao dịch với các tài khoản "Trung gian / Shop bán acc" đã bị gắn cờ. | **`+20 điểm`** | Dấu hiệu giao dịch qua cò/shop mua bán tài khoản. |

- **Ngưỡng kết luận $S_{\text{rmt}}$**:
  - $S_{\text{rmt}} < 40$: **`NORMAL_OR_GENUINE_ATO`** (Có dấu hiệu bị hack thật như đăng nhập từ IP Proxy/VPN lạ, bruteforce, hoặc mất SIM).
  - $40 \le S_{\text{rmt}} < 60$: **`SUSPICIOUS_TRANSFER`** (Nghi ngờ chuyển nhượng tài khoản).
  - $S_{\text{rmt}} \ge 60$: **`HIGH_RMT_RECALL_RISK`** (Cảnh báo đỏ: Chủ cũ bán tài khoản rồi báo mất đòi lại!).

### 4.3. Quy tắc `BR-REC-03`: Quy tắc Bắt buộc Người giám hộ cho Tài khoản dưới 16 tuổi (Nghị định 147/2024/NĐ-CP)

- **Điều kiện kích hoạt**: Khi hệ thống truy vấn bảng `player_kyc_profiles` theo `target_account_id` và phát hiện $\text{Tuổi hiện tại} = (\text{Current Date} - \text{date\_of\_birth}) < 16 \text{ tuổi}$ (`age_group = 'UNDER_16'`).
- **Quy tắc bắt buộc**:
  1. Mọi yêu cầu **Khôi phục tài khoản / Đổi SĐT định danh** hoặc **Yêu cầu hoàn tiền** từ tài khoản `< 16 tuổi` **bắt buộc phải đính kèm bước xác thực của Cha mẹ / Người giám hộ** đã đăng ký trong bảng `guardian_consents` (`guardian_full_name`, `guardian_phone`, `guardian_cccd_masked`).
  2. Hệ thống gửi mã **OTP Giám hộ** trực tiếp tới `guardian_phone`. Nếu chưa có xác nhận OTP của Người giám hộ (hoặc biên bản xác minh của CSKH với Người giám hộ), hệ thống **khóa cứng nút `Approve Recovery / Change Phone`** trên giao diện nhân viên để đảm bảo tuân thủ 100% **Nghị định 147/2024/NĐ-CP**.

### 4.4. Bảng Quyết định Phân luồng Khôi phục Tài khoản (`DT-REC-01`: Account Recovery Decision Table)

| Rule ID | Nhóm Tuổi (`age_group`) | Trạng thái Đồng thuận Giám hộ (`guardian_verified`) | Điểm Chủ sở hữu ($S_{\text{own}}$) | Điểm Bất thường Mua bán ($S_{\text{rmt}}$) | **Quyết định của Rule Engine (`Decision`)** | **Hành động Hệ thống & Kịch bản Xử lý (`System Action & Playbook`)** |
| :---: | :---: | :---: | :---: | :---: | :--- | :--- |
| **`RC1`** | `UNDER_16` | `FALSE` (Chưa xác thực Giám hộ) | Bất kỳ | Bất kỳ | ⏸️ **`HOLD_AWAIT_GUARDIAN_OTP`** | Tạm dừng xử lý; gửi SMS OTP/Link xác nhận tới SĐT Người giám hộ đã đăng ký theo NĐ 147 (`BR-REC-03`). |
| **`RC2`** | `16_OR_OLDER` (hoặc `UNDER_16` đã có `guardian_verified = TRUE`) | Hợp lệ | `>= 80` (Cao) | `< 40` (Thấp - Bị hack thật) | 🟢 **`FAST_TRACK_RECOVERY`** | Cho phép CSKH Tier 1/2 duyệt khôi phục nhanh (SLA `< 12 giờ`): Reset phiên đăng nhập của kẻ gian, khôi phục SĐT/Email về SĐT định danh gốc NĐ 147. |
| **`RC3`** | Hợp lệ | Hợp lệ | `>= 80` (Cao) | `>= 60` (**Cảnh báo bán nick đòi lại!**) | 🔴 **`FLAG_RMT_RECALL_TO_TS`** | **Cấm CSKH trả nick!** Tự động gắn cờ `SUSPECTED_RMT_RECALL`, tạm khóa tài khoản 72h, chuyển thẳng **Trust & Safety** điều tra hành vi mua bán tài khoản trái phép (`BR-REC-02`). |
| **`RC4`** | Hợp lệ | Hợp lệ | `50 - 79` (Trung bình) | `< 60` | 🟡 **`REQUEST_MORE_EVIDENCE_CS2`** | Hệ thống tự động gửi thông báo chỉ rõ cho người chơi cần bổ sung hạng mục nào còn thiếu (ví dụ: Mã hóa đơn nạp hoặc câu hỏi lịch sử nhân vật) và chuyển CSKH Tier 2 thẩm định. |
| **`RC5`** | Hợp lệ | Hợp lệ | `< 50` (Thấp) | `>= 60` (Người mua nick muốn đổi thông tin gốc) | 🔴 **`REJECT_RMT_BUYER_CLAIM`** | Từ chối yêu cầu thay đổi thông tin định danh gốc; viện dẫn quy định không công nhận giao dịch mua bán tài khoản ngoài luồng theo Điều khoản dịch vụ & Nghị định 147/2024. |
| **`RC6`** | Hợp lệ | Hợp lệ | `< 50` (Thấp) | `< 60` | 🔴 **`AUTO_REJECT_INSUFFICIENT_PROOF`** | Tự động từ chối do không chứng minh được quyền sở hữu tài khoản; ghi nhận lịch sử để chống dò thông tin (Social Engineering). |

---

## 5. Nhóm 4: Quy tắc Điều tra Lừa đảo, Đồ thị Liên kết & Tạm khóa (`BR-SCM-*`)

| Mã Quy tắc | Tên Quy tắc | Logic & Điều kiện Kỹ thuật (Graph & Velocity Rules) | Hành động Tự động của Hệ thống (`System Action`) |
| :---: | :--- | :--- | :--- |
| **`BR-SCM-01`** | Tự động Tạm khóa Giao dịch Khẩn cấp (`Auto-Quarantine 24h`) | **IF** một tài khoản bị tố cáo `suspect_account_id` thỏa mãn **1 trong 3 điều kiện** sau:<br>1. Bị `>= 2 người chơi độc lập` (khác Device & IP) báo cáo lừa đảo trong vòng `24 giờ`;<br>2. Nhận vật phẩm/tiền ảo từ một tài khoản vừa báo bị hack (`ATO`) trong vòng `60 phút` trước khi nạn nhân gửi đơn;<br>3. Có liên kết bậc 1 (chung `device_fingerprint`) với một tài khoản đã bị khóa vì tội lừa đảo (`CONFIRMED_SCAMMER`).<br>**THEN** kích hoạt trạng thái `QUARANTINED_24H`. | Gọi API Game Server **khóa tức thời tính năng Giao dịch/Chuyển đồ/Chợ (`TRADE_LOCKED`) trong 24 giờ** của tài khoản nghi phạm (tốc độ phản ứng `< 10 giây` từ lúc nhận báo cáo để chặn điểm nghẽn tẩu tán đồ `BN-03.1`), đồng thời đẩy ca lên đỉnh hàng đợi của **Trust & Safety** (`SLA < 2 giờ`). |
| **`BR-SCM-02`** | Thuật toán Xây dựng Đồ thị Liên kết Tài khoản (`Account Link Graph Construction`) | Khi chuyên viên Trust & Safety mở một ca lừa đảo, hệ thống tự động truy vấn mở rộng `2 bậc (2-hop BFS Graph)` từ tài khoản nghi phạm `suspect_account_id` để vẽ đồ thị các nút tài khoản liên kết thông qua 3 loại cạnh (Edges):<br>- **Cạnh Thiết bị (`SHARED_DEVICE` — Trọng số rủi ro: Cao nhất)**: Cùng `device_fingerprint` hoặc `advertising_id`.<br>- **Cạnh Mạng (`SHARED_IP_SUBNET` — Trọng số rủi ro: Trung bình)**: Cùng địa chỉ IP tĩnh hoặc đăng nhập đồng thời từ cùng một subnet `/24` trong khoảng thời gian `< 15 phút`.<br>- **Cạnh Luồng Tài sản (`UNBALANCED_ASSET_FLOW` — Trọng số rủi ro: Cao)**: Giao dịch chuyển vật phẩm/tiền tệ trong game một chiều (giá trị chênh lệch `> 90%`) để gom đồ về tài khoản kho (`Vault/Mule Account`). | Hiển thị sơ đồ mạng lưới lừa đảo trực quan trên màn hình Quản lý ca, tự động đánh dấu tài khoản nào là **Acc đi lừa (Lure Account)**, tài khoản nào là **Acc trung gian (Mule)** và tài khoản nào là **Acc kho chứa (Vault)**. |
| **`BR-SCM-03`** | Xử phạt theo Cụm & Thu hồi Tài sản Lừa đảo (`Cluster Ban & Asset Clawback`) | Khi chuyên viên Trust & Safety xác nhận một ca lừa đảo là đúng sự thật (`VERIFIED_SCAM`):<br>1. Cho phép chọn khóa vĩnh viễn (`PERMANENT_BAN`) toàn bộ cụm tài khoản trên Đồ thị Liên kết có chung `SHARED_DEVICE` và các tài khoản `Vault` đang giữ vật phẩm tang vật.<br>2. Nếu vật phẩm bị lừa vẫn đang nằm nguyên trong túi đồ của các tài khoản thuộc cụm lừa đảo (nhờ `BR-SCM-01` khóa kịp thời), hệ thống hỗ trợ lệnh **Thu hồi & Hoàn trả vật phẩm gốc (`Asset Restoration`)** về lại hộp thư nhân vật của nạn nhân. | Thực thi lệnh khóa cụm và trả đồ qua Game Server API; bắt buộc Quản lý Vận hành (`ROLE_OPS_MANAGER`) đồng phê duyệt (Dual-Approval) nếu tổng giá trị vật phẩm hoàn trả `> 5.000.000 VNĐ`. |
| **`BR-SCM-04`** | Quy tắc Pháp lý về Tranh chấp Mua bán Tài khoản/Vật phẩm bằng Tiền thật (`RMT Non-Mediation Rule`) | **IF** nội dung báo cáo lừa đảo là do người chơi tự nguyện chuyển tiền mặt/chuyển khoản ngân hàng bên ngoài game cho người chơi khác để mua bán tài khoản hoặc vật phẩm ảo (RMT) rồi bị chặn liên lạc **THEN**:<br>1. Hệ thống **tuyệt đối không đóng vai trò trọng tài phân xử tiền mặt** và không bồi hoàn tiền/vật phẩm cho giao dịch mua bán trái quy định.<br>2. Tuy nhiên, hệ thống **vẫn xử lý tài khoản kẻ lừa đảo** theo hành vi vi phạm Điều khoản dịch vụ & Nghị định 147/2024 (khóa tài khoản lừa đảo để bảo vệ cộng đồng), đồng thời lưu trữ gói bằng chứng log định danh để bàn giao cho Cơ quan Công an khi có yêu cầu hợp pháp (`ACT-15`). | Tuân thủ chặt chẽ **Nghị định 147/2024/NĐ-CP** (không cổ xúy hoặc làm trung gian giao dịch vật phẩm ảo/tài khoản) và bảo vệ nhà phát hành khỏi rủi ro pháp lý. |

---

## 6. Nhóm 5: Quy tắc SLA, Giám sát Visa VAMP & Tuân thủ Pháp lý/Bảo mật (`BR-SLA-*` & `BR-CMP-*`)

### 6.1. Quy tắc Thời hạn Xử lý & Leo thang Cảnh báo (`BR-SLA-01`, `BR-SLA-02`)

| Loại Ca / Kênh Sự việc | Thời gian Phản hồi Đầu tiên (First Response SLA) | Thời gian Giải quyết Mục tiêu (Resolution SLA) | Mốc Cảnh báo Vàng (`SLA Warning - 75%`) | Mốc Cảnh báo Đỏ & Tự động Leo thang (`SLA Breach - 90%`) |
| :--- | :---: | :---: | :---: | :--- |
| **Hoàn tiền tự động (`Low Risk Refund`)** | `< 1 phút` | `< 5 phút` (Auto) | 3 phút | 5 phút $\rightarrow$ Chuyển CSKH Tier 2 nếu lỗi API. |
| **Hoàn tiền cần thẩm định (`Manual Refund`)** | `< 2 giờ` | `< 12 giờ` (VIP: `< 6 giờ`) | 9 giờ | 10,5 giờ $\rightarrow$ Ping trực tiếp `ROLE_CS_LEAD` & `ROLE_FINANCE`. |
| **Kháng cáo Chargeback Google Play / Store** | `< 4 giờ` (Gom bằng chứng) | `< 48 giờ` nội bộ (Trước hạn Store 5–7 ngày) | 36 giờ | 42 giờ $\rightarrow$ Cảnh báo khẩn cấp cho Kế toán trưởng & Ops Manager. |
| **Kháng cáo Chargeback Thẻ Quốc tế (Visa/MC)** | `< 4 giờ` | `< 72 giờ` nội bộ (Trước hạn Acquirer 7–10 ngày) | 48 giờ | 64 giờ $\rightarrow$ Cảnh báo khẩn cấp để không thua tự động do quá hạn. |
| **Khôi phục Tài khoản chuẩn (`Standard Recovery`)** | `< 2 giờ` | `< 24 giờ` (VIP: `< 12 giờ`) | 18 giờ | 21 giờ $\rightarrow$ Leo thang lên `ROLE_CS_LEAD`. |
| **Tranh chấp Tài khoản nghi vấn Bán nick (`RMT Recall`)** | `< 4 giờ` (Khóa tạm) | `< 48 giờ` (Điều tra T&S) | 36 giờ | 42 giờ $\rightarrow$ Leo thang lên Trưởng nhóm Trust & Safety. |
| **Báo cáo Lừa đảo đang diễn ra (`Active Scam`)** | `< 10 giây` (Auto-Quarantine) / `< 2 giờ` (Người đọc) | `< 24 giờ` | 18 giờ | 21 giờ $\rightarrow$ Gia hạn Quarantine thêm 24h & báo Trưởng nhóm T&S. |

### 6.2. Quy tắc Giám sát & Cảnh báo Sớm Ngưỡng Visa VAMP 1,5% (`BR-SLA-03`)

- **Công thức tính thời gian thực (Rolling 30-Day & Current Calendar Month)**:
  $$\text{Visa VAMP Ratio} = \frac{\text{Count}(\text{TC40 Fraud Notifications}) + \text{Count}(\text{TC15 Chargeback Disputes})}{\text{Count}(\text{Settled Visa CNP Transactions})} \times 100\%$$
  *(Tham chiếu: Ngưỡng "Excessive" của Visa APAC từ **01/04/2026** là **1,5%** kèm điều kiện số lượng vụ tối thiểu hoặc ngưỡng giám sát của Acquirer).*
- **3 Cấp độ Hành động Tự động của Hệ thống theo Ngưỡng VAMP**:
  1. 🟢 **Trạng thái An toàn ($\text{VAMP Ratio} < 0,80\%$ — Mục tiêu vận hành $< 0,65\%$ )**: Vận hành bình thường; tự động kháng cáo các ca có bằng chứng tiêu thụ.
  2. 🟡 **Cảnh báo Vàng ($0,80\% \le \text{VAMP Ratio} < 1,00\%$ — `VAMP_WARNING`)**:
     - Hiển thị banner cảnh báo vàng trên Dashboard KPI và gửi thông báo cho `ROLE_OPS_MANAGER` + `ROLE_FINANCE`.
     - Tự động kích hoạt chế độ **Proactive Refund (Hoàn tiền chủ động trước khi thành Chargeback)**: Với các giao dịch thẻ Visa trên Webshop có dấu hiệu rủi ro cao hoặc người chơi vừa khiếu nại gay gắt với giá trị `<= 500.000 VNĐ`, hệ thống gợi ý hoàn tiền chủ động ngay lập tức để ngăn người chơi gọi ngân hàng mở mã tranh chấp `TC15`.
  3. 🔴 **Cảnh báo Đỏ ($\text{VAMP Ratio} \ge 1,00\%$ — `VAMP_CRITICAL`, cách trần phạt Visa 0,5%)**:
     - Tự động siết chặt quy tắc thanh toán kênh thẻ CNP: Bắt buộc xác thực **3D Secure 2.0 (3DS2)** cho 100% giao dịch thẻ và tạm thời giới hạn số lần nạp bằng thẻ quốc tế tối đa `2 giao dịch/ngày` đối với tài khoản mới tạo `< 14 ngày`.

### 6.3. Quy tắc Bảo vệ Dữ liệu Cá nhân, Kiểm toán & PCI DSS (`BR-CMP-01` .. `BR-CMP-05`)

| Mã Quy tắc | Tên Quy tắc Tuân thủ | Cơ sở Pháp lý / Tiêu chuẩn | Quy định Kỹ thuật Bắt buộc trong Thiết kế Hệ thống |
| :---: | :--- | :--- | :--- |
| **`BR-CMP-01`** | Thu thập Sự đồng ý Xử lý Dữ liệu Cá nhân (`Explicit Consent`) | **Luật Bảo vệ dữ liệu cá nhân số 91/2025/QH15** & **Nghị định 356/2025/NĐ-CP** (hiệu lực 01/01/2026) | Trên Cổng tiếp nhận người chơi, nút `Gửi yêu cầu` chỉ được kích hoạt khi người chơi (hoặc Người giám hộ) tích chọn ô đồng ý cho phép nhà phát hành thu thập và đối chiếu dữ liệu cá nhân/log thiết bị trong phạm vi giải quyết khiếu nại. Hệ thống lưu lại `consent_timestamp`, `consent_version` và `consent_ip` vào bảng `cases`. |
| **`BR-CMP-02`** | Mặc định Che dấu Dữ liệu Cá nhân (`Default PII Masking`) | **Luật BVDLCN 91/2025/QH15** & **Nghị định 356/2025/NĐ-CP** | Toàn bộ API trả dữ liệu về giao diện nhân viên mặc định che dấu các trường nhạy cảm:<br>- Số điện thoại: `098***456` (Chỉ hiện 3 số đầu, 3 số cuối).<br>- Số CCCD: `0792******89` (Chỉ hiện 4 số đầu, 2 số cuối).<br>- Email: `hie***@gmail.com`.<br>- Việc đối chiếu khớp (`Match / Mismatch`) được thực hiện bằng hàm băm (`SHA-256 + Salt`) hoặc so sánh ở tầng Backend và trả về cờ boolean `is_phone_matched = true`. |
| **`BR-CMP-03`** | Giải mã Có Kiểm soát & Nhật ký Kiểm toán Bất biến (`Just-in-Time Unmasking & Immutable Audit Log`) | **Luật BVDLCN 91/2025/QH15** & **Nghị định 356/2025/NĐ-CP** | Chỉ các vai trò được cấp quyền trong Ma trận RBAC (`ROLE_CS_LEAD`, `ROLE_TRUST_SAFETY`, `ROLE_COMPLIANCE_DPO`) mới có nút `👁️ Xem dữ liệu gốc (30s)`. Khi bấm nút, hệ thống bắt buộc chọn `reason_code` + gắn với `case_id` đang mở, ghi đồng bộ 1 bản ghi vào bảng `audit_logs` (bảng này bị thu hồi quyền `UPDATE` và `DELETE` ở cấp Database User) trước khi trả dữ liệu rõ về màn hình trong 30 giây. |
| **`BR-CMP-04`** | Tuyệt đối Không Lưu trữ Dữ liệu Thẻ Đầy đủ (`Zero Full-PAN Policy`) | **PCI DSS v4.0.1** (06/2024) | 1. Database của Hub chỉ lưu trường `masked_pan` (ví dụ `4111-XXXX-XXXX-4242`), `card_brand` (`VISA`, `MASTERCARD`) và `gateway_txn_ref`.<br>2. Khi người chơi nhập mô tả văn bản trên form tiếp nhận, bộ lọc Regex Luhn-check tự động quét mọi chuỗi 13–19 chữ số giống số thẻ ngân hàng và thay thế tức thời bằng `[REDACTED-CARD-NUMBER]` trước khi lưu vào Database. |
| **`BR-CMP-05`** | Thời hạn Lưu trữ & Tự động Ẩn danh hóa (`Data Retention & Anonymization`) | **Nghị định 356/2025/NĐ-CP** & **Nghị định 147/2024/NĐ-CP** | 1. Tệp ảnh đính kèm chứa giấy tờ tùy thân (ảnh chụp CCCD/khuôn mặt) phục vụ khôi phục tài khoản chỉ được lưu hoạt động trong `180 ngày` kể từ ngày đóng ca (`case_closed_at`), sau đó CronJob tự động xóa file ảnh gốc và chỉ giữ lại biên bản kết quả xác minh (`Verification Hash & Result`).<br>2. Dữ liệu đối soát giao dịch tài chính và Nhật ký kiểm toán (`audit_logs`) được lưu trữ tối thiểu `5 năm` (60 tháng) theo quy định kế toán và thanh tra. |
