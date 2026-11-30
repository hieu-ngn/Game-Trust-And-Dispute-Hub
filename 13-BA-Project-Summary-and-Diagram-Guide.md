# 🎓 Báo cáo Tổng kết Đồ án IT Business Analyst & Cẩm nang Giải mã Các loại Biểu đồ Kỹ thuật

> **Dự án**: **Game Trust & Dispute Hub** (Hệ thống Tập trung Xử lý Hoàn tiền/Chargeback, Khôi phục Tài khoản & Điều tra Lừa đảo cho Nhà phát hành Game tại Việt Nam)  
> **Chuẩn áp dụng**: IIBA BABOK® v3 · OMG BPMN™ 2.0.2 · OMG DMN™ · OMG UML® 2.5 · OpenAPI 3.0.3 · ISTQB®  
> **Trạng thái Hồ sơ Dự án**: **Hoàn thiện 100% (12/12 Deliverables + SQL/CSV Mock Data + OpenAPI YAML + Interactive HTML Prototype)**

---

## 1. Bức tranh Tổng thể Đồ án: Chúng ta đã giải quyết bài toán như thế nào?

Từ bài toán bối cảnh thị trường game Việt Nam năm 2026 (doanh thu IAP tăng mạnh kéo theo rủi ro **Google Play chuyển gánh nặng Chargeback sang nhà phát triển từ 03/08/2026**, **Visa siết ngưỡng VAMP khu vực APAC xuống 1,5% từ 01/04/2026**, **Nghị định 147/2024/NĐ-CP** bắt buộc định danh SĐT & quản lý người chơi vị thành niên, **Luật Bảo vệ dữ liệu cá nhân 91/2025/QH15 & Nghị định 356/2025/NĐ-CP** siết chặt kiểm toán PII, và nạn lừa đảo/bán tài khoản rồi báo mất đòi lại), toàn bộ đồ án đã được xây dựng thành **18 files** có tính liên kết khép kín 100%:

