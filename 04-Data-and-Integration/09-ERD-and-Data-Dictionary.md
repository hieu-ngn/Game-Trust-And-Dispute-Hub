# 09. ERD & Data Dictionary (Sơ đồ Thực thể Liên kết 3NF & Từ điển Dữ liệu)

> **Mã tài liệu**: `BA-GTDH-09`  
> **Phiên bản**: `1.0`  
> **Giai đoạn BABOK**: Requirements Analysis and Design Definition (Data Modeling & Information Architecture)  
> **Chuẩn áp dụng**: Crow's Foot Relational ERD (3NF) · Phân loại Bảo mật Dữ liệu theo **Luật BVDLCN 91/2025/QH15**, **Nghị định 356/2025/NĐ-CP**, **Nghị định 147/2024/NĐ-CP** và **PCI DSS v4.0.1**  
> **Mục đích**: Thiết kế mô hình cơ sở dữ liệu quan hệ gồm **12 bảng cốt lõi**, định nghĩa khóa chính (`PK`), khóa ngoại (`FK`), kiểu dữ liệu, cơ chế che dấu (`Masked` vs. `Encrypted/Hashed`) và chính sách thời hạn lưu trữ (`Data Retention Policy`).

---

## 1. Hướng dẫn Đọc & Vẽ Sơ đồ ERD Chuẩn Crow's Foot (Góc học tập BA & IT)

### 💡 Cách đọc Ký hiệu Quan hệ (Cardinality) và Tư duy Bảo mật Dữ liệu trong ERD
1. **Ký hiệu Crow's Foot (Chân chim) trong Mermaid `erDiagram`**:
   - `||--||` (**One-to-One / 1:1**): Một người chơi (`players`) có đúng một hồ sơ định danh KYC theo Nghị định 147 (`player_kyc_profiles`).
   - `||--o{` (**One-to-Many Optional / 1:0..N**): Một người chơi có thể có không hoặc nhiều hồ sơ Người giám hộ (`guardian_consents` — chỉ bắt buộc khi tuổi `< 16`) và gửi nhiều ca khiếu nại (`cases`).
   - `||--|{` (**One-to-Many Mandatory / 1:1..N**): Một giao dịch nạp đã giao đồ thì có ít nhất một bản ghi giao & tiêu thụ vật phẩm (`in_game_deliveries`).
2. **3 Nguyên tắc Thiết kế Database Tuân thủ Pháp lý (Privacy-by-Design)**:
   - **Tách bảng PII nhạy cảm (`Vertical Partitioning for PII`)**: Không nhét Họ tên thật, Số CCCD, SĐT gốc vào chung bảng `players` thông thường. Phải tách riêng ra bảng `player_kyc_profiles` với các cột `_encrypted` (mã hóa AES-256), `_hash` (SHA-256 để so khớp ngầm mà không cần giải mã) và `_masked` (để hiển thị nhanh lên UI nhân viên theo quy tắc `BR-CMP-02`).
   - **Không lưu Full PAN (`PCI DSS v4.0.1`)**: Bảng `payment_transactions` chỉ có cột `masked_pan VARCHAR(19)` (ví dụ: `4111-XXXX-XXXX-4242`) và `card_token_hash`, tuyệt đối không có cột lưu 16 số thẻ hay CVV.
   - **Nhật ký kiểm toán chuỗi băm (`Blockchain-style Hash Chain Audit Log`)**: Bảng `audit_logs` có cột `prev_hash` và `record_hash` để nếu ai đó can thiệp sửa trực tiếp trong ổ cứng DB, chuỗi băm sẽ bị đứt gãy và bị phát hiện ngay khi Pháp chế (`UC-08`) chạy kiểm tra.

---

## 2. Sơ đồ Thực thể Liên kết Tổng thể (Mermaid `erDiagram` — 12 Bảng 3NF)

