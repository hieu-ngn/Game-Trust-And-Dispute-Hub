# 06. Functional & Non-Functional Requirements (Đặc tả Yêu cầu Chức năng & Phi chức năng - SRS)

> **Mã tài liệu**: `BA-GTDH-06`  
> **Phiên bản**: `1.0`  
> **Giai đoạn BABOK**: Requirements Analysis and Design Definition (Specify and Model Requirements)  
> **Chuẩn áp dụng**: Agile INVEST User Stories · Cucumber BDD Gherkin (`Given / When / Then`) · ISO/IEC 25010 & FURPS+ Non-Functional Requirements  
> **Mục đích**: Đặc tả chi tiết **35 User Stories (`US-01`..`US-35`)** chia theo 7 phân hệ trong phạm vi kèm Tiêu chí chấp nhận (Acceptance Criteria) và **18 Yêu cầu Phi chức năng (`NFR-01`..`NFR-18`)** về bảo mật dữ liệu cá nhân (Luật BVDLCN 91/2025), chuẩn thẻ (PCI DSS v4.0.1), hiệu năng và nhật ký kiểm toán.

---

## 1. Hướng dẫn Viết User Story & Gherkin BDD cho Dự án IT (Góc học tập BA & IT)

### 💡 Tại sao Lập trình viên và QA/Tester thích chuẩn Gherkin (`Given / When / Then`)?
1. **Cấu trúc User Story chuẩn Connextra**:
   - **As a** `<Vai trò / Actor cụ thể trong RBAC>`
   - **I want to** `<Hành động / Tính năng hệ thống>`
   - **So that** `<Giá trị kinh doanh mang lại / Giải quyết nỗi đau NEED-*>`
2. **Tiêu chí chấp nhận theo BDD Gherkin (Behavior-Driven Development)**:
   - **`Given` (Bối cảnh / Tiền điều kiện)**: Trạng thái dữ liệu trong Database hoặc trạng thái phiên đăng nhập trước khi hành động diễn ra (tương ứng bước `Arrange` trong Unit Test).
   - **`When` (Sự kiện kích hoạt)**: Hành động người dùng bấm nút hoặc một API/Webhook được gọi kèm payload cụ thể (tương ứng bước `Act`).
   - **`Then` (Kết quả kỳ vọng)**: Thay đổi trạng thái trong Database, bản tin API bắn ra, bản ghi `audit_logs` được tạo và thông báo hiển thị trên UI (tương ứng bước `Assert` — QA dùng để viết Test Case trực tiếp ở Tài liệu số 12).

```mermaid
flowchart LR
    subgraph Story["1. USER STORY (INVEST)"]
        US["As a <Role>\nI want <Action>\nSo that <Value>"]
    end
    subgraph BDD["2. ACCEPTANCE CRITERIA (GHERKIN)"]
        G["GIVEN: Trạng thái DB / Pre-condition"]
        W["WHEN: User Action / API Trigger"]
        T["THEN: DB State + External API + Audit Log"]
    end
    subgraph DevQA["3. CHUYỂN HÓA SANG CODE & TEST"]
        C["Backend Controller / Rule Engine"]
        QA["Automated & UAT Test Cases (TC-*)"]
    end
    US --> G --> W --> T --> C & QA
```

---

## 2. Danh mục 35 User Stories theo 7 Phân hệ Chức năng (Functional Scope)

### 2.1. Phân hệ 1: Cổng Tiếp nhận & Phân loại Yêu cầu (`EPIC-01: Intake & Triage`)

| Mã US | Vai trò (Actor) | Nội dung User Story (`As a... I want to... So that...`) | Quy tắc & Nhu cầu Liên kết | Độ ưu tiên (MoSCoW) |
| :---: | :--- | :--- | :---: | :---: |
| **`US-01`** | Người chơi (`ROLE_PLAYER`) | **Là** người chơi, **tôi muốn** chọn loại yêu cầu (Hoàn tiền / Khôi phục tài khoản / Báo cáo lừa đảo) và hệ thống tự động hiển thị đúng các trường dữ liệu bắt buộc tương ứng, **để** tôi không bị gửi thiếu bằng chứng và không phải trả lời email hỏi lại nhiều lần. | `NEED-01`, `BR-INT-01` | **Must Have** |
| **`US-02`** | Người chơi (`ROLE_PLAYER`) | **Là** người chơi đã đăng nhập, **tôi muốn** xem danh sách các giao dịch nạp IAP gần nhất của mình ngay trên form hoàn tiền để tích chọn 1-click, **để** không phải tự gõ tay dãy mã đơn `GPA.xxxx` dài dễ nhầm lẫn. | `NEED-01`, `BR-INT-01` | **Must Have** |
| **`US-03`** | Người chơi & Giám hộ (`ROLE_GUARDIAN`) | **Là** người giám hộ hợp pháp của người chơi dưới 16 tuổi, **tôi muốn** nhận mã OTP xác nhận qua số điện thoại giám hộ đã đăng ký theo Nghị định 147/2024 khi tài khoản của con tôi gửi yêu cầu hoàn tiền hoặc đổi thông tin định danh, **để** kiểm soát và bảo vệ quyền lợi hợp pháp của trẻ vị thành niên. | `NEED-03`, `BR-REC-03` | **Must Have** |
| **`US-04`** | Người chơi (`ROLE_PLAYER`) | **Là** người chơi, **tôi muốn** được thông báo rõ về mục đích xử lý dữ liệu cá nhân và tích chọn đồng ý (Consent) trước khi gửi hồ sơ, đồng thời nếu tôi vô tình dán số thẻ ngân hàng 16 số vào ô mô tả thì hệ thống tự động che đi, **để** thông tin cá nhân và thẻ của tôi được bảo vệ theo Luật BVDLCN 91/2025 và PCI DSS. | `NEED-18`, `NEED-20`, `BR-CMP-01`, `BR-CMP-04` | **Must Have** |
| **`US-05`** | Hệ thống (`SYSTEM`) | **Là** hệ thống tiếp nhận, **tôi muốn** tự động kiểm tra trùng lặp ca trong vòng 72 giờ (`Deduplication`) và giới hạn tần suất spam (`Rate Limit 5 ca/giờ`), **để** gộp các yêu cầu trùng vào cùng một mã ca đang mở và ngăn chặn tấn công làm ngập hàng đợi CSKH. | `NEED-04`, `BR-INT-02`, `BR-INT-03` | **Must Have** |