| Giai đoạn BABOK | Mã & Tên Sản phẩm BA (Deliverable) | File trong Repository | Điểm Sáng Kỹ thuật & Nghiệp vụ Cốt lõi đã Thiết kế |
| :--- | :--- | :--- | :--- |
| **1. Strategy Analysis** | **#01. Problem Statement & Business Case** | [01-Problem-Statement-and-Business-Case.md](file:///d:/Project/Trust%20&%20Dispute%20Hub/01-Discovery-and-Strategy/01-Problem-Statement-and-Business-Case.md) | Phân tích 6 nguyên nhân gốc rễ (Ishikawa), mô hình tài chính ROI **311,5%** (hoàn vốn sau **2,92 tháng**), định nghĩa 5 mục tiêu `BO-01`..`BO-05` và 5 rủi ro `RSK-01`..`RSK-05`. |
| **2. BA Planning & Governance** | **#02. Stakeholder Analysis & RACI Matrix** | [02-Stakeholder-Analysis-and-RACI.md](file:///d:/Project/Trust%20&%20Dispute%20Hub/01-Discovery-and-Strategy/02-Stakeholder-Analysis-and-RACI.md) | Hồ sơ 7 nhóm Stakeholder, giải pháp kiến trúc hóa giải 3 xung đột nghiệp vụ, ma trận phân quyền RBAC 6 vai trò và ma trận RACI cho 20 hoạt động (`ACT-01`..`ACT-20`). |
| **3. Elicitation & Collaboration** | **#03. Elicitation Plan, Interview Notes & Needs** | [03-Elicitation-Plan-and-Interview-Notes.md](file:///d:/Project/Trust%20&%20Dispute%20Hub/01-Discovery-and-Strategy/03-Elicitation-Plan-and-Interview-Notes.md) | Biên bản phỏng vấn sâu 4 phòng ban + khảo sát người chơi, phát hiện 3 điểm mù thực tế (trẻ `<16t` NĐ 147, bẫy RMT Recall, tẩu tán đồ 30 phút) và **22 Nhu cầu (`NEED-01`..`NEED-22`)**. |
| **4. Current Process Analysis** | **#04. Quy trình AS-IS (BPMN 2.0)** | [04-AS-IS-Process-Models.md](file:///d:/Project/Trust%20&%20Dispute%20Hub/02-Process-and-Rules/04-AS-IS-Process-Models.md) | 3 sơ đồ BPMN Swimlanes hiện trạng, đo lường chỉ số Lean ($T_{\text{touch}}$ vs $T_{\text{wait}}$, hiệu suất chu trình $\text{PCE} < 1,3\%$) và định danh **9 Điểm nghẽn (`BN-01.1`..`BN-03.2`)**. |
| **5. Business Rules Modeling** | **#05. Danh mục Quy tắc Nghiệp vụ (DMN)** | [05-Business-Rules-Catalog.md](file:///d:/Project/Trust%20&%20Dispute%20Hub/02-Process-and-Rules/05-Business-Rules-Catalog.md) | **26+ Quy tắc Nghiệp vụ (`BR-*`)**, **2 Bảng Quyết định (`DT-REF-01`, `DT-REC-01`)** theo `Hit Policy = FIRST`, thuật toán chấm điểm 2 trục $(S_{\text{own}}, S_{\text{rmt}})$ và cảnh báo sớm Visa VAMP. |
| **6. Requirements Specification** | **#06. Yêu cầu Chức năng (User Stories) & NFRs** | [06-Functional-and-NonFunctional-Requirements.md](file:///d:/Project/Trust%20&%20Dispute%20Hub/03-Requirements-Specification/06-Functional-and-NonFunctional-Requirements.md) | **35 User Stories (`US-01`..`US-35`)** viết kèm tiêu chí chấp nhận **BDD Gherkin (`Given / When / Then`)** và **12 Yêu cầu Phi chức năng (`NFR-01`..`NFR-12`)** chuẩn ISO 25010. |
| **7. Behavioral UML Modeling** | **#07. Use Case Diagram & Specifications** | [07-Use-Case-Diagram-and-Specifications.md](file:///d:/Project/Trust%20&%20Dispute%20Hub/03-Requirements-Specification/07-Use-Case-Diagram-and-Specifications.md) | Sơ đồ UML 2.5 Use Case tổng thể (chuẩn quan hệ `<<include>>` và `<<extend>>`) và **8 Đặc tả Use Case chi tiết (`UC-01`..`UC-08`)**. |
| **8. Future State & Technical Design** | **#08. Quy trình TO-BE, Sequence & Statechart** | [08-TO-BE-Process-and-Sequence-Diagrams.md](file:///d:/Project/Trust%20&%20Dispute%20Hub/02-Process-and-Rules/08-TO-BE-Process-and-Sequence-Diagrams.md) | Quy trình BPMN TO-BE tự động hóa, **3 Sơ đồ UML Sequence Diagrams** (gọi API đồng bộ/bất đồng bộ) và **1 Sơ đồ Máy trạng thái (`Case Lifecycle State Machine`)**. |
| **9. Data & Integration Architecture** | **#09. ERD (3NF), Data Dictionary, OpenAPI & Mock Data** | [09-ERD-and-Data-Dictionary.md](file:///d:/Project/Trust%20&%20Dispute%20Hub/04-Data-and-Integration/09-ERD-and-Data-Dictionary.md)<br>[10-API-Integration-Specification.yaml](file:///d:/Project/Trust%20&%20Dispute%20Hub/04-Data-and-Integration/10-API-Integration-Specification.yaml)<br>[schema.sql](file:///d:/Project/Trust%20&%20Dispute%20Hub/04-Data-and-Integration/mock-data/schema.sql) + `3 file CSV` | Sơ đồ ERD 14 bảng chuẩn 3NF, phân loại bảo mật `CONFIDENTIAL_PII` & `PCI_RESTRICTED`, file OpenAPI 3.0.3 nối **Google Play Review Refund API**, script DDL SQL và 3 file CSV dữ liệu mẫu. |
| **10. UI/UX & Interactive Prototype** | **#10. Wireframe Specs & HTML Prototype** | [10-Wireframe-Specifications.md](file:///d:/Project/Trust%20&%20Dispute%20Hub/05-UI-UX-Wireframes/10-Wireframe-Specifications.md)<br>[interactive-prototype.html](file:///d:/Project/Trust%20&%20Dispute%20Hub/05-UI-UX-Wireframes/interactive-prototype.html) | Đặc tả UI/UX kèm **Ứng dụng HTML/JS tương tác trực tiếp trên trình duyệt** cho cả 3 màn hình (Cổng người chơi + Bàn làm việc 360° & Link Graph + Dashboard Visa VAMP & Audit Log). |
| **11. Backlog & Traceability** | **#11. Product Backlog (MoSCoW) & RTM** | [11-Product-Backlog-and-RTM.md](file:///d:/Project/Trust%20&%20Dispute%20Hub/06-Backlog-and-Testing/11-Product-Backlog-and-RTM.md) | Lộ trình 3 Phase theo MoSCoW và **Ma trận Truy vết Yêu cầu 2 chiều (`RTM-01`..`RTM-12`)** nối khép kín từ `BO` $\rightarrow$ `NEED` $\rightarrow$ `BR` $\rightarrow$ `US/UC` $\rightarrow$ `ERD/API` $\rightarrow$ `UI` $\rightarrow$ `TC`. |
| **12. Quality & Solution Evaluation** | **#12. System Test Cases & UAT Checklist** | [12-Test-Cases-and-UAT-Checklist.md](file:///d:/Project/Trust%20&%20Dispute%20Hub/06-Backlog-and-Testing/12-Test-Cases-and-UAT-Checklist.md) | **21 Kịch bản Kiểm thử Hệ thống (`TC-*`)** thiết kế theo bảng quyết định & giá trị biên ISTQB, kèm biên bản nghiệm thu UAT cho 5 phòng ban. |

