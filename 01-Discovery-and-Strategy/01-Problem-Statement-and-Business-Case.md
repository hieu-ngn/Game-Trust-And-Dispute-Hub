# 01. Problem Statement & Business Case (Tuyên bố Vấn đề & Luận chứng Kinh doanh)

> **Mã tài liệu**: `BA-GTDH-01`  
> **Phiên bản**: `1.0`  
> **Giai đoạn BABOK**: Strategy Analysis (Phân tích Chiến lược)  
> **Đối tượng đọc**: Ban Giám đốc (Board of Directors), Quản lý Vận hành, Trưởng phòng Tài chính/Kế toán, Trưởng bộ phận CSKH, Trust & Safety, Pháp chế & Đội ngũ Kỹ thuật (Engineering Team).

---

## 1. Bối cảnh Doanh nghiệp Cơ sở (Baseline Organization Profile)

Để toàn bộ các phép tính tài chính, thời gian xử lý (SLA/MTTR), lưu lượng hệ thống (Throughput) và dữ liệu giả lập (Mock Data) có tính nhất quán xuyên suốt 12 tài liệu BA, dự án đặt trên hồ sơ doanh nghiệp giả định sát thực tế thị trường Việt Nam năm 2026:

- **Tên đơn vị**: **VinaPlay Studio** (Nhà phát hành & phát triển game di động quy mô vừa tại TP.HCM / Hà Nội).
- **Danh mục sản phẩm**: 3 tựa game đang vận hành ổn định:
  1. *Thần Kiếm Mobile* (MMORPG — doanh thu IAP cao, giao dịch vật phẩm/tài khoản ngầm diễn ra sôi động).
  2. *Đế Chế Chiến Thuật* (Strategy SLG — tập trung nhóm người chơi nạp lớn/Whales qua thẻ tín dụng quốc tế & Google Play).
  3. *Nông Trại Vui Vẻ* (Casual — tỷ trọng người chơi dưới 16 tuổi và dưới 18 tuổi cao).
- **Quy mô vận hành hàng tháng (Monthly Baseline Metrics)**:
  - **MAU (Người chơi hoạt động hàng tháng)**: `1.200.000 người chơi`.
  - **Số lượng giao dịch nạp (Monthly Settled IAP Transactions)**: `85.000 giao dịch/tháng` (trong đó: 45.000 qua Google Play, 20.000 qua Apple App Store, 12.000 qua Cổng thẻ Visa/Mastercard trực tiếp trên Webshop, 8.000 qua Ví điện tử/Thẻ cào nội địa).
  - **Tổng doanh thu nạp gộp (Monthly Gross Booking)**: `~25,5 tỷ VNĐ/tháng` (`~1.020.000 USD/tháng`, trung bình `300.000 VNĐ / giao dịch` $\approx$ `12 USD`).
  - **Khối lượng sự việc phát sinh (Monthly Ticket/Dispute Volume)**: `~2.450 ca/tháng`, bao gồm:
    - Hoàn tiền & Tranh chấp Chargeback: `1.100 ca/tháng` (trong đó 650 yêu cầu hoàn tiền trực tiếp/Store và 450 ca Chargeback/Fraud qua mạng thẻ & Google Play).
    - Khôi phục & Tranh chấp quyền sở hữu tài khoản: `850 ca/tháng`.
    - Báo cáo lừa đảo, giả mạo Admin & mua bán tài khoản (RMT Scam): `500 ca/tháng`.

---

## 2. Phân tích Nguyên nhân Gốc rễ (Root Cause Analysis — Ishikawa / Fishbone)

### 💡 Góc học tập BA & IT: Sơ đồ Xương cá (Ishikawa Diagram) và Kiến trúc Hệ thống Phân tán
Trong BA, khi khách hàng nói *"CSKH xử lý chậm lắm, kế toán suốt ngày thua chargeback"*, đó chỉ là **Triệu chứng (Symptom)**, không phải **Nguyên nhân gốc (Root Cause)**. Dưới góc nhìn **Kỹ thuật Phần mềm (IT Architecture)**, nguyên nhân gốc của bài toán này nằm ở **Siloed Data Architecture (Kiến trúc dữ liệu bị cô lập)** và **Lack of Event-Driven Orchestration (Thiếu lớp điều phối sự kiện tự động)**:
- Log nạp tiền nằm ở DB của **Payment Gateway**.
- Log nhân vật nhận Kim cương và tiêu Kim cương nằm ở **Game Server Telemetry (NoSQL/ClickHouse)**.
- Thông tin SĐT định danh theo Nghị định 147 nằm ở **Identity/SSO DB**.
- Khi có tranh chấp, con người (CSKH, Kế toán) đang phải đóng vai trò làm **"Middleware chạy bằng cơm"** (copy-paste ID qua 3-4 màn hình Admin và file Excel).