#### 📝 Đặc tả Tiêu chí Chấp nhận Gherkin tiêu biểu cho Phân hệ 1 (`US-01`, `US-03`, `US-04`):

```gherkin
Feature: Tiếp nhận yêu cầu khiếu nại thông minh và tuân thủ Nghị định 147 / Luật BVDLCN

  Scenario: US-01 & US-04 - Kiểm tra mã giao dịch Google Play và tự động che số thẻ PAN (PCI DSS)
    Given Người chơi "PLY-1001" (22 tuổi, nhóm tuổi "ADULT") đang mở form "Yêu cầu Hoàn tiền"
    When Người chơi chọn giao dịch "GPA.3381-9920-1142-88301" (gói 500.000 VNĐ)
    And Nhập vào ô mô tả: "Tôi nạp bằng thẻ Visa 4111222233334444 nhưng bị trừ tiền 2 lần"
    And Tích chọn ô "Tôi đồng ý cho VinaPlay xử lý dữ liệu cá nhân theo Luật BVDLCN 91/2025/QH15"
    And Bấm nút "Gửi yêu cầu"
    Then Hệ thống xác thực mã đơn "GPA.3381-9920-1142-88301" hợp lệ theo quy tắc "BR-INT-01"
    And Hệ thống tự động lọc và lưu nội dung mô tả thành: "Tôi nạp bằng thẻ Visa [REDACTED-CARD-NUMBER] nhưng bị trừ tiền 2 lần" (theo "BR-CMP-04")
    And Hệ thống tạo mã ca mới "CASE-2026-0001" ở trạng thái "NEW" kèm dấu thời gian "consent_timestamp"

  Scenario: US-03 - Kích hoạt luồng xác thực OTP Người giám hộ cho tài khoản dưới 16 tuổi (Nghị định 147/2024)
    Given Tài khoản người chơi "PLY-1008" có ngày sinh "15/05/2013" (13 tuổi -> age_group = "UNDER_16")
    And Hồ sơ KYC Nghị định 147 ghi nhận Người giám hộ là "Nguyễn Văn Hùng" với SĐT "0912***789"
    When Người chơi "PLY-1008" gửi yêu cầu "Khôi phục tài khoản & Đổi SĐT liên kết"
    Then Hệ thống tự động chuyển trạng thái ca sang "AWAITING_GUARDIAN_OTP" (theo "BR-REC-03")
    And Hệ thống gửi mã OTP 6 chữ số tới SĐT Người giám hộ "0912***789"
    And Hiển thị màn hình yêu cầu nhập OTP Giám hộ trước khi cho phép CSKH xử lý ca
```

---

### 2.2. Phân hệ 2: Quản lý Ca & Động cơ SLA (`EPIC-02: Case Management & SLA Engine`)