---

## 2. Cẩm nang Giải mã 10 Loại Biểu đồ & Mô hình Kỹ thuật đã sử dụng trong Đồ án (Dành cho Sinh viên IT & BA)

Vì bạn muốn hiểu sâu bản chất từng loại sơ đồ để thuyết trình, bảo vệ đồ án hoặc đi phỏng vấn IT BA / System Analyst, bảng tổng hợp dưới đây đúc kết **"Khi nào dùng - Ai đọc - Cách vẽ - Lỗi sinh viên hay mắc phải"** cho toàn bộ **10 loại biểu đồ** có trong repo của bạn:

```mermaid
flowchart TB
    subgraph L1["TẦNG 1: CHIẾN LƯỢC & PHẠM VI (STRATEGY & SCOPE)"]
        G1["1. Ishikawa / Fishbone Diagram\n(Phân tích Nguyên nhân Gốc rễ)"]
        G2["2. C4 Level 1: System Context Diagram\n(Khoanh vùng Ranh giới Hệ thống & API ngoài)"]
        G3["3. Power / Interest Quadrant Chart\n(Phân tích Quyền lực & Xung đột Stakeholder)"]
    end

    subgraph L2["TẦNG 2: QUY TRÌNH & QUY TẮC NGHIỆP VỤ (PROCESS & RULES)"]
        G4["4. BPMN 2.0 Swimlane Flowchart\n(Quy trình AS-IS tìm điểm nghẽn & TO-BE tự động hóa)"]
        G5["5. DMN Decision Table & 2D Scoring Matrix\n(Bảng quyết định không sót điều kiện cho Rule Engine)"]
    end

    subgraph L3["TẦNG 3: THIẾT KẾ HỆ THỐNG & DỮ LIỆU (SYSTEM & DATA DESIGN)"]
        G6["6. UML 2.5 Use Case Diagram\n(Tổng quan Chức năng theo Actor + <<include>> / <<extend>>)"]
        G7["7. UML 2.5 Sequence Diagram\n(Luồng gọi API theo thời gian thực + par / alt / opt)"]
        G8["8. UML 2.5 State Machine Diagram\n(Vòng đời Trạng thái bản ghi Case & Đồng hồ SLA)"]
        G9["9. Crow's Foot 3NF ERD\n(Thiết kế Bảng CSDL, PK/FK, Tách bảng PII & Hash Chain)"]
        G10["10. UI Screen Navigation Flow\n(Luồng chuyển màn hình & Ẩn/Hiện Component theo State/Role)"]
    end

    L1 --> L2 --> L3
```