```mermaid
erDiagram
    PLAYERS ||--|| PLAYER_KYC_PROFILES : "1:1 Dinh danh ND 147"
    PLAYERS ||--o{ GUARDIAN_CONSENTS : "1:0..N Giam ho (<16 tuoi)"
    PLAYERS ||--|{ PLAYER_DEVICES_IPS : "1:N Telemetry Thiet bi/IP"
    PLAYERS ||--o{ PAYMENT_TRANSACTIONS : "1:N Lich su nap IAP"
    PAYMENT_TRANSACTIONS ||--o| IN_GAME_DELIVERIES : "1:0..1 Giao & Tieu thu do"
    PLAYERS ||--o{ CASES : "1:N Gui yeu cau / Bi to cao"
    STAFF_USERS ||--o{ CASES : "1:N Phu trach xu ly"
    CASES ||--|| CASE_EVIDENCES : "1:1 Snapshot bang chung"
    CASES ||--o| CHARGEBACK_DISPUTES : "1:0..1 Ho so khang cao"
    CASES ||--o| ACCOUNT_RECOVERY_CLAIMS : "1:0..1 Diem Own vs RMT"
    CASES ||--o| SCAM_REPORTS : "1:0..1 Dieu tra lua dao"
    PLAYERS ||--o{ ACCOUNT_LINK_EDGES : "1:N Do thi lien ket (Link Graph)"
    STAFF_USERS ||--o{ AUDIT_LOGS : "1:N Ghi vet kiem toan"
    CASES ||--o{ AUDIT_LOGS : "1:N Lich su tac dong"

    PLAYERS {
        varchar(32) player_id PK "Mã người chơi (VD: PLY-1001)"
        varchar(64) game_id "Mã tựa game (THAN_KIEM, DE_CHE, NONG_TRAI)"
        varchar(64) character_name "Tên nhân vật trong game"
        varchar(20) account_status "ACTIVE, QUARANTINED_24H, SUSPENDED_DEBT, BANNED"
        varchar(16) vip_tier "STANDARD, SILVER, GOLD, WHALE"
        bigint lifetime_spend_vnd "Tổng nạp tích lũy (VNĐ)"
        int diamond_balance "Số dư Kim cương hiện tại (có thể âm khi Clawback)"
        timestamp created_at "Thời điểm tạo tài khoản"
    }

    PLAYER_KYC_PROFILES {
        varchar(32) kyc_id PK
        varchar(32) player_id FK, UK "Liên kết 1-1 với PLAYERS"
        varchar(128) full_name_masked "Họ tên che dấu (Nguyễn Văn *)"
        bytea full_name_encrypted "Họ tên mã hóa AES-256 (Chỉ mở khi Unmask)"
        date date_of_birth "Ngày sinh (Tính tuổi NĐ 147)"
        varchar(16) age_group "UNDER_16, TEEN_16_18, ADULT"
        varchar(16) phone_masked "SĐT che dấu (098***456)"
        varchar(64) phone_sha256_hash "Mã băm SĐT gốc để so khớp ngầm"
        varchar(16) cccd_masked "CCCD che dấu (0792******89)"
        varchar(64) cccd_sha256_hash "Mã băm CCCD gốc"
        boolean nd147_verified "Đã xác thực SĐT theo NĐ 147/2024"
    }

    GUARDIAN_CONSENTS {
        varchar(32) guardian_id PK
        varchar(32) player_id FK "Tài khoản người chơi < 16 tuổi"
        varchar(128) guardian_name_masked "Họ tên Cha/Mẹ/Giám hộ (Đã che)"
        varchar(16) guardian_relation "FATHER, MOTHER, LEGAL_GUARDIAN"
        varchar(16) guardian_phone_masked "SĐT nhận OTP Giám hộ (091***789)"
        varchar(64) guardian_phone_hash "Hash SĐT Giám hộ"
        timestamp registered_at "Ngày đăng ký giám hộ NĐ 147"
    }

    PLAYER_DEVICES_IPS {
        varchar(32) telemetry_id PK
        varchar(32) player_id FK
        varchar(64) device_fingerprint "Mã định danh phần cứng / Giả lập"
        varchar(64) device_model "iPhone 15 Pro, Samsung S24, LDPlayer..."
        boolean is_first_trusted_device "Thiết bị gốc lúc đăng ký tài khoản"
        varchar(45) ip_address "Địa chỉ IPv4 / IPv6"
        varchar(32) ip_subnet_24 "Dải mạng /24 phục vụ dựng Link Graph"
        varchar(64) geo_city "Tỉnh/Thành phố (TP.HCM, Hà Nội, Đà Nẵng...)"
        timestamp last_login_at "Lần đăng nhập gần nhất"
    }

    PAYMENT_TRANSACTIONS {
        varchar(40) transaction_id PK "Mã đơn (GPA.xxxx / VPAY-xxxx)"
        varchar(32) player_id FK
        varchar(24) payment_channel "GOOGLE_PLAY, APP_STORE, VISA_WEBSHOP, E_WALLET"
        bigint amount_vnd "Giá trị gói nạp (VNĐ)"
        varchar(19) masked_pan "PCI DSS v4.0.1: 4111-XXXX-XXXX-4242 (Cấm lưu Full PAN)"
        varchar(64) gateway_txn_ref "Mã tham chiếu cổng thanh toán"
        varchar(20) payment_status "SETTLED, REFUNDED, CHARGEBACK_OPEN, CHARGEBACK_LOST"
        boolean is_cnp_card_txn "Giao dịch thẻ không trực tiếp (Tính mẫu số Visa VAMP)"
        varchar(64) device_fingerprint "Thiết bị thực hiện nạp"
        varchar(45) client_ip "IP lúc nạp"
        timestamp settled_at "Thời điểm thanh toán thành công"
    }

    IN_GAME_DELIVERIES {
        varchar(32) delivery_id PK
        varchar(40) transaction_id FK, UK "Liên kết 1-1 với giao dịch nạp"
        varchar(32) player_id FK
        varchar(128) package_name "Tên gói (Gói 2.000 Kim Cương, Thẻ Tháng...)"
        int item_qty_delivered "Số lượng vật phẩm đã giao"
        int item_qty_remaining "Số lượng còn lại trong túi đồ"
        varchar(20) delivery_status "DELIVERED, PENDING, FAILED"
        varchar(24) consumption_state "UNCONSUMED, PARTIALLY_CONSUMED, FULLY_CONSUMED"
        decimal(5,2) consumption_ratio "Tỷ lệ tiêu thụ CR (0.00 đến 100.00%)"
        boolean is_inventory_locked "Đang khóa tạm chờ duyệt Refund (BR-REF-01)"
        timestamp delivered_at "Thời điểm cộng đồ vào túi"
        timestamp first_consumed_at "Thời điểm bắt đầu tiêu đồ (Quay Gacha/Mua shop)"
    }

    CASES {
        varchar(32) case_id PK "Mã ca (CASE-2026-0001)"
        varchar(32) player_id FK "Người chơi gửi hoặc tài khoản liên quan"
        varchar(24) case_type "REFUND, CHARGEBACK, ACCOUNT_RECOVERY, SCAM_REPORT"
        varchar(32) status "Trạng thái theo State Machine (NEW..CLOSED)"
        varchar(16) priority "LOW, MEDIUM, HIGH, CRITICAL"
        varchar(32) assigned_staff_id FK "Nhân viên đang phụ trách"
        varchar(24) assigned_queue "AUTO_ENGINE, CS_TIER1, CS_TIER2, FINANCE, TRUST_SAFETY"
        boolean guardian_otp_required "Bắt buộc OTP Giám hộ nếu < 16 tuổi (BR-REC-03)"
        boolean guardian_otp_verified "Đã xác thực OTP Giám hộ"
        timestamp consent_timestamp "Thời điểm đồng ý Luật BVDLCN 91/2025 (BR-CMP-01)"
        varchar(32) rule_decision "Khuyến nghị của Rule Engine (AUTO_APPROVE, RC3...)"
        boolean is_rule_overridden "Nhân viên có làm khác khuyến nghị không"
        timestamp sla_due_at "Hạn chót xử lý SLA (BR-SLA-01)"
        timestamp created_at "Thời điểm mở ca"
        timestamp closed_at "Thời điểm đóng ca (Mốc đếm 180 ngày xóa ảnh CCCD)"
    }

    CASE_EVIDENCES {
        varchar(32) evidence_id PK
        varchar(32) case_id FK, UK
        jsonb payment_snapshot_json "Snapshot giao dịch & lịch sử Refund 90 ngày"
        jsonb telemetry_snapshot_json "Snapshot tiêu thụ đồ, Device, IP, RMT signals"
        jsonb kyc_match_badges_json "Kết quả khớp ngầm KYC: {phoneMatch: true, cccdMatch: true}"
        int collection_latency_ms "Thời gian gom bằng chứng (Mục tiêu <= 3000ms)"
        timestamp collected_at
    }

    CHARGEBACK_DISPUTES {
        varchar(32) dispute_id PK
        varchar(32) case_id FK, UK
        varchar(40) transaction_id FK
        varchar(20) external_dispute_code "Mã tranh chấp Visa TC15 / TC40 / Google Play"
        varchar(24) representment_status "DRAFT, SUBMITTED_TO_STORE, WON, LOST, PROACTIVE_REFUND"
        bigint chargeback_fee_vnd "Phí phạt Chargeback ngân hàng (~375.000 VNĐ)"
        boolean google_play_api_synced "Đã đẩy Google Play Review Refund API (BR-REF-03)"
        boolean clawback_executed "Đã trừ âm Kim cương khi thua (BR-REF-06)"
        timestamp partner_deadline_at "Hạn chót nộp bằng chứng của Store/Ngân hàng"
    }

    ACCOUNT_RECOVERY_CLAIMS {
        varchar(32) claim_id PK
        varchar(32) case_id FK, UK
        int ownership_score "Điểm Chủ sở hữu gốc S_own (0 - 100)"
        int rmt_anomaly_score "Điểm Bất thường Mua bán S_rmt (0 - 100)"
        boolean sig_self_otp_change "Tín hiệu SIG-RMT-1: Chủ cũ tự đọc OTP đổi SĐT"
        boolean sig_new_device_topup "Tín hiệu SIG-RMT-3: Máy mới nạp thêm tiền trước khi báo mất"
        varchar(32) recovery_action "RESTORED_TO_ORIGINAL, BLOCKED_RMT_RECALL, REJECTED"
        date id_attachment_purge_date "Ngày tự động xóa file ảnh CCCD (closed_at + 180 ngày)"
    }

    SCAM_REPORTS {
        varchar(32) scam_id PK
        varchar(32) case_id FK, UK
        varchar(32) victim_player_id FK
        varchar(32) suspect_player_id FK "Tài khoản bị tố cáo lừa đảo"
        varchar(32) scam_category "ADMIN_IMPERSONATION, RMT_ACCOUNT_SCAM, PHISHING_LINK, ITEM_TRADE_SCAM"
        boolean auto_quarantined "Đã tự động khóa giao dịch 24h trong <10s (BR-SCM-01)"
        int linked_cluster_size "Số lượng tài khoản trong cụm Link Graph"
        bigint frozen_asset_value_vnd "Giá trị vật phẩm tang vật kịp đóng băng"
        boolean asset_restored_to_victim "Đã hoàn trả vật phẩm cho nạn nhân"
    }

    ACCOUNT_LINK_EDGES {
        varchar(32) edge_id PK
        varchar(32) source_player_id FK "Tài khoản nguồn (VD: Acc đi lừa / Lure)"
        varchar(32) target_player_id FK "Tài khoản đích (VD: Acc trung gian Mule / Kho chứa Vault)"
        varchar(32) link_type "SHARED_DEVICE, SHARED_IP_SUBNET, UNBALANCED_ASSET_FLOW"
        varchar(128) link_evidence_value "Mã Device DEV-666 / IP 113.161.10.x / Trade ID"
        int risk_weight "Trọng số rủi ro của cạnh liên kết (10 - 100)"
        timestamp detected_at
    }

    STAFF_USERS {
        varchar(32) staff_id PK
        varchar(128) full_name
        varchar(32) role_code "ROLE_CS_AGENT, ROLE_CS_LEAD, ROLE_FINANCE, ROLE_TRUST_SAFETY, ROLE_COMPLIANCE_DPO, ROLE_OPS_MANAGER"
        boolean can_unmask_pii "Quyền bấm giải mã xem PII gốc 30s (BR-CMP-03)"
    }

    AUDIT_LOGS {
        bigint audit_id PK "Khóa tự tăng (Append-only, cấm UPDATE/DELETE)"
        varchar(32) actor_id "Mã nhân viên hoặc SYSTEM"
        varchar(32) actor_role "Vai trò lúc thực hiện"
        varchar(32) case_id FK "Mã ca liên quan (Bắt buộc khi Unmask PII)"
        varchar(40) action_type "UNMASK_PII, APPROVE_REFUND, SUBMIT_REPRESENTMENT, OVERRIDE_RULE, CLUSTER_BAN, CONFIG_CHANGE"
        varchar(64) reason_code "Mã lý do nghiệp vụ"
        jsonb change_payload_json "Chi tiết trước/sau thay đổi (Không chứa PII trần)"
        varchar(45) actor_ip "IP máy trạm của nhân viên"
        varchar(64) prev_hash "SHA-256 của bản ghi liền trước"
        varchar(64) record_hash "SHA-256(prev_hash + payload) chống sửa DB (NFR-07)"
        timestamp created_at
    }
```