| Mã US | Vai trò (Actor) | Nội dung User Story | Quy tắc & Nhu cầu Liên kết | Độ ưu tiên |
| :---: | :--- | :--- | :---: | :---: |
| **`US-06`** | Nhân viên CSKH (`ROLE_CS_AGENT`) | **Là** nhân viên CSKH, **tôi muốn** xem danh sách ca được sắp xếp theo đồng hồ đếm ngược SLA (`SLA Countdown`) và nhãn ưu tiên (`VIP Player`, `SLA Warning`, `Quarantined`), **để** xử lý đúng các ca khẩn cấp trước khi bị trễ hạn. | `NEED-04`, `BR-INT-04`, `BR-SLA-01` | **Must Have** |
| **`US-07`** | Hệ thống (`SYSTEM`) | **Là** động cơ quản lý ca, **tôi muốn** tự động định tuyến (Auto-Route) ca mới về đúng hàng đợi chuyên môn (CSKH Tier 1/2, Kế toán đối soát, hoặc Trust & Safety) dựa trên kết quả của Rule Engine, **để** không cần nhân viên trực phân배 thủ công bằng file Excel. | `NEED-04`, `NEED-15`, `BR-SLA-01` | **Must Have** |
| **`US-08`** | Trưởng ca CSKH (`ROLE_CS_LEAD`) | **Là** trưởng ca CSKH, **tôi muốn** nhận cảnh báo tự động khi một ca chạm mốc `75% thời gian SLA` (Warning) hoặc `90% thời gian SLA` (Breach Risk) và có thể phân công lại (Re-assign) cho nhân viên khác đang rảnh, **để** đảm bảo tỷ lệ đúng hạn đạt `>= 99%`. | `NEED-04`, `BR-SLA-01`, `BR-SLA-02` | **Must Have** |
| **`US-09`** | Tất cả Nhân viên (`INTERNAL_ROLES`) | **Là** nhân viên xử lý ca, **tôi muốn** ghi chú nội bộ (`Internal Note`), đính kèm biên bản và xem toàn bộ dòng thời gian lịch sử chuyển trạng thái của ca ở một nơi duy nhất, **để** khi chuyển ca từ CSKH sang Kế toán hoặc Trust & Safety không bị đứt gãy thông tin. | `NEED-04`, `NEED-05` | **Must Have** |
| **`US-10`** | Hệ thống (`SYSTEM`) | **Là** động cơ SLA, **tôi muốn** tự động tạm dừng đồng hồ tính SLA nội bộ (`SLA_PAUSED`) khi ca đang ở trạng thái chờ người chơi bổ sung bằng chứng (`PENDING_PLAYER_INFO`) hoặc chờ OTP giám hộ, và tự động đóng ca nếu quá 7 ngày người chơi không phản hồi, **để** số liệu đánh giá KPI nhân viên được công bằng. | `NEED-04`, `BR-SLA-01` | **Should Have** |

---

### 2.3. Phân hệ 3: Trình Gom Bằng chứng Tự động (`EPIC-03: Auto-Evidence Collector`)

| Mã US | Vai trò (Actor) | Nội dung User Story | Quy tắc & Nhu cầu Liên kết | Độ ưu tiên |
| :---: | :--- | :--- | :---: | :---: |
| **`US-11`** | Hệ thống (`SYSTEM`) | **Là** trình gom bằng chứng tự động, **tôi muốn** ngay khi một ca được tạo, tự động gọi API bất đồng bộ tới 3 nguồn (Payment Ledger, Game Server Telemetry, KYC NĐ 147 DB) để thu thập trọn bộ snapshot bằng chứng trong vòng `< 3 giây`, **để** nhân viên mở ca ra là có sẵn 100% dữ liệu mà không phải mở 4 tab tra cứu. | `NEED-05`, `BR-REF-02`, `BR-REC-01` | **Must Have** |
| **`US-12`** | Nhân viên CSKH & Kế toán (`ROLE_CS_AGENT`, `ROLE_FINANCE`) | **Là** nhân viên xử lý ca hoàn tiền, **tôi muốn** nhìn thấy dòng thời gian trực quan nối từ `Thời điểm thanh toán thành công` $\rightarrow$ `Thời điểm Game Server cộng Kim cương vào túi đồ` $\rightarrow$ `Chi tiết từng lần nhân vật tiêu thụ Kim cương (Mua vật phẩm gì, lúc mấy giờ, tỷ lệ tiêu thụ CR %)`, **để** biết ngay người chơi đã tiêu đồ hay chưa. | `NEED-05`, `NEED-07`, `BR-REF-02` | **Must Have** |
| **`US-13`** | Hệ thống (`SYSTEM`) | **Là** hệ thống bảo vệ tài sản ảo, **tôi muốn** tự động gửi lệnh khóa tạm thời số dư vật phẩm tương ứng với gói nạp (`Real-time Inventory Lock`) sang Game Server ngay khi ca hoàn tiền được mở, **để** ngăn người chơi vừa gửi đơn xin hoàn tiền xong liền vào game quay Gacha tiêu hết đồ. | `NEED-06`, `NEED-09`, `BR-REF-01` | **Must Have** |
| **`US-14`** | Nhân viên CSKH (`ROLE_CS_AGENT`) | **Là** nhân viên xử lý ca khôi phục tài khoản, **tôi muốn** hệ thống tự động so khớp ngầm thông tin người chơi khai với hồ sơ KYC Nghị định 147 ở tầng Backend và hiển thị huy hiệu `✅ SĐT Gốc: Khớp 100%`, `✅ CCCD: Khớp 100%`, `⚠️ Thiết bị: Khác tỉnh/thành` mà không cần hiển thị chuỗi số CCCD/SĐT trần trên màn hình, **để** vừa xử lý nhanh vừa tuân thủ Luật BVDLCN 91/2025. | `NEED-05`, `NEED-10`, `NEED-18`, `BR-REC-01`, `BR-CMP-02` | **Must Have** |
| **`US-15`** | Kế toán Đối soát (`ROLE_FINANCE`) | **Là** kế toán đối soát, **tôi muốn** bấm 1 nút để xuất ra **Gói Bằng chứng Kháng cáo (`Representment Evidence Pack`)** dưới định dạng PDF và JSON chuẩn quốc tế (chứa Mã đơn, Masked Card 4 số, IP, Device ID, Log giao hàng, Log tiêu thụ và Lịch sử nạp hợp lệ trước đó), **để** nộp lên cổng tranh chấp của Visa/Mastercard hoặc Google Play mà không cần nhờ IT xuất SQL. | `NEED-08`, `BR-REF-05` | **Must Have** |

