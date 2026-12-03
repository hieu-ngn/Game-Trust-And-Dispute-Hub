<div align="center">

# 🛡️ Game Trust & Dispute Hub

### Hồ sơ Phân tích Nghiệp vụ & Thiết kế Hệ thống (End-to-End IT Business Analyst Portfolio)

*Hệ thống tập trung xử lý **Hoàn tiền & Chargeback**, **Khôi phục Tài khoản** và **Điều tra Lừa đảo** cho Nhà phát hành Game di động tại Việt Nam*

[![BABOK v3](https://img.shields.io/badge/Standard-IIBA%20BABOK%20v3-2563eb?style=flat-square)](./01-Discovery-and-Strategy/01-Problem-Statement-and-Business-Case.md)
[![BPMN 2.0](https://img.shields.io/badge/Process-BPMN%202.0.2-059669?style=flat-square)](./02-Process-and-Rules/04-AS-IS-Process-Models.md)
[![UML 2.5](https://img.shields.io/badge/Modeling-UML%202.5-7c3aed?style=flat-square)](./03-Requirements-Specification/07-Use-Case-Diagram-and-Specifications.md)
[![OpenAPI 3.0](https://img.shields.io/badge/API-OpenAPI%203.0.3-0ea5e9?style=flat-square)](./04-Data-and-Integration/10-API-Integration-Specification.yaml)
[![PostgreSQL 3NF](https://img.shields.io/badge/Database-3NF%20ERD%20%2B%20SQL-334155?style=flat-square)](./04-Data-and-Integration/09-ERD-and-Data-Dictionary.md)
[![Compliance](https://img.shields.io/badge/Compliance-N%C4%90%20147%20%7C%20BVDLCN%2091%2F2025%20%7C%20PCI%20DSS%20v4.0.1-d97706?style=flat-square)](./02-Process-and-Rules/05-Business-Rules-Catalog.md)
[![Prototype](https://img.shields.io/badge/UI%2FUX-Interactive%20HTML%20Prototype-dc2626?style=flat-square)](./05-UI-UX-Wireframes/interactive-prototype.html)

**[📌 Tổng quan](#-1-bài-toán--bối-cảnh-thực-tế) • [🏗️ Kiến trúc Giải pháp](#-2-kiến-trúc-giải-pháp--4-điểm-nhấn-kỹ-thuật) • [🖥️ Dùng thử Prototype](#-3-trải-nghiệm-interactive-html-prototype) • [📚 12 Sản phẩm BA](#-5-danh-mục-đầy-đủ-12-sản-phẩm-ba--tài-liệu-kỹ-thuật) • [📐 10 Loại Biểu đồ](#-6-bản-đồ-10-loại-biểu-đồ-kỹ-thuật-trong-dự-án) • [🧭 Hướng dẫn Đọc](#-7-lộ-trình-đọc-dự-án-theo-vai-trò)**

</div>

---

## 🎯 Dự án này là gì? (30-Second Overview)

**Game Trust & Dispute Hub** là một bộ hồ sơ **Phân tích Nghiệp vụ Phần mềm (IT Business Analysis & System Analysis)** hoàn chỉnh từ đầu đến cuối — không chỉ dừng ở tài liệu chữ, mà đi sâu tới **Quy tắc Quyết định (DMN Decision Tables)**, **Sơ đồ Tuần tự gọi API (UML Sequence)**, **Cơ sở dữ liệu 3NF (ERD + SQL DDL + Mock CSV)**, **Hợp đồng tích hợp OpenAPI 3.0.3** và một **Nguyên mẫu Web tương tác trực tiếp (Interactive HTML Prototype)**.

Dự án giải quyết một bài toán thực tế và cấp bách của các nhà phát hành game di động tại Việt Nam năm 2026: **hợp nhất 3 luồng nghiệp vụ đang bị phân mảnh giữa 5 phòng ban** (CSKH, Kế toán Đối soát, Trust & Safety, Pháp chế/DPO và Quản lý Vận hành) vào một nền tảng duy nhất có khả năng tự động gom bằng chứng trong `< 3 giây`, chống thất thoát tài chính và tuân thủ chặt chẽ pháp luật Việt Nam cùng tiêu chuẩn mạng thẻ quốc tế.

> **Hồ sơ Doanh nghiệp Giả định (Baseline Profile)**: Toàn bộ số liệu ROI, SLA, KPI và dữ liệu mẫu được neo thống nhất trên mô hình **VinaPlay Studio** — nhà phát hành game di động quy mô vừa tại Việt Nam vận hành 3 tựa game (*Thần Kiếm Mobile*, *Đế Chế Chiến Thuật*, *Nông Trại Vui Vẻ*), đạt **1,2 triệu MAU**, **85.000 giao dịch IAP/tháng** (~25,5 tỷ VNĐ/tháng) và xử lý **~2.450 ca tranh chấp/khiếu nại mỗi tháng**.

---

## 📌 1. Bài toán & Bối cảnh Thực tế

### 1.1. Tại sao Nhà phát hành Game Việt Nam cần hệ thống này vào năm 2026?

Thị trường game di động Việt Nam tăng trưởng mạnh về quy mô (4,9 tỷ lượt tải toàn cầu, doanh thu IAP tăng ~83% YoY), nhưng đồng thời nhà phát hành phải đối mặt cùng lúc với **4 áp lực lớn**:

| Áp lực Thực tế | Tác động trực tiếp đến Nhà phát hành | Hậu quả nếu xử lý thủ công (AS-IS) |
| :--- | :--- | :--- |
| **1. Chính sách Chargeback mới của Google Play (từ 03/08/2026)** | Nhà phát triển phải chịu giá trị đơn hàng (trừ phí dịch vụ Google) **cộng phí phạt chargeback ngân hàng**; Google cung cấp **Review Refund API** tùy chọn để chia sẻ trạng thái tiêu thụ vật phẩm. | Không đồng bộ log tiêu thụ Kim cương $\rightarrow$ người chơi quay Gacha hết đồ vẫn đòi hoàn tiền thành công; tỷ lệ thua chargeback lên tới **82%**. |
| **2. Visa siết ngưỡng VAMP khu vực APAC (từ 01/04/2026)** | Ngưỡng "excessive" của **Visa VAMP** giảm xuống **1,5%** (tính theo `(TC40 Fraud + TC15 Disputes) / Settled CNP Transactions`). | Tỷ lệ VAMP kênh thẻ Webshop chạm **1,28%** (sát ngưỡng phạt), không có đồng hồ cảnh báo sớm $\rightarrow$ nguy cơ bị phạt tiền hoặc khóa cổng thẻ. |
| **3. Khung Pháp lý Việt Nam mới (2024–2026)** | • **Nghị định 147/2024/NĐ-CP**: Bắt buộc xác thực SĐT, lưu ngày sinh, có luồng giám hộ cho người chơi `< 16 tuổi`, cấm mua bán tài khoản/vật phẩm ảo.<br>• **Luật BVDLCN 91/2025/QH15 & NĐ 356/2025/NĐ-CP** (hiệu lực 01/01/2026): Bắt buộc Consent, phân quyền truy cập PII, nhật ký kiểm toán và giới hạn lưu trữ.<br>• **PCI DSS v4.0.1**: Cấm lưu số thẻ đầy đủ (Full PAN). | Nhân viên CSKH mở 4 tab, tải ảnh CCCD/SĐT về máy cá nhân, không có Audit Log, không tách luồng người chơi `< 16 tuổi` $\rightarrow$ rủi ro vi phạm pháp luật nghiêm trọng. |
| **4. Lừa đảo Tầng xã hội & Bẫy "Chủ cũ bán nick đòi lại"** | Kẻ gian giả mạo Admin/phishing rồi tẩu tán vật phẩm qua nhiều tài khoản phụ (Mule accounts) trong **15–45 phút**; hoặc chủ cũ bán tài khoản ngoài luồng (RMT) rồi dùng giấy tờ gốc báo hack để cướp lại nick. | CSKH đọc ticket sau 18–24h (đồ đã mất sạch); mỗi nhân viên phán đoán chủ tài khoản một kiểu $\rightarrow$ **22% ca khôi phục bị khiếu nại ngược**. |

### 1.2. Tác động Kinh doanh Dự kiến (AS-IS vs. TO-BE Impact)

| Chỉ số Cốt lõi (KPI) | Hiện trạng (AS-IS) | Mục tiêu với Hub (TO-BE) | Giá trị Đạt được |
| :--- | :---: | :---: | :--- |
| **Thời gian gom bằng chứng 1 ca** | 45–90 phút (chờ IT 24–72h) | **`< 3 giây`** (Tự động 100% qua API) | Nhanh hơn **> 900 lần** |
| **Thời gian xử lý Hoàn tiền (MTTR)** | 72 giờ | **`< 5 phút`** (65% ca Auto) / **`< 12 giờ`** (Thẩm định) | Giảm **83%–99%** thời gian |
| **Tỷ lệ thắng Kháng cáo Chargeback** | 18% | **`>= 65%`** (nhờ Review Refund API & Evidence Pack) | Thu hồi **~248 triệu VNĐ/tháng** |
| **Tỷ lệ Visa VAMP hàng tháng** | 1,28% (Sát trần 1,5%) | **`< 0,65%`** (Cảnh báo sớm ở `0,8%` và `1,0%`) | An toàn tuyệt đối trước mạng thẻ |
| **Độ chính xác Khôi phục Tài khoản** | 78% (22% khiếu nại ngược) | **`>= 96%`** (Chặn triệt để bán nick đòi lại RMT) | Chuẩn hóa quyết định (`< 5%` sai lệch) |
| **Tốc độ chặn tẩu tán đồ Lừa đảo** | 18–36 giờ (Mất 85% đồ) | **`< 10 giây`** (Auto-Quarantine 24h) | Đóng băng **> 80%** tài sản tang vật |
| **Hiệu quả Tài chính (Business Case)** | Thất thoát lớn | **Tiết kiệm ~5,76 tỷ VNĐ/năm** (Đầu tư 1,4 tỷ) | **ROI 311,5%** · Hoàn vốn **2,92 tháng** |

---

## 🏗️ 2. Kiến trúc Giải pháp & 4 Điểm nhấn Kỹ thuật

Mọi yêu cầu từ người chơi hoặc Webhook tranh chấp từ ngân hàng/Store đều đi qua một **Lớp Tiếp nhận & Quản lý Ca tập trung**, kết nối với **Trình Gom Bằng chứng Tự động (< 3s)** và **Động cơ Quy tắc (Rule & Risk Engine)** trước khi phân luồng vào 3 Module chuyên biệt:

```mermaid
flowchart TB
    subgraph Actors["👥 BÊN LIÊN QUAN (6 VAI TRÒ RBAC)"]
        P["Người chơi & Giám hộ (<16t)"]
        CS["CSKH Tier 1/2"]
        FIN["Kế toán Đối soát"]
        TS["Trust & Safety"]
        LEG["Pháp chế / DPO"]
        OPS["Quản lý Vận hành"]
    end

    subgraph Hub["🛡️ GAME TRUST & DISPUTE HUB (TO-BE ARCHITECTURE)"]
        ING["1. Smart Intake Portal\n(Kiểm tra NĐ 147 <16t, Consent BVDLCN, Lọc PAN PCI DSS)"]
        CM["2. Case Management & SLA Engine\n(State Machine, Đếm ngược SLA, VIP Priority Routing)"]

        subgraph Modules["3 Module Nghiệp vụ Chuyên biệt"]
            M1["💳 Module Hoàn tiền & Chargeback\n(Atomic Rollback, Representment Pack)"]
            M2["🔐 Module Khôi phục Tài khoản\n(Chấm điểm 2D: Ownership vs RMT Recall)"]
            M3["🕸️ Module Điều tra Lừa đảo\n(Auto-Quarantine <10s, 2-Hop Link Graph)"]
        end

        subgraph Shared["Dịch vụ Lõi Dùng chung (Shared Services)"]
            EV["⚙️ Auto-Evidence Collector (< 3s)\n& Real-time Inventory Lock"]
            BR["🧠 DMN Rule & Risk Engine\n(Decision Tables Hit=FIRST)"]
            BI["📊 KPI Dashboard &\nVisa VAMP Ratio Monitor"]
            AUD[("🔒 Immutable Audit Log\n(SHA-256 Hash Chain)")]
        end
    end

    subgraph External["🌐 HỆ THỐNG BÊN NGOÀI (OPENAPI 3.0.3 / MOCK DATA)"]
        KYC[("Identity & KYC DB\n(Định danh NĐ 147)")]
        GS[("Game Server & Telemetry\n(Log tiêu đồ, Device, IP)")]
        PAY[("Internal Payment Ledger\n(Masked PAN 4 số)")]
        GP["Google Play Review Refund API &\nVisa TC15/TC40 Webhooks"]
    end

    P --> ING --> CM
    CS & FIN & TS --> CM
    CM --> M1 & M2 & M3
    M1 & M2 & M3 --> EV & BR
    EV --> KYC & GS & PAY
    M1 <--> GP
    OPS --> BI
    LEG --> AUD
    CM & M1 & M2 & M3 --> AUD
```

### 💡 4 Điểm nhấn Kỹ thuật & Nghiệp vụ Nổi bật của Đồ án

1. **Chống "Friendly Fraud" sau mốc 03/08/2026 (`BR-REF-01`..`BR-REF-06`)**:
   - Ngay khi mở ca hoàn tiền, hệ thống gọi lệnh **Real-time Inventory Lock** khóa tạm số dư vật phẩm trên Game Server (chống việc người chơi gửi đơn rồi vào game tiêu hết Kim cương).
   - Nếu `CR = 0%` và thỏa `Rule R1/R3`: thực thi **Atomic Rollback** (phải trừ đồ thành công mới phát lệnh hoàn tiền).
   - Nếu `CR > 0%` (`Rule R5`): tự động từ chối và đẩy `deliveryStatus = DELIVERED` + `consumptionState = FULLY_CONSUMED` qua **Google Play Review Refund API**.
2. **Ma trận Chấm điểm Kép bắt bài "Chủ cũ bán nick rồi báo mất đòi lại" (`BR-REC-01`, `BR-REC-02`)**:
   - Kết hợp 2 trục độc lập: **Ownership Verification Score ($S_{\text{own}} \in [0, 100]$)** (đối chiếu SĐT/CCCD gốc NĐ 147, thiết bị gốc, hóa đơn cũ) và **RMT Anomaly Score ($S_{\text{rmt}} \in [0, 100]$)** (phát hiện chủ cũ tự đọc OTP đổi SĐT, mở chụp ảnh kho đồ trước khi đổi, đợi người mua nạp tiền mới nhiều ngày rồi mới báo hack).
   - Khi $S_{\text{own}} \ge 80$ nhưng $S_{\text{rmt}} \ge 60$ (`Rule RC3`): hệ thống **khóa cứng nút duyệt trả tài khoản của CSKH** và đẩy thẳng sang Trust & Safety điều tra vi phạm RMT.
3. **Đua tốc độ với Nhóm Lừa đảo bằng Auto-Quarantine `< 10s` & Đồ thị Liên kết 2 bậc (`BR-SCM-01`..`BR-SCM-03`)**:
   - Tự động khóa quyền giao dịch 24h (`QUARANTINED_24H`) ngay khi tài khoản nghi phạm chạm ngưỡng tố cáo để chặn tẩu tán tài sản trong 15–30 phút đầu.
   - Dựng **Account Link Graph (2-Hop BFS)** nối các tài khoản chung `Device Fingerprint`, `IP Subnet /24` và luồng chuyển đồ 1 chiều (`Lure` $\rightarrow$ `Mule` $\rightarrow$ `Vault`) để **Khóa Cụm (`Cluster Ban`)** và hoàn trả tang vật cho nạn nhân.
4. **Privacy & Compliance by Design (`BR-CMP-01`..`BR-CMP-05`, `BR-REC-03`)**:
   - **Nghị định 147/2024/NĐ-CP**: Tự động nhận diện tài khoản `< 16 tuổi` và bắt buộc **OTP Người giám hộ** trước khi xử lý; không làm trung gian phân xử mua bán tài khoản RMT.
   - **Luật BVDLCN 91/2025 & NĐ 356/2025**: Mặc định hiển thị `Masked PII` (`098***456`, `0792******89`) và so khớp ngầm bằng `SHA-256 Hash` ở Backend; thao tác bấm `👁️ Giải mã PII gốc (30s)` bị giới hạn theo RBAC và ghi đồng bộ vào bảng **`audit_logs` bất biến** (`REVOKE UPDATE/DELETE` + chuỗi băm `SHA-256 Hash Chain`).
   - **PCI DSS v4.0.1**: Tuyệt đối không lưu Full PAN/CVV; tự động lọc và che dãy 13–19 chữ số thẻ ngay khi người chơi gõ trên giao diện.

---

## 🖥️ 3. Trải nghiệm Interactive HTML Prototype

Dự án đi kèm một **ứng dụng Web tương tác độc lập** (single-file HTML/CSS/JS, không cần cài Node.js hay server) tại **[`05-UI-UX-Wireframes/interactive-prototype.html`](./05-UI-UX-Wireframes/interactive-prototype.html)**, được nạp sẵn dữ liệu khớp 100% với bộ Mock CSV và Business Rules.

### Cách chạy thử trong 10 giây:
- **Cách 1 (Chạy Local)**: Clone repo hoặc tải file [`interactive-prototype.html`](./05-UI-UX-Wireframes/interactive-prototype.html) về máy rồi nhấp đúp mở bằng Chrome / Edge / Firefox.
- **Cách 2 (Mở qua GitHub Pages — nếu bật Pages trên nhánh `main`)**: `https://hieu-ngn.github.io/Game-Trust-And-Dispute-Hub/05-UI-UX-Wireframes/interactive-prototype.html`

### 4 Kịch bản Nên bấm thử trên Prototype:
1. **Test Nghị định 147 (`< 16 tuổi`) & Lọc thẻ PCI DSS *(Tab 1 — Cổng Người Chơi)***:
   - Đổi người chơi sang `PLY-1004 (BeNa_Cute13 - 13 tuổi)` $\rightarrow$ thấy Banner chặn bắt buộc nhập **OTP Người giám hộ** (`147202`).
   - Gõ thử 16 chữ số thẻ ngân hàng bất kỳ vào ô mô tả $\rightarrow$ thấy hệ thống lập tức thay thế bằng `[REDACTED-CARD-PCI-DSS]`.
2. **Test Bắt bài "Chủ cũ bán nick đòi lại" & Giải mã PII 30s *(Tab 2 — Bàn Làm Việc 360°)***:
   - Mở ca `CASE-2026-0009` ($S_{\text{own}} = 95$, $S_{\text{rmt}} = 82$) $\rightarrow$ thử đổi **Vai trò RBAC** ở góc trên bên phải sang `CSKH Tier 1/2` rồi bấm `👁️ Giải mã xem PII gốc (30s)` (sẽ bị chặn `403 RBAC`), sau đó đổi sang `Trust & Safety` để giải mã và xem dòng **Audit Log SHA-256** mới sinh ra ở *Tab 3*!
3. **Test Đồ thị Liên kết Lừa đảo *(Tab 2 — Bàn Làm Việc 360°)***:
   - Chọn ca `CASE-2026-0010` để xem sơ đồ mạng lưới 4 tài khoản (`PLY-9991` $\rightarrow$ `Mules 9992/9993` $\rightarrow$ `Vault 9999`) dùng chung giả lập `DEV-EMU-LD666` đã bị Auto-Quarantine trong 8 giây.
4. **Test Đồng hồ Cảnh báo Visa VAMP *(Tab 3 — Dashboard KPI & Audit Log)***:
   - Bấm các nút mô phỏng `🟢 0.62%`, `🟡 0.86% (Cảnh báo Vàng - Bật Proactive Refund)` và `🔴 1.12% (Cảnh báo Đỏ - Bắt buộc 3DS2)` để xem cơ chế phòng vệ trước trần phạt `1,50%` của Visa APAC.

---

## 📂 4. Cấu trúc Kho Lưu trữ (Repository Structure)

```text
Game-Trust-And-Dispute-Hub/
├── README.md                                                    # Trang chủ điều hướng toàn bộ dự án (Bạn đang đọc)
├── Bối cảnh đề tài Game Trust & Dispute Hub.md                  # Đề bài gốc & Nghiên cứu thị trường/pháp lý 2026
├── 13-BA-Project-Summary-and-Diagram-Guide.md                   # Báo cáo tổng kết & Cẩm nang giải mã 10 loại biểu đồ
│
├── 01-Discovery-and-Strategy/                                   # PHA 1: CHIẾN LƯỢC, STAKEHOLDER & KHẢO SÁT
│   ├── 01-Problem-Statement-and-Business-Case.md                # Deliverable #01: Ishikawa, C4 Context, ROI 311.5%, BO-01..05
│   ├── 02-Stakeholder-Analysis-and-RACI.md                      # Deliverable #02: 7 Stakeholders, Power/Interest, RBAC, RACI 20 HĐ
│   └── 03-Elicitation-Plan-and-Interview-Notes.md               # Deliverable #03: Kế hoạch khảo sát, Biên bản phỏng vấn, 22 NEEDs
│
├── 02-Process-and-Rules/                                        # PHA 2: QUY TRÌNH NGHIỆP VỤ & ĐỘNG CƠ QUY TẮC
│   ├── 04-AS-IS-Process-Models.md                               # Deliverable #04: 3 Sơ đồ BPMN AS-IS, Lean PCE & 9 Điểm nghẽn
│   ├── 05-Business-Rules-Catalog.md                             # Deliverable #05: 26+ Business Rules, DMN Decision Tables, 2D Scoring
│   └── 08-TO-BE-Process-and-Sequence-Diagrams.md                # Deliverable #08: BPMN TO-BE, 3 UML Sequence Diagrams & Statechart
│
├── 03-Requirements-Specification/                               # PHA 3: ĐẶC TẢ YÊU CẦU PHẦN MỀM (SRS)
│   ├── 06-Functional-and-NonFunctional-Requirements.md          # Deliverable #06: 35 User Stories (BDD Gherkin) & 12 NFRs
│   └── 07-Use-Case-Diagram-and-Specifications.md                # Deliverable #07: UML 2.5 Use Case Diagram & 8 Full UC Specs
│
├── 04-Data-and-Integration/                                     # PHA 4: KIẾN TRÚC DỮ LIỆU, OPENAPI & MOCK DATA
│   ├── 09-ERD-and-Data-Dictionary.md                            # Deliverable #09: Crow's Foot 3NF ERD (14 bảng) & Data Dictionary
│   ├── 10-API-Integration-Specification.yaml                    # Hợp đồng API OpenAPI 3.0.3 (Google Play, Visa Webhook, Game API)
│   └── mock-data/                                               # Bộ dữ liệu giả lập khớp 100% kịch bản kiểm thử
│       ├── schema.sql                                           # PostgreSQL DDL kèm constraint PCI DSS & Audit Log
│       ├── mock_players_kyc.csv                                 # 15 hồ sơ người chơi (VIP, <16t có Giám hộ, RMT Recall, Cụm Scam)
│       ├── mock_transactions_items.csv                          # 10 giao dịch IAP đa kênh kèm trạng thái giao & tỷ lệ tiêu thụ CR%
│       └── mock_cases_disputes.csv                              # 12 ca tranh chấp mẫu trải đều 3 module & các nhánh Rule Engine
│
├── 05-UI-UX-Wireframes/                                         # PHA 5: THIẾT KẾ GIAO DIỆN & PROTOTYPE
│   ├── 10-Wireframe-Specifications.md                           # Deliverable #10 (Specs): Screen Flow, Field Validations & RBAC UI
│   └── interactive-prototype.html                               # Deliverable #10 (Live Demo): Nguyên mẫu HTML/JS 3 màn hình
│
└── 06-Backlog-and-Testing/                                      # PHA 6: BACKLOG, TRUY VẾT & KIỂM THỬ UAT
    ├── 11-Product-Backlog-and-RTM.md                            # Deliverable #11: MoSCoW Roadmap (3 Phases) & Bidirectional RTM
    └── 12-Test-Cases-and-UAT-Checklist.md                       # Deliverable #12: 21 System Test Cases (ISTQB) & UAT 5 Phòng ban
```

---

## 📚 5. Danh mục Đầy đủ 12 Sản phẩm BA & Tài liệu Kỹ thuật

Toàn bộ tài liệu được liên kết chặt chẽ theo chuỗi truy vết khép kín từ mục tiêu kinh doanh (`BO-*`) tới kịch bản kiểm thử (`TC-*`):

```mermaid
flowchart LR
    subgraph P1["01. Khởi tạo & Chiến lược"]
        D1["01. Business Case\n(BO-01..05)"]
        D2["02. Stakeholder\n& RACI / RBAC"]
        D3["03. Elicitation\n(NEED-01..22)"]
    end

    subgraph P2["02. Quy trình & Quy tắc"]
        D4["04. BPMN AS-IS\n(BN-01..03)"]
        D5["05. Business Rules\n(BR-* & DMN)"]
        D8["08. TO-BE, Sequence\n& State Machine"]
    end

    subgraph P3["03. Đặc tả SRS"]
        D6["06. 35 User Stories\n(Gherkin) & 12 NFRs"]
        D7["07. Use Case UML\n(UC-01..08)"]
    end

    subgraph P4["04. Dữ liệu & API"]
        D9["09. 3NF ERD (14 bảng)\n& Data Dictionary"]
        API["10-API. OpenAPI 3.0\n& SQL/CSV Mock Data"]
    end

    subgraph P5["05. UI/UX"]
        D10["10. Wireframe Specs &\nInteractive Prototype"]
    end

    subgraph P6["06. Backlog & UAT"]
        D11["11. MoSCoW Backlog\n& Bidirectional RTM"]
        D12["12. 21 Test Cases\n& UAT Sign-off"]
    end

    D1 --> D2 --> D3 --> D4 --> D5
    D5 --> D6 & D7 & D8
    D6 & D7 & D8 --> D9 & API & D10
    D6 & D9 & D10 --> D11 --> D12
```

| STT | Hạng mục BA (Deliverable) | Liên kết Tài liệu (Click để đọc trên GitHub) | Kỹ thuật & Chuẩn Áp dụng | Trạng thái |
| :-: | :--- | :--- | :--- | :-: |
| **00** | **Bối cảnh & Đề bài gốc** | [`Bối cảnh đề tài Game Trust & Dispute Hub.md`](./Bối%20cảnh%20đề%20tài%20Game%20Trust%20&%20Dispute%20Hub.md) | Market Research & Regulatory Synthesis (2026) | ✅ |
| **01** | **Problem Statement & Business Case** | [`01-Problem-Statement-and-Business-Case.md`](./01-Discovery-and-Strategy/01-Problem-Statement-and-Business-Case.md) | Ishikawa Fishbone, 5W2H, ROI/Payback Model, C4 Context, Risk Register | ✅ |
| **02** | **Stakeholder Analysis, RBAC & RACI** | [`02-Stakeholder-Analysis-and-RACI.md`](./01-Discovery-and-Strategy/02-Stakeholder-Analysis-and-RACI.md) | Power-Interest Quadrant, Conflict Resolution, RBAC Matrix, RACI 20 Activities | ✅ |
| **03** | **Elicitation Plan, Interviews & Needs** | [`03-Elicitation-Plan-and-Interview-Notes.md`](./01-Discovery-and-Strategy/03-Elicitation-Plan-and-Interview-Notes.md) | Semi-structured Interviews, Assumption Validation, 22 Validated Needs (`NEED-*`) | ✅ |
| **04** | **AS-IS Process Models (3 Luồng)** | [`04-AS-IS-Process-Models.md`](./02-Process-and-Rules/04-AS-IS-Process-Models.md) | BPMN 2.0 Swimlanes, Lean Touch/Wait Time & PCE Analysis, 9 Bottlenecks | ✅ |
| **05** | **Business Rules Catalog & DMN** | [`05-Business-Rules-Catalog.md`](./02-Process-and-Rules/05-Business-Rules-Catalog.md) | 26+ Business Rules (`BR-*`), DMN Decision Tables (`Hit=FIRST`), 2D RMT Scoring | ✅ |
| **06** | **Functional (User Stories) & NFRs** | [`06-Functional-and-NonFunctional-Requirements.md`](./03-Requirements-Specification/06-Functional-and-NonFunctional-Requirements.md) | 35 INVEST User Stories, Cucumber BDD Gherkin (`Given/When/Then`), 12 NFRs | ✅ |
| **07** | **Use Case Diagram & Full Specs** | [`07-Use-Case-Diagram-and-Specifications.md`](./03-Requirements-Specification/07-Use-Case-Diagram-and-Specifications.md) | UML 2.5 Use Case (`<<include>>`/`<<extend>>`), 8 Detailed UC Specs (`UC-01`..`08`) | ✅ |
| **08** | **TO-BE Process, Sequence & Statechart** | [`08-TO-BE-Process-and-Sequence-Diagrams.md`](./02-Process-and-Rules/08-TO-BE-Process-and-Sequence-Diagrams.md) | BPMN TO-BE, 3 UML Sequence Diagrams (`par`/`alt`/`opt`), Case State Machine | ✅ |
| **09** | **ERD, Data Dictionary, API & Mock Data** | [`09-ERD-and-Data-Dictionary.md`](./04-Data-and-Integration/09-ERD-and-Data-Dictionary.md) · [`OpenAPI YAML`](./04-Data-and-Integration/10-API-Integration-Specification.yaml) · [`schema.sql`](./04-Data-and-Integration/mock-data/schema.sql) | Crow's Foot 3NF ERD (14 tables), PII/PCI Classification, OpenAPI 3.0.3, SQL & 3 CSVs | ✅ |
| **10** | **Wireframe Specs & HTML Prototype** | [`10-Wireframe-Specifications.md`](./05-UI-UX-Wireframes/10-Wireframe-Specifications.md) · [`interactive-prototype.html`](./05-UI-UX-Wireframes/interactive-prototype.html) | UI Screen Flow, Field Validation Specs, Standalone Interactive HTML/JS App | ✅ |
| **11** | **Product Backlog (MoSCoW) & RTM** | [`11-Product-Backlog-and-RTM.md`](./06-Backlog-and-Testing/11-Product-Backlog-and-RTM.md) | 3-Phase MoSCoW Release Roadmap, End-to-End Bidirectional Traceability Matrix | ✅ |
| **12** | **System Test Cases & UAT Checklist** | [`12-Test-Cases-and-UAT-Checklist.md`](./06-Backlog-and-Testing/12-Test-Cases-and-UAT-Checklist.md) | ISTQB Decision Table & Boundary Value Testing (21 TCs), 5-Dept UAT Sign-off | ✅ |
| **13** | **Báo cáo Tổng kết & Cẩm nang Biểu đồ** | [`13-BA-Project-Summary-and-Diagram-Guide.md`](./13-BA-Project-Summary-and-Diagram-Guide.md) | Executive Summary & Technical Guide to all 10 Diagram Types | ✅ |

---

## 📐 6. Bản đồ 10 Loại Biểu đồ Kỹ thuật trong Dự án

Toàn bộ sơ đồ được viết bằng cú pháp **Mermaid gốc**, hiển thị trực tiếp dạng vector sắc nét trên GitHub mà không cần mở file ảnh rời. Nếu bạn muốn tìm hiểu sâu cách vẽ và đọc từng loại biểu đồ, hãy xem thêm tại [`13-BA-Project-Summary-and-Diagram-Guide.md`](./13-BA-Project-Summary-and-Diagram-Guide.md).

| Loại Biểu đồ & Chuẩn | Mục đích Sử dụng | Mở trực tiếp Tài liệu chứa Biểu đồ |
| :--- | :--- | :--- |
| **1. Ishikawa / Fishbone Diagram** | Phân rã 6 nguyên nhân gốc rễ (Data Silos, Manual Ops, Chính sách Store 2026, Pháp lý...) | [`01-Problem-Statement-and-Business-Case.md`](./01-Discovery-and-Strategy/01-Problem-Statement-and-Business-Case.md#2-phân-tích-nguyên-nhân-gốc-rễ-root-cause-analysis--ishikawa--fishbone) |
| **2. C4 Level 1: System Context** | Khoanh vùng ranh giới hệ thống với 6 nhóm người dùng và 5 hệ thống ngoài | [`01-Problem-Statement-and-Business-Case.md`](./01-Discovery-and-Strategy/01-Problem-Statement-and-Business-Case.md#6-phạm-vi-dự-án--ranh-giới-hệ-thống-scope--context-diagram) |
| **3. Power/Interest & 2D Scoring Matrix** | Định vị ảnh hưởng Stakeholder & Ma trận 2 trục chống bán nick đòi lại (`Own` vs `RMT`) | [`02-Stakeholder-Analysis-and-RACI.md`](./01-Discovery-and-Strategy/02-Stakeholder-Analysis-and-RACI.md#2-bản-đồ-quyền-lực--mức-độ-quan-tâm-power--interest-grid) · [`05-Business-Rules-Catalog.md`](./02-Process-and-Rules/05-Business-Rules-Catalog.md#4-nhóm-3-quy-tắc-khôi-phục-tài-khoản-chấm-điểm-chủ-sở-hữu--chống-rmt-recall-br-rec-) |
| **4. BPMN 2.0 Swimlane Flowcharts** | 3 quy trình AS-IS (tô đỏ Bottlenecks) và 1 quy trình TO-BE tự động hóa | [`04-AS-IS-Process-Models.md`](./02-Process-and-Rules/04-AS-IS-Process-Models.md) · [`08-TO-BE-Process-and-Sequence-Diagrams.md`](./02-Process-and-Rules/08-TO-BE-Process-and-Sequence-Diagrams.md#2-quy-trình-nghiệp-vụ-tương-lai-to-be-bpmn-20-swimlane-models) |
| **5. DMN Decision Tables** | Bảng quyết định `DT-REF-01` & `DT-REC-01` (`Hit Policy = FIRST`) cho Rule Engine | [`05-Business-Rules-Catalog.md`](./02-Process-and-Rules/05-Business-Rules-Catalog.md#32-bảng-quyết-định-phân-luồng-hoàn-tiền-dt-ref-01-refund-decision-table) |
| **6. UML 2.5 Use Case Diagram** | Tổng quan chức năng theo tác nhân chuẩn quan hệ `<<include>>` và `<<extend>>` | [`07-Use-Case-Diagram-and-Specifications.md`](./03-Requirements-Specification/07-Use-Case-Diagram-and-Specifications.md#11-sơ-đồ-use-case-tổng-thể-hệ-thống-uml-system-use-case-diagram) |
| **7. UML 2.5 Sequence Diagrams (x3)** | Luồng gọi API chi tiết: Google Play Review Refund, RMT Recall & Link Graph Quarantine | [`08-TO-BE-Process-and-Sequence-Diagrams.md`](./02-Process-and-Rules/08-TO-BE-Process-and-Sequence-Diagrams.md#3-sơ-đồ-tuần-tự-kỹ-thuật-uml-25-sequence-diagrams-cho-3-luồng-khó) |
| **8. UML 2.5 State Machine Diagram** | Vòng đời trạng thái `cases.status` (12 trạng thái + điều kiện tạm dừng đồng hồ SLA) | [`08-TO-BE-Process-and-Sequence-Diagrams.md`](./02-Process-and-Rules/08-TO-BE-Process-and-Sequence-Diagrams.md#4-sơ-đồ-máy-trạng-thái-vòng-đời-ca-khiếu-nại-uml-state-machine-diagram--case-lifecycle) |
| **9. Crow's Foot 3NF ERD** | 14 bảng dữ liệu quan hệ, tách bảng PII mã hóa, `account_link_edges` & Hash Chain Audit | [`09-ERD-and-Data-Dictionary.md`](./04-Data-and-Integration/09-ERD-and-Data-Dictionary.md#2-sơ-đồ-thực-thể-liên-kết-tổng-thể-mermaid-erdiagram--12-bảng-3nf) |
| **10. UI Screen Navigation Flow** | Luồng chuyển màn hình và cơ chế hiển thị Component động theo tuổi `<16` & RBAC | [`10-Wireframe-Specifications.md`](./05-UI-UX-Wireframes/10-Wireframe-Specifications.md#1-sơ-đồ-luồng-điều-hướng-màn-hình-ui-screen-navigation-flow) |

---

## 🧭 7. Lộ trình Đọc Dự án theo Vai trò (Reading Guide)

Nếu bạn là người lần đầu ghé thăm repository này, hãy chọn lộ trình phù hợp nhất với vai trò của mình để nắm trọn dự án chỉ trong **5–10 phút**:

- **👔 Nhà tuyển dụng / Hiring Manager (Tour nhanh 5 phút)**:
  1. Đọc trang `README.md` này để nắm bối cảnh và kết quả kinh doanh.
  2. Mở [`13-BA-Project-Summary-and-Diagram-Guide.md`](./13-BA-Project-Summary-and-Diagram-Guide.md) để xem tổng quan năng lực phân tích & mô hình hóa.
  3. Mở [`05-UI-UX-Wireframes/interactive-prototype.html`](./05-UI-UX-Wireframes/interactive-prototype.html) để tương tác trực tiếp với 3 màn hình sản phẩm.
- **📋 Senior BA / Product Manager**:
  - Xem [`01-Problem-Statement-and-Business-Case.md`](./01-Discovery-and-Strategy/01-Problem-Statement-and-Business-Case.md) $\rightarrow$ [`05-Business-Rules-Catalog.md`](./02-Process-and-Rules/05-Business-Rules-Catalog.md) $\rightarrow$ [`11-Product-Backlog-and-RTM.md`](./06-Backlog-and-Testing/11-Product-Backlog-and-RTM.md) để đánh giá tư duy chiến lược, độ chặt chẽ của Decision Tables và tính truy vết 2 chiều (RTM).
- **💻 Backend Developer / Solution Architect / Data Engineer**:
  - Xem [`08-TO-BE-Process-and-Sequence-Diagrams.md`](./02-Process-and-Rules/08-TO-BE-Process-and-Sequence-Diagrams.md) $\rightarrow$ [`09-ERD-and-Data-Dictionary.md`](./04-Data-and-Integration/09-ERD-and-Data-Dictionary.md) $\rightarrow$ [`10-API-Integration-Specification.yaml`](./04-Data-and-Integration/10-API-Integration-Specification.yaml) và [`schema.sql`](./04-Data-and-Integration/mock-data/schema.sql) để kiểm tra khả năng chuyển hóa yêu cầu thành kiến trúc hệ thống thực tế.
- **🧪 QA Engineer / Compliance & Legal**:
  - Xem [`06-Functional-and-NonFunctional-Requirements.md`](./03-Requirements-Specification/06-Functional-and-NonFunctional-Requirements.md) (Gherkin BDD & NFRs) $\rightarrow$ [`12-Test-Cases-and-UAT-Checklist.md`](./06-Backlog-and-Testing/12-Test-Cases-and-UAT-Checklist.md) để đối chiếu độ bao phủ kiểm thử nghiệp vụ và ràng buộc pháp lý.

---

## ⚖️ 8. Phạm vi, Ranh giới Pháp lý & Ghi chú Dữ liệu (Scope & Disclaimer)

- **Trong phạm vi (In-Scope)**: Tiếp nhận & phân loại 3 luồng sự việc, Quản lý ca & SLA, Gom bằng chứng tự động (dữ liệu giả lập), Động cơ quy tắc & chấm điểm rủi ro, Thông báo tiến độ người chơi, Dashboard KPI & Visa VAMP, Phân quyền RBAC & Nhật ký kiểm toán bất biến.
- **Ngoài phạm vi (Out-of-Scope)**: Không xây dựng Game Server hay Cổng thanh toán thật; không làm hệ thống Anti-Cheat trong trận đấu; **tuyệt đối không thiết kế sàn hay trung gian mua bán tài khoản/vật phẩm ảo giữa người chơi** (nhằm tuân thủ Nghị định 147/2024/NĐ-CP).
- **Tuyên bố miễn trừ & Giả định (Disclaimer)**: Đây là đồ án phân tích nghiệp vụ phần mềm (IT BA Portfolio). Các thông tin thị trường và văn bản pháp lý được tổng hợp từ nguồn công khai để phục vụ thiết kế yêu cầu hệ thống (không thay thế tư vấn pháp lý chính thức). Doanh nghiệp *VinaPlay Studio*, biên bản phỏng vấn và các tập dữ liệu trong `mock-data/` là **dữ liệu giả lập có kiểm soát** phục vụ minh họa quy trình và kiểm thử UAT.

---

<div align="center">

**Tác giả**: [@hieu-ngn](https://github.com/hieu-ngn) · **Dự án IT Business Analysis & System Design Portfolio**  
*Nếu bạn thấy cấu trúc hồ sơ BA này hữu ích, hãy ⭐ Star repository để lưu lại tham khảo!*

</div>