---

## 3. Từ điển Dữ liệu Chi tiết & Phân loại Bảo mật (Data Dictionary & Privacy Classification)

Để phục vụ đội ngũ Kỹ thuật (DBA, Backend) và Pháp chế (DPO), mỗi trường dữ liệu quan trọng được gán **Nhãn Phân loại Bảo mật (Security Classification)** theo 4 cấp độ:
- 🟢 **`PUBLIC / GENERAL`**: Dữ liệu hiển thị công khai cho người chơi (Mã ca, Trạng thái ca, Tên gói nạp).
- 🔵 **`INTERNAL_OPS`**: Dữ liệu vận hành nội bộ (Điểm rủi ro, Hạn SLA, Mã thiết bị ẩn danh, Kết quả khớp Boolean).
- 🟠 **`CONFIDENTIAL_PII` (Luật BVDLCN 91/2025 & NĐ 356/2025 + NĐ 147/2024)**: Dữ liệu định danh cá nhân (Họ tên, SĐT, CCCD, Ngày sinh trẻ em, Thông tin Giám hộ). **Bắt buộc lưu dạng `AES-256 Encrypted` + `SHA-256 Hash` + `Masked String`, mặc định hiển thị bản `Masked` và ghi `Audit Log` khi giải mã**.
- 🔴 **`PCI_RESTRICTED` (PCI DSS v4.0.1)**: Dữ liệu thẻ thanh toán. **Chỉ được lưu `masked_pan` (4 số đầu/cuối) và `gateway_txn_ref`; cấm tuyệt đối lưu Full PAN hay CVV**.