#### 📝 Đặc tả Tiêu chí Chấp nhận Gherkin tiêu biểu cho Phân hệ 3 (`US-11`, `US-13`, `US-15`):

```gherkin
Feature: Tự động gom bằng chứng 360 độ và khóa tạm túi đồ (Auto-Evidence & Inventory Lock)

  Scenario: US-11 & US-13 - Tự động gom bằng chứng trong 3 giây và khóa số dư vật phẩm chưa tiêu thụ
    Given Người chơi "PLY-1002" vừa nạp gói "2.000 Kim Cương" (200.000 VNĐ, mã đơn "GPA.3312-4455-6677-88990")
    And Game Server ghi nhận đã giao "2.000 Kim Cương" lúc "10:00:00" và người chơi chưa tiêu viên nào (CR = 0%)
    When Ca yêu cầu hoàn tiền "CASE-2026-0002" được khởi tạo lúc "10:15:00"
    Then Trong vòng "< 3 giây", dịch vụ "Auto-Evidence Collector" thu thập xong bản ghi "case_evidences" gồm:
      | Nguồn dữ liệu       | Trường thu thập                                        | Giá trị ghi nhận         |
      | Payment Ledger      | amount_vnd, channel, masked_pan, gateway_status        | 200000, GOOGLE_PLAY, N/A |
      | Game Telemetry      | delivery_status, delivered_at, consumption_ratio       | DELIVERED, 10:00:00, 0%  |
      | Device & Network    | device_fingerprint, ip_address, geo_location           | DEV-8821, 14.161.x.x, VN |
    And Hệ thống gọi API "POST /game-server/v1/inventory/lock" để tạm khóa "2.000 Kim Cương" của "PLY-1002" (theo "BR-REF-01")
```

---

### 2.4. Phân hệ 4: Động cơ Quy tắc, Hoàn tiền, Khôi phục & Điều tra Lừa đảo (`EPIC-04: Rule Engine & Core Modules`)

| Mã US | Vai trò (Actor) | Nội dung User Story | Quy tắc & Nhu cầu Liên kết | Độ ưu tiên |
| :---: | :--- | :--- | :---: | :---: |
| **`US-16`** | Hệ thống (`SYSTEM`) | **Là** động cơ quy tắc hoàn tiền, **tôi muốn** tự động thu hồi vật phẩm (`Atomic Rollback`) và tự động duyệt hoàn tiền trong `< 5 phút` cho các giao dịch lỗi chưa giao đồ (`R1`) hoặc giao dịch `<= 200.000đ` chưa tiêu thụ vật phẩm ($CR = 0\%$) của tài khoản sạch (`R3`), **để** giải phóng 65% khối lượng ca đơn giản cho đội CSKH. | `NEED-06`, `BR-REF-04`, `DT-REF-01` | **Must Have** |
| **`US-17`** | Hệ thống & Kế toán (`SYSTEM`, `ROLE_FINANCE`) | **Là** hệ thống tích hợp thanh toán, **tôi muốn** tự động đồng bộ trạng thái `deliveryStatus = DELIVERED` và `consumptionState = CONSUMED` sang **Google Play Review Refund API** ngay khi vật phẩm được tiêu thụ hoặc khi có yêu cầu tra cứu hoàn tiền đối với đơn hàng sau 03/08/2026, **để** Google Play tự động từ chối các yêu cầu hoàn tiền gian lận. | `NEED-07`, `BR-REF-03`, `DT-REF-01 (R5)` | **Must Have** |
| **`US-18`** | Kế toán & Trust/Safety (`ROLE_FINANCE`, `ROLE_TRUST_SAFETY`) | **Là** kế toán đối soát, **tôi muốn** khi một giao dịch đã tiêu thụ 100% vật phẩm nhưng vẫn bị Ngân hàng/Store cưỡng chế thu hồi tiền (`Chargeback Lost`), hệ thống tự động trừ âm số dư Kim cương của nhân vật và tạm khóa tài khoản cho đến khi nạp bù (`Clawback`), **để** ngăn chặn hành vi trục lợi nạp Gacha rồi báo mất thẻ. | `NEED-09`, `BR-REF-06` | **Should Have** |
| **`US-19`** | Nhân viên CSKH & T&S (`ROLE_CS_AGENT`, `ROLE_TRUST_SAFETY`) | **Là** nhân viên thẩm định khôi phục tài khoản, **tôi muốn** nhìn thấy đồng thời 2 chỉ số trên màn hình ca: **Điểm Chủ sở hữu gốc ($S_{\text{own}}$)** và **Điểm Bất thường Mua bán RMT ($S_{\text{rmt}}$)** kèm khuyến nghị của Bảng quyết định `DT-REC-01`, **để** khôi phục nhanh cho chủ thật bị hack (`RC2`) nhưng chặn đứng được kẻ vừa bán nick xong quay lại báo mất đòi lại (`RC3`). | `NEED-10`, `NEED-11`, `NEED-15`, `BR-REC-01`, `BR-REC-02`, `DT-REC-01` | **Must Have** |
| **`US-20`** | Trưởng ca CSKH (`ROLE_CS_LEAD`) | **Là** trưởng ca CSKH, **tôi muốn** mọi trường hợp nhân viên muốn ra quyết định ngược lại với khuyến nghị của Rule Engine (ví dụ: Rule Engine báo `AUTO_REJECT` nhưng nhân viên muốn `APPROVE` ngoại lệ cho khách VIP) phải bắt buộc nhập lý do và chuyển lên cấp Lead phê duyệt (Override Approval), **để** chấm dứt tình trạng mỗi nhân viên xử lý một kiểu. | `NEED-15`, `BO-04` | **Must Have** |
| **`US-21`** | Hệ thống (`SYSTEM`) | **Là** hệ thống phòng chống lừa đảo, **tôi muốn** tự động kích hoạt chế độ **Tạm khóa Giao dịch 24h (`Auto-Quarantine 24h`)** trong vòng `< 10 giây` đối với tài khoản bị `>= 2 người chơi` tố cáo lừa đảo hoặc nhận vật phẩm từ tài khoản vừa báo bị hack, **để** chặn đứng việc tẩu tán vật phẩm qua các tài khoản phụ (Mule accounts). | `NEED-13`, `BR-SCM-01` | **Should Have** |
| **`US-22`** | Chuyên viên Trust & Safety (`ROLE_TRUST_SAFETY`) | **Là** chuyên viên Trust & Safety, **tôi muốn** xem **Đồ thị Liên kết Tài khoản (`Account Link Graph`)** hiển thị trực quan các tài khoản có chung `Device Fingerprint`, chung `IP Subnet` và luồng chuyển vật phẩm bất cân xứng với tài khoản nghi phạm, **để** phát hiện toàn bộ đường dây lừa đảo (Acc đi lừa $\rightarrow$ Acc Mule $\rightarrow$ Acc Kho chứa). | `NEED-12`, `BR-SCM-02` | **Must Have** |
| **`US-23`** | Chuyên viên Trust & Safety (`ROLE_TRUST_SAFETY`) | **Là** chuyên viên Trust & Safety, **tôi muốn** thực hiện khóa vĩnh viễn theo cụm (`Cluster Ban`) đối với toàn bộ mạng lưới tài khoản lừa đảo đã xác minh và thực hiện lệnh hoàn trả vật phẩm đang bị tạm giữ về hộp thư của nạn nhân (với sự đồng phê duyệt của Ops Manager nếu giá trị `> 5.000.000đ`), **để** khôi phục niềm tin cho người chơi. | `NEED-14`, `BR-SCM-03` | **Should Have** |
| **`US-24`** | Chuyên viên Trust & Safety (`ROLE_TRUST_SAFETY`) | **Là** chuyên viên Trust & Safety, **tôi muốn** hệ thống tự động phân loại các ca khiếu nại do người chơi tự mua bán tài khoản/vật phẩm bằng tiền thật ngoài game (RMT) vào luồng vi phạm điều khoản (không phân xử tiền mặt nhưng vẫn khóa kẻ lừa đảo và xuất được hồ sơ log cho Cơ quan Công an khi có yêu cầu), **để** tuân thủ Nghị định 147/2024/NĐ-CP. | `NEED-11`, `NEED-14`, `BR-SCM-04` | **Must Have** |