Dưới đây là **Sơ đồ Phân tích Nguyên nhân Gốc rễ (Root Cause Diagram)** biểu diễn bằng Mermaid Flowchart:

```mermaid
flowchart LR
    subgraph Causes["NGUYÊN NHÂN GỐC RỄ (6 NHÓM YẾU TỐ)"]
        direction TB
        C1["1. DỮ LIỆU PHÂN MẢNH (Data Silos)\n- Log nạp ở Payment DB, log tiêu vật phẩm ở Game Server\n- Dữ liệu KYC NĐ 147 tách biệt khỏi công cụ CSKH\n- Không có Graph liên kết Device ID / IP giữa các acc"]
        C2["2. QUY TRÌNH THỦ CÔNG (Manual Processes)\n- Tiếp nhận qua Email/Fanpage/Form rời rạc\n- Kế toán gom bằng chứng bằng Excel/Chụp màn hình\n- Hỏi đi hỏi lại người chơi cùng một thông tin"]
        C3["3. THIẾU QUY TẮC CHUẨN (Inconsistent Rules)\n- Không có Decision Table chấm điểm rủi ro tự động\n- Mỗi nhân viên CSKH tự phán đoán chủ tài khoản một kiểu\n- Không phân biệt được bị hack thật vs. bán acc rồi đòi lại"]
        C4["4. ÁP LỰC CHÍNH SÁCH STORE & MẠNG THẺ 2026\n- Google Play (08/2026): Dev chịu 100% đơn + phí chargeback\n- Chưa tích hợp Google Play Review Refund API\n- Visa VAMP (04/2026): Ngưỡng phạt APAC giảm còn 1,5%"]
        C5["5. RÀNG BUỘC PHÁP LÝ MỚI (Regulatory Shift)\n- NĐ 147/2024: Bắt buộc xác thực SĐT & luồng riêng <16 tuổi\n- Luật BVDLCN 91/2025 & NĐ 356/2025: Thiếu Audit Log truy cập PII\n- Nguy cơ lộ PAN thẻ nếu lưu file Excel (vi phạm PCI DSS v4.0.1)"]
        C6["6. TỘI PHẠM XÃ HỘI (Social Layer Scams)\n- Nhóm lừa bán acc cho nhiều người (RMT recall scam)\n- Phishing giả mạo trang sự kiện/Admin\n- Tẩu tán vật phẩm qua chuỗi tài khoản clone trong <30 phút"]
    end

    subgraph CoreProblem["VẤN ĐỀ TRUNG TÂM (CORE PROBLEM)"]
        CP["HỆ THỐNG XỬ LÝ TRANH CHẤP &\nTÍN NHIỆM GAME BỊ ĐỨT GÃY:\n- Thời gian xử lý (MTTR) kéo dài 3-7 ngày\n- Tỷ lệ thua Chargeback lên tới 82%\n- Rủi ro vượt trần Visa VAMP & vi phạm pháp lý"]
    end

    C1 & C2 & C3 --> CP
    C4 & C5 & C6 --> CP
```

---

## 3. Tuyên bố Vấn đề (Formal Problem Statement)

Bảng dưới đây chuẩn hóa tuyên bố vấn đề theo khung **5W2H** của BABOK cho 3 mảng nghiệp vụ:

| Khía cạnh | 1. Hoàn tiền & Chargeback | 2. Khôi phục & Chứng minh Chủ tài khoản | 3. Báo cáo Lừa đảo & Vi phạm (Trust & Safety) |
| :--- | :--- | :--- | :--- |
| **Vấn đề là gì? (What)** | Người chơi yêu cầu hoàn tiền hoặc mở tranh chấp ngân hàng/Store sau khi đã nhận và tiêu thụ hết vật phẩm (Friendly Fraud); hoặc giao dịch lỗi chưa trả đồ nhưng chậm hoàn tiền. | Tài khoản giá trị cao bị kẻ gian chiếm đoạt (ATO), hoặc chủ cũ sau khi bán tài khoản ngầm (RMT) dùng thông tin đăng ký gốc để báo mất nhằm thu hồi tài khoản. | Kẻ gian giả mạo Admin, lập web phishing, hoặc lừa bán cùng 1 tài khoản cho nhiều người chơi rồi tẩu tán vật phẩm qua nhiều tài khoản phụ (mule accounts). |
| **Xảy ra khi nào? (When)** | Liên tục 24/7; bùng phát mạnh sau các đợt sự kiện Gacha/Đua Top và trở nên nghiêm trọng từ **01/04/2026** (Visa VAMP 1,5%) & **03/08/2026** (Google Play đổi chính sách chargeback). | Khi người chơi bị mất quyền truy cập hoặc sau khi giao dịch mua bán tài khoản ngoài luồng hoàn tất được 3–14 ngày. | Ngay trong hoặc sau các giao dịch trao đổi ngoài game; tốc độ tẩu tán vật phẩm trong game chỉ mất **15–45 phút**. |
| **Ai bị ảnh hưởng? (Who)** | Người chơi, Kế toán đối soát, CSKH, Quản lý vận hành, Cổng thanh toán/Store. | Người chơi (chủ thật, người mua acc, trẻ vị thành niên & phụ huynh), CSKH, Pháp chế. | Nạn nhân bị lừa, Đội Trust & Safety, CSKH, Thương hiệu Nhà phát hành, Cơ quan chức năng. |
| **Điểm nghẽn ở đâu? (Where)** | Dữ liệu giao dịch (Payment DB) và dữ liệu tiêu thụ vật phẩm (Game Log) không nối với nhau; chưa gọi **Google Play Review Refund API**. | Thiếu công cụ đối chiếu tự động dữ liệu KYC theo **Nghị định 147/2024/NĐ-CP** với lịch sử Device/IP và luồng xác nhận Giám hộ (<16 tuổi). | Báo cáo nằm dạng text rời rạc; không có đồ thị liên kết (Link Graph) theo Device ID, IP, hay lịch sử Trade vật phẩm để khóa theo cụm. |
| **Hậu quả định lượng (How much)** | - Thời gian gom bằng chứng: **45–90 phút/ca**.<br>- Tỷ lệ thua chargeback: **82%** (do trễ hạn hoặc thiếu log tiêu thụ).<br>- Tỷ lệ VAMP trên kênh thẻ Webshop đạt **1,28%** (sát ngưỡng phạt 1,5%). | - Thời gian giải quyết: **3–5 ngày/ca**.<br>- **~22%** quyết định khôi phục bị khiếu nại ngược do trả nhầm cho chủ cũ gian lận hoặc thiếu đồng thuận giám hộ. | - Thời gian phản hồi đầu tiên: **18–36 giờ** (vật phẩm đã bị tẩu tán hết).<br>- Kẻ lừa đảo tái phạm trung bình **6,4 lần** trên cùng thiết bị trước khi bị phát hiện. |

---

## 4. Luận chứng Kinh doanh & Phân tích Tài chính (Business Case & ROI Model)