### 3.1. Bảng Đặc tả Chi tiết Các Trường Trọng tâm & Chính sách Lưu trữ (Retention Policy)

| Tên Bảng | Tên Trường (Column) | Kiểu Dữ liệu | Ràng buộc | Phân loại Bảo mật | Quy tắc Nghiệp vụ & Chính sách Lưu trữ (Retention Policy) |
| :--- | :--- | :--- | :---: | :---: | :--- |
| `player_kyc_profiles` | `age_group` | `VARCHAR(16)` | `NOT NULL` | 🔵 `INTERNAL_OPS` | Giá trị: `'UNDER_16'`, `'TEEN_16_18'`, `'ADULT'`. Tự động tính từ `date_of_birth`. Nếu `UNDER_16` $\rightarrow$ Kích hoạt `BR-REC-03` (bắt buộc OTP Giám hộ theo **Nghị định 147/2024/NĐ-CP**). |
| `player_kyc_profiles` | `phone_masked` / `phone_sha256_hash` | `VARCHAR(16)` / `VARCHAR(64)` | `NOT NULL` | 🟠 `CONFIDENTIAL_PII` | `phone_masked` dạng `098***456` dùng hiển thị UI; `phone_sha256_hash` dùng để Backend so khớp tức thời với SĐT người chơi nhập trên form mà không cần giải mã (`BR-CMP-02`). |
| `player_kyc_profiles` | `cccd_masked` / `cccd_sha256_hash` | `VARCHAR(16)` / `VARCHAR(64)` | `NULLABLE` | 🟠 `CONFIDENTIAL_PII` | Lưu trữ theo thời gian hoạt động của tài khoản; tệp ảnh chụp CCCD đính kèm trong ca khôi phục bị **xóa tự động sau `180 ngày` kể từ khi đóng ca** (`BR-CMP-05`). |
| `payment_transactions` | `masked_pan` | `VARCHAR(19)` | `NULLABLE` | 🔴 `PCI_RESTRICTED` | Định dạng `4111-XXXX-XXXX-4242` (hoặc `N/A` nếu qua Ví/Store). Tuân thủ **PCI DSS v4.0.1** (`BR-CMP-04`). Lưu chứng từ kế toán **5 năm**. |
| `payment_transactions` | `is_cnp_card_txn` | `BOOLEAN` | `NOT NULL` | 🔵 `INTERNAL_OPS` | Đánh dấu giao dịch thẻ không trực tiếp (Card-Not-Present) để tính mẫu số công thức **Visa VAMP Ratio** (`BR-SLA-03`). |
| `in_game_deliveries` | `consumption_state` & `consumption_ratio` | `VARCHAR(24)` & `DECIMAL(5,2)` | `NOT NULL` | 🔵 `INTERNAL_OPS` | Ánh xạ 1-1 sang trường `consumptionState` của **Google Play Review Refund API** (`UNCONSUMED` = 0%, `PARTIALLY_CONSUMED` = 1..99%, `FULLY_CONSUMED` = 100%) để chống thua Chargeback sau **03/08/2026** (`BR-REF-02`, `BR-REF-03`). |
| `in_game_deliveries` | `is_inventory_locked` | `BOOLEAN` | `DEFAULT FALSE` | 🔵 `INTERNAL_OPS` | Cờ khóa tạm số dư vật phẩm ngay khi mở ca hoàn tiền (`BR-REF-01`) để chống tiêu đồ trong lúc chờ duyệt (`RSK-03`). |
| `account_recovery_claims` | `ownership_score` & `rmt_anomaly_score` | `INT` (0..100) | `NOT NULL` | 🔵 `INTERNAL_OPS` | Cặp điểm 2 trục $(S_{\text{own}}, S_{\text{rmt}})$ của bảng quyết định `DT-REC-01`. Nếu $S_{\text{own}} \ge 80$ và $S_{\text{rmt}} \ge 60$ $\rightarrow$ Gắn cờ đỏ **Chủ cũ bán nick rồi báo mất đòi lại (`RC3`)**. |
| `account_link_edges` | `link_type` & `link_evidence_value` | `VARCHAR(32)` & `VARCHAR(128)` | `NOT NULL` | 🔵 `INTERNAL_OPS` | Biểu diễn cạnh của **Đồ thị Liên kết Lừa đảo (`Account Link Graph`)**: nối các tài khoản có chung `SHARED_DEVICE`, `SHARED_IP_SUBNET` hoặc `UNBALANCED_ASSET_FLOW` (`BR-SCM-02`). |
| `audit_logs` | `prev_hash` & `record_hash` | `VARCHAR(64)` | `NOT NULL` | 🟠 `CONFIDENTIAL_PII` | Chuỗi băm bất biến SHA-256 chống chỉnh sửa nhật ký kiểm toán (`NFR-07`). Lưu trữ tối thiểu **5 năm** phục vụ thanh tra theo **Nghị định 356/2025/NĐ-CP**. |