#### 📝 Đặc tả Tiêu chí Chấp nhận Gherkin tiêu biểu cho Phân hệ 4 (`US-17`, `US-19`, `US-21`):

```gherkin
Feature: Động cơ quy tắc tự động chống Chargeback, bắt bài RMT Recall và khóa tạm cụm Lừa đảo

  Scenario: US-17 - Tự động từ chối hoàn tiền khi đã tiêu thụ vật phẩm và đẩy Google Play Review Refund API
    Given Đơn hàng Google Play "GPA.3399-1122-3344-55667" (đặt ngày 10/11/2026 - sau mốc 03/08/2026) trị giá "1.000.000 VNĐ"
    And Trạng thái giao hàng là "DELIVERED" và người chơi đã quay Gacha tiêu hết 100% Kim cương ("consumption_ratio = 100%")
    When Người chơi gửi yêu cầu hoàn tiền hoặc Google Play gửi webhook truy vấn hoàn tiền
    Then Động cơ quy tắc khớp dòng "R5" trong bảng quyết định "DT-REF-01" -> Quyết định: "AUTO_REJECT_CONSUMED"
    And Hệ thống gọi "POST /google-play/v1/orders/GPA.3399-1122-3344-55667:reviewRefund" với payload:
      """
      {
        "orderId": "GPA.3399-1122-3344-55667",
        "deliveryStatus": "DELIVERED",
        "consumptionState": "FULLY_CONSUMED",
        "consumptionRatio": 1.0,
        "refundRecommendation": "REJECT_REFUND"
      }
      """
    And Hệ thống cập nhật trạng thái ca thành "REJECTED" và gửi thông báo kèm bằng chứng thời điểm tiêu thụ cho người chơi

  Scenario: US-19 - Phát hiện "Chủ cũ bán tài khoản rồi báo mất đòi lại" (High Ownership Score + High RMT Anomaly Score)
    Given Tài khoản "PLY-2005" được người gửi yêu cầu khôi phục cung cấp đúng SĐT gốc NĐ 147, CCCD gốc và hóa đơn đầu tiên
    And Hệ thống chấm Điểm Chủ sở hữu gốc "S_own = 95/100" (HIGH_MATCH)
    And Tuy nhiên Telemetry Log ghi nhận 7 ngày trước chủ cũ tự nhập OTP đổi SĐT trên máy gốc sau khi mở xem kho đồ, và máy mới ở Đà Nẵng đã nạp thêm 1.500.000 VNĐ
    When Động cơ quy tắc chạy công thức "BR-REC-02" và chấm Điểm Bất thường Mua bán "S_rmt = 80/100" (HIGH_RMT_RECALL_RISK)
    Then Bảng quyết định "DT-REC-01" khớp dòng "RC3" -> Quyết định: "FLAG_RMT_RECALL_TO_TS"
    And Hệ thống KHÓA nút "Phê duyệt trả tài khoản" đối với nhân viên CSKH Tier 1/2
    And Tự động chuyển ca sang hàng đợi của "ROLE_TRUST_SAFETY" kèm cảnh báo đỏ "Nghi vấn chủ cũ bán tài khoản rồi báo mất đòi lại"

  Scenario: US-21 - Tự động tạm khóa giao dịch 24h (Auto-Quarantine) trong 10 giây khi phát hiện nghi phạm lừa đảo
    Given Tài khoản "PLY-9991" vừa bị người chơi A báo cáo lừa đảo lúc "14:00:00"
    When Người chơi B (khác Device và IP với A) gửi báo cáo lừa đảo thứ 2 tố cáo cùng tài khoản "PLY-9991" lúc "14:12:00"
    Then Trong vòng "< 10 giây", quy tắc "BR-SCM-01" tự động kích hoạt
    And Hệ thống gọi API Game Server khóa quyền giao dịch/chuyển đồ của "PLY-9991" trong 24 giờ ("status = QUARANTINED_24H")
    And Đẩy ca điều tra lên mức ưu tiên "CRITICAL" (SLA < 2 giờ) cho đội Trust & Safety
```