> [!NOTE]
> **Lưu ý về nguồn dữ liệu và giả định tài chính**: Các quy tắc phạt dựa trên tài liệu chính thức của [Google Play Console Help (08/2026)](https://support.google.com/googleplay/android-developer/answer/17068375?hl=en) và [Visa VAMP Fact Sheet (04/2026)](https://corporate.visa.com/content/dam/VCOM/corporate/visa-perspectives/security-and-trust/documents/visa-acquirer-monitoring-program-fact-sheet-2025.pdf). Các thông số chi phí vận hành của VinaPlay Studio là **dữ liệu giả lập có kiểm soát** để minh họa bài toán BA.

### 4.1. Phân tích Thất thoát Hiện tại (AS-IS Cost of Inaction)

1. **Thất thoát trực tiếp từ Chargeback & Hoàn tiền gian lận (Google Play & Thẻ quốc tế)**:
   - Theo chính sách Google Play sau **03/08/2026**, khi xảy ra chargeback, nhà phát triển mất: `Giá trị đơn hàng (trừ 15-30% phí dịch vụ Google)` + `Phí xử lý Chargeback ngân hàng (giả định trung bình 15 USD ≈ 375.000 VNĐ/vụ theo mặt bằng cổng thanh toán thương mại)`.
   - Tại VinaPlay Studio, mỗi tháng có **450 ca Chargeback** (giá trị đơn trung bình pada nhóm tranh chấp cao hơn mức bình quân, ở mức `1.000.000 VNĐ/ca`, phí dịch vụ 20% $\rightarrow$ phần doanh thu thuần bị thu hồi là `800.000 VNĐ/ca`).
   - Do gom bằng chứng thủ công, tỷ lệ thua (Loss Rate) hiện tại là **82% (369 ca thua/tháng)**:
     $$\text{Chi phí thua Chargeback/tháng} = 369 \times (800.000 + 375.000) = 433.575.000 \text{ VNĐ/tháng}$$
   - Ngoài ra, trong **650 ca yêu cầu hoàn tiền (Refund Request)**, có khoảng **180 ca/tháng** được hoàn tiền sai (vật phẩm đã tiêu thụ hết trong game nhưng hệ thống không kịp thu hồi vật phẩm hoặc không cung cấp dữ liệu qua *Review Refund API*), gây thất thoát tài sản ảo tương đương tiền thật:
     $$\text{Thất thoát Refund sai/tháng} = 180 \times 500.000 = 90.000.000 \text{ VNĐ/tháng}$$

2. **Rủi ro vượt ngưỡng Visa VAMP 1,5% (Từ 01/04/2026)**:
   - Công thức tính tỷ lệ VAMP đối với giao dịch thẻ không trực tiếp (Card-Not-Present - CNP):
     $$\text{VAMP Ratio} = \frac{\text{Số giao dịch Gian lận (TC40)} + \text{Số giao dịch Tranh chấp (TC15/Disputes)}}{\text{Tổng số giao dịch CNP đã thanh toán (Settled Transactions)}}$$
   - Hiện tại trên kênh Webshop thẻ của VinaPlay (`12.000 giao dịch Visa/tháng`), tổng số sự việc TC40 + TC15 đang là `154 vụ/tháng` $\rightarrow$ $\text{VAMP Ratio} = 1,28\%$. Nếu vào tháng có sự kiện lớn, tỷ lệ này vượt ngưỡng **1,5%** (và nếu tổng vụ vượt ngưỡng tối thiểu hoặc nằm trong diện Acquirer giám sát chặt), studio đối mặt nguy cơ bị phạt phí mỗi vụ tranh chấp (**10 USD/vụ**) hoặc **bị khóa cổng thanh toán thẻ quốc tế**.

3. **Chi phí nhân sự vận hành thủ công (Operational Labor Cost)**:
   - Thời gian xử lý thủ công trung bình cho `2.450 ca/tháng` là `50 phút/ca` $\approx$ `2.041 giờ công/tháng` (tương đương **12,7 FTE** nhân sự CSKH, Kế toán đối soát và Trust & Safety chỉ làm việc tra cứu log và gom ảnh chụp màn hình).
   - Với chi phí lương + phụ cấp trung bình `18.000.000 VNĐ/FTE/tháng`, chi phí nhân công xử lý sự vụ là **~228.600.000 VNĐ/tháng**.

### 4.2. Hiệu quả Kỳ vọng Khi Triển khai Hệ thống (TO-BE Financial Benefits)

| Hạng mục Giá trị Mang lại | Hiện trạng (AS-IS) | Mục tiêu (TO-BE) | Tiết kiệm / Thu hồi Hàng tháng | Tiết kiệm Hàng năm (Annualized) |
| :--- | :---: | :---: | :---: | :---: |
| **1. Giảm số ca thua Chargeback** (nhờ Auto-Evidence Pack & đồng bộ Google Play Review Refund API) | Thắng 18% (Thua 369 ca) | Thắng **>= 65%** (Chỉ thua 158 ca $\rightarrow$ cứu được 211 ca) | `247.925.000 VNĐ` | `2.975.100.000 VNĐ` |
| **2. Chặn Refund gian lận & tự động thu hồi vật phẩm (Rollback)** | Thất thoát 180 ca/tháng | Giảm 80% thất thoát (còn 36 ca) | `72.000.000 VNĐ` | `864.000.000 VNĐ` |
| **3. Tối ưu thời gian nhân sự (Automation & 360° Workspace)** | 50 phút/ca (~12,7 FTE) | **15 phút/ca** (~3,8 FTE $\rightarrow$ giải phóng 8,9 FTE sang chăm sóc VIP) | `160.200.000 VNĐ` | `1.922.400.000 VNĐ` |
| **Tổng Lợi ích Định lượng (Total Tangible Benefit)** | — | — | **`480.125.000 VNĐ / tháng`** | **`5.761.500.000 VNĐ / năm`** |

- **Ước tính Chi phí Đầu tư Dự án (CAPEX & OPEX năm đầu)**:
  - Chi phí xây dựng phần mềm nội bộ (1 BA, 2 Backend, 1 Frontend, 1 QA trong 4 tháng): `~1.150.000.000 VNĐ`.
  - Chi phí hạ tầng Cloud, Database, Log Storage & Bảo mật (12 tháng): `~250.000.000 VNĐ`.
  - **Tổng chi phí năm đầu**: `1.400.000.000 VNĐ`.
- **Chỉ số Hiệu quả Đầu tư**:
  - **Thời gian hoàn vốn (Payback Period)**: $\frac{1.400.000.000}{480.125.000} \approx \mathbf{2,92 \text{ tháng}}$ sau khi Go-live.
  - **ROI Năm đầu tiên**: $\frac{5.761.500.000 - 1.400.000.000}{1.400.000.000} \times 100\% = \mathbf{311,5\%}$.

---

## 5. Mục tiêu Kinh doanh SMART & Chỉ số Đo lường (Business Objectives & KPIs)

Các mục tiêu này được gán mã `BO-01` đến `BO-05` để làm gốc truy vết trong **Ma trận Truy vết Yêu cầu (RTM)** ở tài liệu số 11:

| Mã Mục tiêu | Mục tiêu Kinh doanh (SMART Business Objective) | Chỉ số Đo lường (KPI) | Mức Cơ sở (AS-IS) | Mức Mục tiêu (TO-BE sau 3 tháng Go-live) |
| :---: | :--- | :--- | :---: | :---: |
| **`BO-01`** | **Rút ngắn thời gian xử lý trung bình (MTTR)** cho cả 3 nhóm yêu cầu thông qua tự động gom bằng chứng và phân luồng rủi ro. | - MTTR Hoàn tiền<br>- MTTR Khôi phục tài khoản<br>- Thời gian phản hồi đầu tiên (FRT) ca Lừa đảo | - 72 giờ<br>- 120 giờ (5 ngày)<br>- 24 giờ | - **< 12 giờ** (Tự động duyệt/từ chối < 5 phút với 65% ca rõ ràng)<br>- **< 24 giờ**<br>- **< 4 giờ** (Khóa tạm thời tự động < 15 phút nếu trùng cụm scam) |
| **`BO-02`** | **Giảm thất thoát tài chính từ Chargeback & giữ tỷ lệ tranh chấp an toàn** dưới ngưỡng phạt của Google Play và Visa VAMP. | - Tỷ lệ thắng kháng cáo Chargeback (Win-rate)<br>- Tỷ lệ nộp bằng chứng đúng hạn SLA<br>- Tỷ lệ Visa VAMP hàng tháng | - 18%<br>- 62%<br>- 1,28% | - **>= 65%**<br>- **>= 99%**<br>- **< 0,65%** (Cảnh báo vàng ở 0,8%, cảnh báo đỏ ở 1,0%) |
| **`BO-03`** | **Nâng cao độ chính xác khi khôi phục tài khoản**, ngăn chặn triệt để chiêu trò chủ cũ bán tài khoản rồi báo mất đòi lại. | - Tỷ lệ khôi phục đúng chủ sở hữu hợp pháp (First-Contact Accurate Recovery)<br>- Tỷ lệ khiếu nại ngược sau khôi phục (Re-dispute Rate) | - 78%<br>- 22% | - **>= 96%**<br>- **< 3%** |
| **`BO-04`** | **Chuẩn hóa quyết định nghiệp vụ**, loại bỏ tình trạng mỗi nhân viên xử lý một kiểu cho cùng một loại sự việc. | - Tỷ lệ ca được chấm điểm & gợi ý tự động bởi Rule Engine<br>- Độ lệch chuẩn kết quả QA nội bộ giữa các nhân viên CSKH | - 0% (Thủ công)<br>- Sai lệch 34% | - **100% ca qua Rule Engine**<br>- Sai lệch **< 5%** (Mọi ca ghi đè quy tắc phải có lý do & cấp Lead duyệt) |
| **`BO-05`** | **Đảm bảo tuân thủ 100% quy định pháp lý Việt Nam & chuẩn bảo mật thanh toán** trong quá trình xử lý khiếu nại. | - Tỷ lệ ca tài khoản `< 16 tuổi` có xác thực Người giám hộ (NĐ 147)<br>- Tỷ lệ truy cập PII có ghi nhận Audit Log bất biến (Luật BVDLCN 91/2025)<br>- Số bản ghi lưu PAN thẻ đầy đủ (PCI DSS v4.0.1) | - Chưa kiểm soát<br>- 0% (Tra cứu DB trực tiếp)<br>- Có rủi ro lưu trong ảnh/Excel | - **100%**<br>- **100%**<br>- **0 bản ghi** (100% dùng Token / Masked PAN 4 số cuối) |

---

## 6. Phạm vi Dự án & Ranh giới Hệ thống (Scope & Context Diagram)

### 💡 Góc học tập BA & IT: Sơ đồ Ngữ cảnh Hệ thống (System Context Diagram — C4 Level 1)
Trước khi đi vào chi tiết bên trong hệ thống có bao nhiêu bảng hay màn hình, một IT BA luôn phải vẽ **System Context Diagram**. Sơ đồ này coi hệ thống cần xây là một **"Hộp đen" (Black Box)** ở chính giữa, và trả lời 2 câu hỏi sống còn cho đội Dev:
1. **Những ai (Con người)** tương tác với hệ thống?
2. **Những hệ thống phần mềm bên ngoài nào (External Systems)** gửi dữ liệu vào hoặc nhận dữ liệu ra từ hệ thống của chúng ta? (Đây chính là cơ sở để định nghĩa danh sách **API Integration** ở Phần 4).

```mermaid
flowchart TB
    subgraph Humans["NGƯỜI DÙNG (HUMAN ACTORS)"]
        P["👤 Người chơi & Người giám hộ\n(Gửi yêu cầu, xác thực OTP, tra cứu tiến độ)"]
        CS["🎧 Nhân viên CSKH\n(Tiếp nhận, xử lý ca chuẩn, phản hồi người chơi)"]
        FIN["💳 Kế toán Đối soát\n(Kháng cáo Chargeback, kiểm soát VAMP)"]
        TS["🕵️ Chuyên viên Trust & Safety\n(Điều tra cụm lừa đảo, khóa/thu hồi đồ)"]
        LEG["⚖️ Pháp chế & Tuân thủ (DPO)\n(Kiểm toán PII, giám sát NĐ 147 & Luật BVDLCN)"]
        OPS["📊 Quản lý Vận hành\n(Theo dõi KPI, cấu hình ngưỡng quy tắc)"]
    end

    subgraph CoreSystem["RANH GIỚI HỆ THỐNG (SYSTEM BOUNDARY)"]
        HUB["🛡️ GAME TRUST & DISPUTE HUB\n- Cổng tiếp nhận & Tra cứu trạng thái ca\n- Quản lý ca (Case Management & SLA Engine)\n- Trình gom bằng chứng tự động (Auto-Evidence Collector)\n- Động cơ quy tắc & Chấm điểm rủi ro (Rule & Risk Engine)\n- Đồ thị liên kết tài khoản lừa đảo (Scam Link Analyzer)\n- Dashboard KPI, Cảnh báo VAMP & Nhật ký Kiểm toán (Audit Log)"]
    end

    subgraph ExternalSystems["HỆ THỐNG BÊN NGOÀI (EXTERNAL SYSTEMS - MOCKED API/DB)"]
        ID_SYS[("🔐 Identity & KYC System\n(Dữ liệu NĐ 147: Họ tên, Ngày sinh,\nSĐT định danh, Hồ sơ Giám hộ <16t)")]
        GAME_SRV[("🎮 Game Server & Telemetry\n(Log đăng nhập, Device ID, IP,\nTrạng thái giao & tiêu thụ vật phẩm)")]
        PAY_GW[("🏦 Internal Payment Ledger\n(Lịch sử nạp, Masked PAN 4 số,\nMã tham chiếu giao dịch)")]
        GPLAY["🌐 Google Play Review Refund API &\nStore/Acquirer Dispute Webhooks\n(Nhận thông báo tranh chấp, gửi Evidence Pack)"]
        NOTI_GW["📨 SMS / Email / In-game Mail Gateway\n(Gửi OTP xác thực & thông báo tiến độ ca)"]
    end

    P <-->|"HTTPS / Web & In-game WebView"| HUB
    CS & FIN & TS & LEG & OPS <-->|"HTTPS / SSO Internal Portal"| HUB

    HUB <-->|"REST API / Read-only Query"| ID_SYS
    HUB <-->|"REST API + Command (Freeze/Rollback)"| GAME_SRV
    HUB <-->|"REST API / Transaction Lookup"| PAY_GW
    HUB <-->|"Webhook & REST JSON (OpenAPI 3.0)"| GPLAY
    HUB -->|"Async Queue / Webhook"| NOTI_GW
```

### 6.1. Bảng Ranh giới Phạm vi (In-Scope vs. Out-of-Scope)

| Hạng mục | Trong phạm vi (In-Scope — 7 Hạng mục cốt lõi) | Ngoài phạm vi (Out-of-Scope — Tuyệt đối không làm) |
| :--- | :--- | :--- |
| **1. Tiếp nhận & Phân loại** | Cổng gửi yêu cầu cho 3 luồng (Hoàn tiền, Khôi phục tài khoản, Báo cáo lừa đảo), tự động nhận diện loại ca và kiểm tra tuổi người chơi (`< 16 tuổi`). | Không xây dựng hệ thống Live Chat AI tư vấn cách chơi game hoặc hỗ trợ lỗi kỹ thuật (lag, bug đồ họa). |
| **2. Quản lý ca (Case Management)** | Quản lý vòng đời trạng thái ca, đếm ngược SLA theo từng kênh thanh toán, phân công tự động/thủ công, lưu lịch sử trao đổi. | Không thay thế phần mềm CRM Marketing hay công cụ quản lý cộng đồng Fanpage. |
| **3. Gom bằng chứng tự động** | Tự động truy xuất (qua Mock Data/API) lịch sử nạp, trạng thái giao hàng, log tiêu thụ vật phẩm, thiết bị, IP, thông tin KYC NĐ 147 để đóng gói thành **Evidence Pack**. | Không xây dựng Game Server thật hay hệ thống Anti-Cheat chống hack/cheat trong trận đấu (Aimbot, Map hack). |
| **4. Quy tắc quyết định & Phân luồng** | Động cơ chấm điểm rủi ro (Risk Score 0–100) và bảng quyết định tự động duyệt/từ chối/chuyển chuyên viên (Auto-Approve, Auto-Reject, Manual Escalation). | Không dùng mô hình Black-box Deep Learning không giải thích được lý do từ chối (vì Pháp chế và Store đòi hỏi bằng chứng tường minh). |
| **5. Thông báo tiến độ** | Gửi thông báo tự động qua Email/SMS/In-game khi ca chuyển trạng thái, khi cần bổ sung bằng chứng hoặc khi có kết quả xử lý. | Không xây dựng cổng gửi SMS viễn thông thật (chỉ mô phỏng qua Notification Log & UI). |
| **6. Báo cáo & Dashboard KPI** | Dashboard theo dõi SLA, tỷ lệ thắng Chargeback, đồng hồ cảnh báo sớm ngưỡng **Visa VAMP (1,5%)**, thống kê lừa đảo. | Không xây dựng phần mềm kế toán thuế, ERP hay báo cáo tài chính doanh nghiệp tổng thể. |
| **7. Phân quyền & Kiểm toán** | Phân quyền RBAC cho 5 vai trò nội bộ, che dấu dữ liệu nhạy cảm (PII/PCI Masking), ghi **Immutable Audit Log** mọi thao tác xem/sửa/xuất dữ liệu. | **Không làm sàn hay trung gian mua bán tài khoản/vật phẩm ảo** giữa người chơi (vi phạm Nghị định 147/2024/NĐ-CP). Không tích hợp thanh toán thật hay lưu số thẻ đầy đủ. |

---

## 7. Danh mục Rủi ro Dự án & Kế hoạch Giảm thiểu (Risk Register)

| Mã Rủi ro | Mô tả Rủi ro | Loại Rủi ro | Xác suất | Tác động | Chiến lược Giảm thiểu trong Thiết kế BA (Mitigation Plan) |
| :---: | :--- | :---: | :---: | :---: | :--- |
| **`RSK-01`** | **Dự thảo sửa đổi Nghị định 147 (07/2026)** đề xuất giới hạn 60 phút/ngày cho người dưới 16 tuổi và bắt buộc gắn nhãn độ tuổi có thể thay đổi quy định khi ban hành chính thức. | Pháp lý | Trung bình | Trung bình | Không hard-code ngưỡng tuổi cố định trong code; thiết kế bảng cấu hình tham số (`age_threshold_guardian = 16`, `age_threshold_minor = 18`) để Admin cấu hình động khi luật đổi. |
| **`RSK-02`** | **Rò rỉ dữ liệu cá nhân (SĐT, CCCD, Hồ sơ trẻ em)** khi nhân viên CSKH tra cứu hoặc xuất file bằng chứng gửi cho ngân hàng/Store, vi phạm Luật BVDLCN 91/2025/QH15 & NĐ 356/2025. | Tuân thủ & Bảo mật | Cao | Rất cao | Mặc định che dấu PII (`090***456`, `Nguyễn Văn *`); thao tác bấm "Xem đầy đủ" (Unmask) bắt buộc nhập lý do + gắn với mã ca đang mở + ghi vào bảng `audit_logs` không cho phép xóa. File xuất cho Store tự động ẩn CCCD. |
| **`RSK-03`** | **Độ trễ đồng bộ dữ liệu (Data Latency)** giữa Game Server và Hub khiến người chơi vừa tiêu hết Kim cương xong liền bấm đòi hoàn tiền trong vòng 1-2 phút trước khi log kịp về. | Kỹ thuật | Trung bình | Cao | Thiết kế bước **Real-time Inventory Lock & Sync**: Khi nhận yêu cầu hoàn tiền, Hub gọi lệnh khóa tạm thời số dư vật phẩm trên Game Server và lấy snapshot thời gian thực trước khi chạy Rule Engine. |
| **`RSK-04`** | **Thiếu dữ liệu sản xuất thật (Production Data)** trong quá trình làm dự án BA dẫn đến quy tắc nghiệp vụ xa rời thực tế. | Dự án BA | Cao | Trung bình | Xây dựng bộ Mock Data chuẩn hóa (`CSV` + `SQL`) bao phủ đầy đủ các kịch bản biên (Edge cases) và kiểm chứng qua tài liệu phỏng vấn Stakeholder chuyên sâu. |
| **`RSK-05`** | **Phình to phạm vi (Scope Creep)** sang việc xây dựng tính năng định giá vật phẩm hoặc hỗ trợ hòa giải mua bán tài khoản giữa 2 người chơi. | Phạm vi | Trung bình | Cao | Khóa chặt quy tắc nghiệp vụ `BR-SCM-04`: Mọi tranh chấp phát sinh từ giao dịch mua bán tài khoản bằng tiền thật đều bị coi là vi phạm Điều khoản dịch vụ (ToS) và Nghị định 147; hệ thống chỉ xác minh chủ gốc hợp pháp hoặc khóa tài khoản vi phạm, tuyệt đối không phân xử tiền mua bán ngoài luồng. |