### Bảng Phân tích Chuyên sâu Từng Loại Biểu đồ:

| STT | Tên Biểu đồ & Chuẩn Quốc tế | Vị trí trong Repo của Bạn | Bản chất Kỹ thuật (Tại sao phải vẽ sơ đồ này?) | Lỗi Kinh điển Sinh viên / Junior BA hay mắc & Cách Đồ án này đã xử lý chuẩn |
| :-: | :--- | :--- | :--- | :--- |
| **1** | **Ishikawa / Fishbone Diagram** (Sơ đồ Nguyên nhân Gốc rễ) | [File 01 - Mục 2](file:///d:/Project/Trust%20&%20Dispute%20Hub/01-Discovery-and-Strategy/01-Problem-Statement-and-Business-Case.md#L30-L67) | Tách bạch **Triệu chứng** (thua chargeback 82%, xử lý 5 ngày) khỏi **Nguyên nhân gốc rễ** về mặt kiến trúc (Data Silos giữa Payment DB, Game Log và KYC DB). | *Lỗi hay gặp*: Chỉ ghi nguyên nhân chung chung ("do nhân viên làm chậm").<br>*Cách làm chuẩn*: Chia thành 6 nhánh kỹ thuật – pháp lý – quy trình cụ thể để mỗi nhánh đẻ ra 1 module giải pháp. |
| **2** | **C4 Level 1: System Context Diagram** (Sơ đồ Ngữ cảnh Hệ thống) | [File 01 - Mục 6](file:///d:/Project/Trust%20&%20Dispute%20Hub/01-Discovery-and-Strategy/01-Problem-Statement-and-Business-Case.md#L139-L185) | Đặt hệ thống **Game Trust & Dispute Hub** làm hộp trung tâm, xung quanh là **6 Actor con người** và **5 Hệ thống phần mềm bên ngoài**. | *Lỗi hay gặp*: Nhầm lẫn giữa Database nội bộ của mình và Hệ thống bên ngoài.<br>*Cách làm chuẩn*: Mỗi mũi tên nối ra Hệ thống ngoài (Google Play API, Game Server, KYC System) đều được chuyển hóa thành 1 endpoint trong file [10-API-Integration-Specification.yaml](file:///d:/Project/Trust%20&%20Dispute%20Hub/04-Data-and-Integration/10-API-Integration-Specification.yaml). |
| **3** | **Power / Interest Grid & 2D Scoring Matrix** (`quadrantChart`) | [File 02 - Mục 2](file:///d:/Project/Trust%20&%20Dispute%20Hub/01-Discovery-and-Strategy/02-Stakeholder-Analysis-and-RACI.md#L33-L57)<br>[File 05 - Mục 4](file:///d:/Project/Trust%20&%20Dispute%20Hub/02-Process-and-Rules/05-Business-Rules-Catalog.md#L86-L108) | Đánh giá tương quan giữa 2 biến số độc lập trên mặt phẳng 4 góc phần tư (Quyền lực vs. Quan tâm; hoặc Điểm Chủ sở hữu $S_{\text{own}}$ vs. Điểm Mua bán RMT $S_{\text{rmt}}$). | *Ứng dụng IT đắt giá*: Dùng ma trận 2 trục $(S_{\text{own}}, S_{\text{rmt}})$ để bắt bài trường hợp **Góc phần tư thứ 1**: Giấy tờ gốc khớp 95% nhưng hành vi bán nick RMT cũng đạt 82% $\rightarrow$ Chặn CSKH trả nhầm nick cho kẻ lừa đảo! |
| **4** | **BPMN 2.0 Swimlane Flowchart** (Sơ đồ Quy trình Nghiệp vụ Phân làn) | [File 04 (3 sơ đồ AS-IS)](file:///d:/Project/Trust%20&%20Dispute%20Hub/02-Process-and-Rules/04-AS-IS-Process-Models.md)<br>[File 08 (Sơ đồ TO-BE)](file:///d:/Project/Trust%20&%20Dispute%20Hub/02-Process-and-Rules/08-TO-BE-Process-and-Sequence-Diagrams.md#L27-L78) | Phân chia rõ **Ai làm gì ở làn nào (Swimlane)**. So sánh trực quan giữa các tác vụ thủ công `["👤 Manual Task"]` ở AS-IS và tác vụ tự động `[["⚙️ Service Task"]]` ở TO-BE. | *Lỗi hay gặp*: Vẽ flowchart không có Swimlane nên không thấy được điểm nghẽn chuyền tay giữa CSKH $\rightarrow$ Kế toán $\rightarrow$ IT Game.<br>*Cách làm chuẩn*: Tô đỏ các nút Bottleneck (`BN-*`) và tính chỉ số **PCE (Process Cycle Efficiency)** tăng từ `< 1,3%` lên `> 35%`. |
| **5** | **DMN Decision Table** (Bảng Quyết định Nghiệp vụ) | [File 05 - Mục 3.2 & 4.4](file:///d:/Project/Trust%20&%20Dispute%20Hub/02-Process-and-Rules/05-Business-Rules-Catalog.md#L64-L82) | Biểu diễn logic phức tạp nhiều biến đầu vào thành bảng ma trận có **`Hit Policy = FIRST`**, giúp Developer code thẳng thành `Rule Engine` và QA viết Test Case không sót nhánh. | *Lỗi hay gặp*: Viết quy tắc bằng văn xuôi dài dòng dẫn đến các điều kiện chồng chéo hoặc bỏ sót tổ hợp (ví dụ: chưa tiêu đồ nhưng đã refund 3 lần trong tháng). |
| **6** | **UML 2.5 Use Case Diagram** (Sơ đồ Ca sử dụng) | [File 07 - Mục 1.1](file:///d:/Project/Trust%20&%20Dispute%20Hub/03-Requirements-Specification/07-Use-Case-Diagram-and-Specifications.md#L28-L101) | Cho thấy ranh giới hệ thống (`System Boundary`), các Tác nhân (`Primary` ở bên trái, `Secondary/External Systems` ở bên phải) và mối quan hệ giữa các chức năng. | *Lỗi hay gặp*: Vẽ sai chiều mũi tên `<<include>>` và `<<extend>>`, hoặc biến Use Case thành các bước tuần tự.<br>*Cách làm chuẩn*: `Base UC --<<include>>--> Sub UC` (bắt buộc chạy như Gom bằng chứng, Ghi Audit Log); `Optional UC --<<extend>>--> Base UC` (có điều kiện như `< 16 tuổi` mới đòi OTP Giám hộ, bấm nút mới Giải mã PII). |
| **7** | **UML 2.5 Sequence Diagram** (Sơ đồ Tuần tự Kỹ thuật) | [File 08 - Mục 3.1, 3.2, 3.3](file:///d:/Project/Trust%20&%20Dispute%20Hub/02-Process-and-Rules/08-TO-BE-Process-and-Sequence-Diagrams.md#L96-L250) | Mô tả chính xác thứ tự thời gian của các bản tin `HTTP Request (->>)` và `Response (-->>)` giữa các thành phần phần mềm (`UI`, `Evidence Service`, `Rule Engine`, `Game Server`, `Google Play API`, `Audit DB`). | *Lỗi hay gặp*: Không thể hiện được lời gọi song song và giao dịch nguyên tử.<br>*Cách làm chuẩn*: Dùng khung **`par`** cho 3 lời gọi gom bằng chứng song song (`< 3s`), khung **`alt`** cho việc phải `Atomic Rollback` trừ Kim cương thành công rồi mới gọi lệnh hoàn tiền. |
| **8** | **UML 2.5 State Machine Diagram** (Sơ đồ Máy trạng thái) | [File 08 - Mục 4](file:///d:/Project/Trust%20&%20Dispute%20Hub/02-Process-and-Rules/08-TO-BE-Process-and-Sequence-Diagrams.md#L254-L320) | Định nghĩa vòng đời của một thực thể dữ liệu duy nhất (`cases.status`) từ lúc sinh ra (`NEW`) đến khi kết thúc (`CLOSED`), kèm điều kiện chuyển trạng thái (`Guard Conditions`). | *Điểm cộng lớn khi bảo vệ đồ án*: Chỉ rõ ở trạng thái nào đồng hồ SLA đang chạy (`⏱️ SLA Running`) và ở trạng thái nào đồng hồ SLA phải tạm dừng (`⏸️ SLA Paused` khi chờ OTP Giám hộ hoặc chờ người chơi bổ sung thông tin). |
| **9** | **Crow's Foot 3NF ERD** (Sơ đồ Thực thể Liên kết Cơ sở dữ liệu) | [File 09 - Mục 2](file:///d:/Project/Trust%20&%20Dispute%20Hub/04-Data-and-Integration/09-ERD-and-Data-Dictionary.md#L29-L214) | Thiết kế cấu trúc 14 bảng dữ liệu quan hệ chuẩn 3NF, khóa chính `PK`, khóa ngoại `FK` và bản số quan hệ (`1:1`, `1:N`, `1:0..N`). | *Tư duy Kiến trúc Dữ liệu*: Tách bảng `player_kyc_profiles` chứa `_masked`, `_encrypted`, `_sha256_hash`; không lưu Full PAN trong `payment_transactions` (PCI DSS v4.0.1); thiết kế bảng `account_link_edges` để lưu đồ thị lừa đảo và `audit_logs` có `prev_hash` / `record_hash`. |
| **10** | **UI Screen Navigation Flow** (Sơ đồ Luồng Điều hướng Màn hình) | [File 10 - Mục 1](file:///d:/Project/Trust%20&%20Dispute%20Hub/05-UI-UX-Wireframes/10-Wireframe-Specifications.md#L21-L65) | Kết nối logic giữa các màn hình và chỉ rõ cách giao diện thay đổi trạng thái động dựa theo dữ liệu trả về và quyền RBAC của người đăng nhập. | Được hiện thực hóa sống động 100% trong file [interactive-prototype.html](file:///d:/Project/Trust%20&%20Dispute%20Hub/05-UI-UX-Wireframes/interactive-prototype.html) (mở trực tiếp bằng mọi trình duyệt). |

---

## 3. Kiểm tra Đối chiếu Hoàn thiện & Các Bước Mở rộng Tiếp theo (What's Done & Next Steps)

### 3.1. Những gì ĐÃ HOÀN THÀNH 100% trong Workspace của bạn
Toàn bộ **12/12 hạng mục sản phẩm BA** theo yêu cầu đề bài cùng các phần mở rộng chuyên sâu cho sinh viên IT đã được tạo đầy đủ, sạch sẽ và chuẩn cấu trúc GitHub tại `d:\Project\Trust & Dispute Hub`:
- ✅ **Nhóm 1 (`01-Discovery-and-Strategy/`)**: File 01 (Business Case & ROI), File 02 (Stakeholder, RBAC & RACI), File 03 (Elicitation Plan, Mock Interviews & 22 Validated Needs).
- ✅ **Nhóm 2 (`02-Process-and-Rules/`)**: File 04 (3 Quy trình BPMN AS-IS & Bottleneck Analysis), File 05 (32 Business Rules & DMN Decision Tables), File 08 (Quy trình BPMN TO-BE, 3 Sequence Diagrams & State Machine).
- ✅ **Nhóm 3 (`03-Requirements-Specification/`)**: File 06 (35 User Stories kèm Gherkin BDD & 12 NFRs), File 07 (UML Use Case Diagram & 8 Full Use Case Specs).
- ✅ **Nhóm 4 (`04-Data-and-Integration/`)**: File 09 (ERD 14 bảng 3NF & Data Dictionary phân loại PII/PCI), File 10-API (OpenAPI 3.0.3 YAML cho Google Play Review Refund API & Webhook), thư mục `mock-data/` (`schema.sql` + 3 file CSV dữ liệu mẫu khớp 100% với kịch bản test).
- ✅ **Nhóm 5 (`05-UI-UX-Wireframes/`)**: File 10 (Đặc tả UI/UX Wireframe) và file **`interactive-prototype.html`** (chạy ngay trên trình duyệt, cho phép test trực tiếp lọc 16 số thẻ PCI DSS, test OTP Giám hộ `<16 tuổi`, xem Đồ thị Liên kết Lừa đảo, bấm giải mã PII 30s ghi Audit Log và mô phỏng đồng hồ Visa VAMP).
- ✅ **Nhóm 6 (`06-Backlog-and-Testing/`)**: File 11 (Product Backlog MoSCoW 3 Phase & Ma trận Truy vết 2 chiều RTM), File 12 (21 System Test Cases ISTQB & UAT Sign-off Checklist cho 5 phòng ban).

### 3.2. Hướng dẫn Sử dụng & Những việc bạn có thể làm tiếp theo (Optional Next Steps)

1. **Cách trải nghiệm ngay Interactive HTML Prototype**:
   - Bạn mở trực tiếp file [interactive-prototype.html](file:///d:/Project/Trust%20&%20Dispute%20Hub/05-UI-UX-Wireframes/interactive-prototype.html) bằng Chrome / Edge.
   - **Thử nghiệm 1**: Ở *Tab 1 (Cổng Người Chơi)*, đổi người chơi sang `PLY-1004 (13 tuổi - UNDER_16)` để xem hệ thống chặn đòi **OTP Người giám hộ theo Nghị định 147/2024**, hoặc gõ thử 16 số thẻ ngân hàng bất kỳ vào ô mô tả để thấy bộ lọc **PCI DSS v4.0.1** tự động che số thẻ.
   - **Thử nghiệm 2**: Chuyển sang *Tab 2 (Bàn Làm Việc 360°)*, bấm vào từng ca bên cột trái (`CASE-2026-0009` bắt bài bán nick đòi lại, `CASE-2026-0004` kháng cáo Visa Chargeback, `CASE-2026-0010` vẽ Đồ thị Liên kết 4 tài khoản lừa đảo). Hãy thử đổi quyền RBAC ở góc trên bên phải sang `CSKH Tier 1/2` rồi bấm nút `👁️ Giải mã xem PII gốc (30s)` để thấy hệ thống chặn phân quyền, sau đó đổi sang `Trust & Safety` để giải mã và qua *Tab 3* xem dòng `Immutable Audit Log` mới vừa được sinh ra!
2. **Đẩy toàn bộ Dự án lên GitHub làm Portfolio BA / System Analysis**:
   - Toàn bộ các sơ đồ trong các file `.md` đều được viết bằng cú pháp **Mermaid chuẩn của GitHub**, nên khi bạn `git init && git add . && git commit && git push` lên GitHub, GitHub sẽ tự động render toàn bộ 14 biểu đồ (Flowchart, Swimlane, Sequence, Statechart, ERD, Quadrant) thành đồ họa vector sắc nét ngay trên trang đọc tài liệu.
3. **Nếu bạn muốn phát triển thêm về mặt Lập trình (Full-stack IT Project)** trong tương lai:
   - Bạn đã có sẵn [schema.sql](file:///d:/Project/Trust%20&%20Dispute%20Hub/04-Data-and-Integration/mock-data/schema.sql), bộ dữ liệu mẫu CSV và hợp đồng API [10-API-Integration-Specification.yaml](file:///d:/Project/Trust%20&%20Dispute%20Hub/04-Data-and-Integration/10-API-Integration-Specification.yaml). Bạn có thể dễ dàng dựng một Backend thật bằng **Spring Boot / NestJS / FastAPI** kết nối PostgreSQL để biến nguyên mẫu này thành một đồ án tốt nghiệp Kỹ thuật Phần mềm + BA hoàn chỉnh!