---

### 2.5. Phân hệ 5: Thông báo Tiến độ & Cổng Tự phục vụ Người chơi (`EPIC-05: Player Notification & Tracker`)

| Mã US | Vai trò (Actor) | Nội dung User Story | Quy tắc & Nhu cầu Liên kết | Độ ưu tiên |
| :---: | :--- | :--- | :---: | :---: |
| **`US-25`** | Người chơi (`ROLE_PLAYER`) | **Là** người chơi, **tôi muốn** theo dõi thanh tiến trình xử lý ca của mình theo thời gian thực (`Đã tiếp nhận` $\rightarrow$ `Đang thu thập & đối chiếu bằng chứng` $\rightarrow$ `Đang thẩm định chuyên sâu` $\rightarrow$ `Đã có kết quả`) kèm thời gian dự kiến hoàn tất (ETA), **để** yên tâm chờ đợi mà không phải spam ticket mới. | `NEED-02`, `BO-01` | **Must Have** |
| **`US-26`** | Người chơi (`ROLE_PLAYER`) | **Là** người chơi, **tôi muốn** nhận thông báo tự động qua In-game Mail, Email hoặc SMS mỗi khi ca của tôi cần bổ sung thêm bằng chứng cụ thể hoặc khi đã có quyết định giải quyết cuối cùng, **để** kịp thời phản hồi. | `NEED-02`, `DT-REC-01 (RC4)` | **Must Have** |
| **`US-27`** | Người chơi (`ROLE_PLAYER`) | **Là** người chơi bị từ chối hoàn tiền hoặc từ chối khôi phục tài khoản, **tôi muốn** nhận được thông báo giải thích rõ lý do minh bạch (ví dụ: hiển thị thời điểm vật phẩm đã được tiêu thụ trong game) và có quyền gửi kháng nghị bổ sung 1 lần duy nhất trong vòng 48 giờ nếu có bằng chứng mới, **để** đảm bảo tính công bằng. | `NEED-02`, `BO-03` | **Should Have** |

---

### 2.6. Phân hệ 6: Báo cáo, Dashboard KPI & Giám sát Ngưỡng Visa VAMP (`EPIC-06: KPI Dashboard & VAMP Monitor`)

| Mã US | Vai trò (Actor) | Nội dung User Story | Quy tắc & Nhu cầu Liên kết | Độ ưu tiên |
| :---: | :--- | :--- | :---: | :---: |
| **`US-28`** | Quản lý Vận hành & Kế toán (`ROLE_OPS_MANAGER`, `ROLE_FINANCE`) | **Là** quản lý vận hành, **tôi muốn** theo dõi đồng hồ đo **Tỷ lệ Visa VAMP (`VAMP Ratio`)** theo thời gian thực cùng 2 mốc cảnh báo tự động (`0,8% Vàng` và `1,0% Đỏ`) so với ngưỡng phạt `1,5%` của Visa APAC (01/04/2026), **để** chủ động kích hoạt chế độ hoàn tiền sớm (Proactive Refund) hoặc bật 3DS2 trước khi bị mạng thẻ phạt. | `NEED-16`, `BR-SLA-03`, `BO-02` | **Must Have** |
| **`US-29`** | Quản lý Vận hành (`ROLE_OPS_MANAGER`) | **Là** quản lý vận hành, **tôi muốn** xem Dashboard tổng hợp các chỉ số KPI cốt lõi (MTTR theo 3 loại ca, Tỷ lệ tuân thủ SLA, Tỷ lệ thắng kháng cáo Chargeback theo từng kênh thanh toán, Tỷ lệ tự động hóa của Rule Engine, Tỷ lệ khiếu nại ngược sau khôi phục tài khoản), **để** đánh giá hiệu quả vận hành hàng ngày/tuần/tháng. | `NEED-17`, `BO-01`..`BO-04` | **Must Have** |
| **`US-30`** | Quản lý Vận hành (`ROLE_OPS_MANAGER`) | **Là** quản lý vận hành, **tôi muốn** điều chỉnh các tham số ngưỡng của Rule Engine (như hạn mức hoàn tiền tự động `CFG_AUTO_REFUND_MAX_VND`, ngưỡng tuổi cần giám hộ `CFG_GUARDIAN_AGE_THRESHOLD`, ngưỡng cảnh báo VAMP) ngay trên màn hình Cấu hình hệ thống, **để** thích ứng nhanh với biến động sự kiện game hoặc dự thảo sửa đổi Nghị định 147 mà không cần chờ đội Dev sửa code. | `NEED-22`, `RSK-01` | **Could Have** |

---

### 2.7. Phân hệ 7: Phân quyền RBAC, Bảo vệ Dữ liệu Cá nhân & Nhật ký Kiểm toán (`EPIC-07: RBAC, Privacy & Audit Log`)

| Mã US | Vai trò (Actor) | Nội dung User Story | Quy tắc & Nhu cầu Liên kết | Độ ưu tiên |
| :---: | :--- | :--- | :---: | :---: |
| **`US-31`** | Hệ thống (`SYSTEM`) | **Là** hệ thống bảo mật, **tôi muốn** áp dụng phân quyền RBAC chặt chẽ cho 6 vai trò và mặc định che dấu toàn bộ dữ liệu định danh cá nhân (`Masked PII`: SĐT `098***456`, CCCD `0792******89`, Email) trên mọi giao diện và API, **để** tuân thủ Luật Bảo vệ dữ liệu cá nhân 91/2025/QH15 và Nghị định 356/2025/NĐ-CP. | `NEED-18`, `BR-CMP-02` | **Must Have** |
| **`US-32`** | CS Lead, T&S, Pháp chế (`AUTHORIZED_ROLES`) | **Là** nhân viên có thẩm quyền đặc biệt (`ROLE_CS_LEAD`, `ROLE_TRUST_SAFETY`, `ROLE_COMPLIANCE_DPO`), **tôi muốn** khi bấm nút `👁️ Xem dữ liệu gốc (Unmask 30s)`, hệ thống yêu cầu chọn mã lý do nghiệp vụ, gắn với mã ca đang mở và tự động che lại sau 30 giây, **để** phục vụ xác minh sâu mà không làm lộ lọt dữ liệu tràn lan. | `NEED-18`, `NEED-19`, `BR-CMP-03` | **Must Have** |
| **`US-33`** | Pháp chế / DPO (`ROLE_COMPLIANCE_DPO`) | **Là** chuyên viên Pháp chế & DPO, **tôi muốn** tra cứu và xuất báo cáo từ bảng **Nhật ký Kiểm toán Bất biến (`Immutable Audit Log`)** ghi nhận mọi hành động `UNMASK_PII`, `EXPORT_EVIDENCE`, `APPROVE_REFUND`, `OVERRIDE_RULE`, `BAN_ACCOUNT`, **để** phục vụ thanh tra tuân thủ nội bộ và cơ quan nhà nước. | `NEED-19`, `BR-CMP-03`, `BO-05` | **Must Have** |
| **`US-34`** | Hệ thống (`SYSTEM`) | **Là** hệ thống tuân thủ PCI DSS v4.0.1, **tôi muốn** chỉ lưu trữ 4 số cuối của thẻ (`masked_pan`) cùng mã tham chiếu giao dịch (`gateway_txn_ref`) và tuyệt đối từ chối lưu trữ Full PAN / CVV ở mọi tầng dữ liệu, **để** loại bỏ rủi ro rò rỉ dữ liệu thẻ ngân hàng. | `NEED-20`, `BR-CMP-04`, `BO-05` | **Must Have** |
| **`US-35`** | Hệ thống & DPO (`SYSTEM`, `ROLE_COMPLIANCE_DPO`) | **Là** hệ thống quản trị vòng đời dữ liệu, **tôi muốn** tự động chạy tiến trình hàng đêm (CronJob) để xóa/ẩn danh hóa các tệp ảnh chụp CCCD đính kèm của những ca đã đóng quá `180 ngày` (trong khi vẫn giữ lại mã băm xác minh và chứng từ kế toán 5 năm), **để** tuân thủ nguyên tắc giới hạn lưu trữ của Nghị định 356/2025/NĐ-CP. | `NEED-21`, `BR-CMP-05` | **Should Have** |

---

## 3. Đặc tả Yêu cầu Phi chức năng (Non-Functional Requirements — ISO/IEC 25010 & FURPS+)

| Mã NFR | Nhóm Chất lượng | Tên Yêu cầu Phi chức năng | Chỉ số Kỹ thuật & Tiêu chí Đo lường Định lượng (Measurable Metric) |
| :---: | :--- | :--- | :--- |
| **`NFR-01`** | **Performance** (Hiệu năng) | Thời gian gom bằng chứng tự động (`Auto-Evidence Latency`) | Thời gian từ lúc tạo ca đến khi thu thập xong dữ liệu từ 3 nguồn (Payment, Game Server, KYC) và trả kết quả chấm điểm của Rule Engine đạt **$\le 3,0 \text{ giây}$ ở phân vị P95** (và $\le 5,0 \text{ giây}$ ở P99). |
| **`NFR-02`** | **Performance** (Hiệu năng) | Tốc độ phản ứng Tạm khóa Giao dịch Lừa đảo (`Auto-Quarantine Speed`) | Khi quy tắc `BR-SCM-01` kích hoạt, lệnh khóa giao dịch (`TRADE_LOCKED`) phải được thực thi trên Game Server trong vòng **$\le 10 \text{ giây}$** kể từ lúc báo cáo đạt ngưỡng. |
| **`NFR-03`** | **Performance** (Hiệu năng) | Thời gian tải Đồ thị Liên kết (`Link Graph Rendering`) | Truy vấn đồ thị liên kết 2 bậc (`2-hop BFS`) với tối đa `200 nút tài khoản` và hiển thị lên giao diện Trust & Safety trong vòng **$\le 2,5 \text{ giây}$**. |
| **`NFR-04`** | **Scalability** (Khả năng mở rộng) | Lưu lượng chịu tải đột biến sau Sự kiện Game (`Peak Throughput`) | Hệ thống xử lý ổn định lưu lượng gấp **5 lần mức trung bình** (lên tới `500 ca mới / giờ` và `50 requests / giây` trên cổng tra cứu) trong các đợt bảo trì hoặc sự kiện Gacha lớn mà không bị rớt request. |
| **`NFR-05`** | **Availability & Reliability** | Độ sẵn sàng & Khả năng chịu lỗi tích hợp (`Uptime & Resilience`) | - Độ sẵn sàng hệ thống Hub đạt **$\ge 99,9\%$** (Downtime ngoài kế hoạch $< 43 \text{ phút/tháng}$).<br>- Áp dụng mẫu **Circuit Breaker & Retry with Exponential Backoff** khi gọi Google Play Review Refund API hoặc Game Server API (tự động retry tối đa 5 lần nếu mạng chập chờn). |
| **`NFR-06`** | **Security & Privacy** | Bảo vệ Dữ liệu Cá nhân theo **Luật BVDLCN 91/2025 & NĐ 356/2025** | - Mã hóa dữ liệu nhạy cảm khi lưu trữ (**AES-256 at rest**) cho các cột SĐT gốc, CCCD, Họ tên người giám hộ và mã hóa đường truyền (**TLS 1.3 in transit**).<br>- 100% API trả về giao diện phải qua lớp `PiiMaskingInterceptor`. |
| **`NFR-07`** | **Security & Auditability** | Tính bất biến của Nhật ký Kiểm toán (`Immutable Audit Trail`) | Bảng `audit_logs` chỉ cấp quyền `SELECT` và `INSERT` cho tài khoản ứng dụng (`REVOKE UPDATE, DELETE`); mỗi bản ghi có trường `record_hash = SHA256(prev_hash + payload)` tạo thành chuỗi Hash Chain chống chỉnh sửa trái phép trong DB. |
| **`NFR-08`** | **Security & Compliance** | Tuân thủ Chuẩn Bảo mật Dữ liệu Thẻ (**PCI DSS v4.0.1**) | Không có bất kỳ bảng DB, file log hay cache Redis nào lưu trữ chuỗi PAN 16 số hoặc mã CVV/CVC. Bộ lọc đầu vào tự động che chuỗi số thỏa thuật toán Luhn với độ chính xác **100%**. |
| **`NFR-09`** | **Compliance** | Tuân thủ **Nghị định 147/2024/NĐ-CP** về Người chơi Vị thành niên | 100% tài khoản có ngày sinh `< 16 tuổi` bị khóa cứng luồng phê duyệt thay đổi định danh/hoàn tiền ở tầng Backend API nếu trường `guardian_otp_verified != true`. |
| **`NFR-10`** | **Maintainability** | Tách biệt Logic Quy tắc khỏi Mã nguồn (`Externalized Rule Config`) | Các ngưỡng số học của Rule Engine (`200.000đ`, `16 tuổi`, `0,8% VAMP`, trọng số điểm $W_1..W_5$) được nạp từ bảng cấu hình `system_rule_configs` (có cache Redis TTL 60s), cho phép thay đổi không cần re-deploy code. |
| **`NFR-11`** | **Usability** | Khả năng sử dụng trên Thiết bị Di động & Bàn làm việc (`Responsive UI`) | - Cổng người chơi tương thích 100% với **In-game WebView** trên màn hình iOS/Android dọc và ngang.<br>- Bàn làm việc nhân viên hỗ trợ phím tắt thao tác nhanh và chế độ tương phản rõ ràng cho các huy hiệu cảnh báo SLA/Rủi ro. |
| **`NFR-12`** | **Interoperability** | Chuẩn hóa Giao thức Tích hợp (`OpenAPI 3.0 & Webhook Signature`) | Toàn bộ API tích hợp ngoài tuân thủ chuẩn **OpenAPI 3.0.3 (RESTful JSON)**; mọi Webhook nhận từ Cổng thanh toán / Store bắt buộc xác thực chữ ký số **HMAC-SHA256** để chống giả mạo request. |
