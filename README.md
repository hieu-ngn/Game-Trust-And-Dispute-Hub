# 🛡️ Game Trust & Dispute Hub — Hồ sơ Phân tích Nghiệp vụ Phần mềm (IT BA Portfolio)

> **Dự án**: Hệ thống Quản lý Tập trung Tranh chấp Thanh toán, Khôi phục Tài khoản & Điều tra Lừa đảo cho Nhà phát hành Game tại Việt Nam  
> **Chuẩn áp dụng**: IIBA BABOK® v3 · OMG BPMN™ 2.0.2 · OMG UML® 2.5 · OpenAPI 3.0.3 · PCI DSS v4.0.1  
> **Đơn vị giả định (Baseline Profile)**: **VinaPlay Studio** (Nhà phát hành game di động quy mô vừa tại Việt Nam — 3 tựa game chủ lực, 1,2 triệu MAU, 85.000 giao dịch IAP/tháng)  
> **Cập nhật lần cuối**: 26/11/2026

---

## 1. Tổng quan Dự án (Executive Summary)

**Game Trust & Dispute Hub** là nền tảng nội bộ kết hợp cổng tự phục vụ (Self-Service Portal) dành cho người chơi, được thiết kế nhằm giải quyết 3 bài toán sống còn đang bị xử lý rời rạc tại các studio/nhà phát hành game Việt Nam trong bối cảnh năm 2026:

1. **Hoàn tiền & Tranh chấp thanh toán (Refund & Chargeback Management)**:
   - Thích ứng với chính sách mới của **Google Play (sau 03/08/2026)** khi nhà phát triển phải gánh toàn bộ giá trị đơn hàng (trừ phí dịch vụ Google) cộng phí phạt chargeback ngân hàng, đồng thời tận dụng **Google Play Review Refund API** để cung cấp bằng chứng tiêu thụ vật phẩm theo thời gian thực.
   - Giám sát và giữ tỷ lệ gian lận + tranh chấp dưới ngưỡng **Visa VAMP 1,5% tại khu vực APAC (từ 01/04/2026)**.
2. **Khôi phục & Chứng minh Chủ sở hữu Tài khoản (Account Recovery & Ownership Verification)**:
   - Giải quyết xung đột giữa tốc độ hỗ trợ người chơi bị hack và rủi ro **"Chủ cũ bán tài khoản rồi báo hack để đòi lại"** (Account Recall Scam / RMT Dispute).
   - Tận dụng dữ liệu định danh bắt buộc theo **Nghị định 147/2024/NĐ-CP** (Họ tên, Ngày sinh, SĐT xác thực) và thiết kế luồng phê duyệt riêng cho **người chơi dưới 16 tuổi** thông qua Cha mẹ/Người giám hộ.
3. **Báo cáo Lừa đảo & Điều tra Tín nhiệm (Scam Investigation & Trust/Safety Link Analysis)**:
   - Phát hiện các mạng lưới lừa đảo tầng xã hội (Phishing, giả mạo Admin, lừa bán tài khoản/vật phẩm ảo) thông qua phân tích liên kết thiết bị, IP và luồng dịch chuyển tài sản trong game (Account Link Graph).
   - Đảm bảo tuân thủ tuyệt đối **Luật Bảo vệ dữ liệu cá nhân số 91/2025/QH15**, **Nghị định 356/2025/NĐ-CP** và tiêu chuẩn bảo mật thẻ **PCI DSS v4.0.1**.

---

## 2. Kiến trúc Hồ sơ Dự án BA (Repository Map)

Bộ hồ sơ được tổ chức theo đúng tiến trình phát triển phần mềm thực tế từ Khảo sát Chiến lược $\rightarrow$ Quy trình & Quy tắc $\rightarrow$ Đặc tả Kỹ thuật $\rightarrow$ Kiến trúc Dữ liệu & API $\rightarrow$ Thiết kế UI/UX $\rightarrow$ Kiểm thử Nghiệm thu:

```mermaid
flowchart LR
    subgraph P1["01. Khởi tạo & Chiến lược"]
        D1["01. Problem Statement\n& Business Case"]
        D2["02. Stakeholder Analysis\n& RACI Matrix"]
        D3["03. Elicitation Plan\n& Interview Notes"]
    end

    subgraph P2["02. Quy trình & Quy tắc"]
        D4["04. AS-IS Process Models\n(BPMN Swimlanes)"]
        D5["05. Business Rules Catalog\n(Decision Tables)"]
        D8["08. TO-BE Process &\nSequence Diagrams"]
    end

    subgraph P3["03. Đặc tả Yêu cầu (SRS)"]
        D6["06. Functional (User Stories)\n& Non-Functional Req"]
        D7["07. Use Case Diagrams\n& Full Specifications"]
    end

    subgraph P4["04. Dữ liệu & Tích hợp"]
        D9["09. ERD (3NF) &\nData Dictionary"]
        API["10-API. OpenAPI 3.0 YAML\n(Google Play & Gateway)"]
        MOCK["Mock Data (SQL + CSV)"]
    end

    subgraph P5["05. Giao diện UI/UX"]
        D10["10. Wireframe Specs &\nInteractive HTML Prototype"]
    end

    subgraph P6["06. Backlog & Kiểm thử"]
        D11["11. Product Backlog (MoSCoW)\n& Traceability Matrix (RTM)"]
        D12["12. System Test Cases\n& UAT Checklist"]
    end

    D1 --> D2 --> D3 --> D4 --> D5
    D5 --> D6 & D7 & D8
    D6 & D7 & D8 --> D9 & API & D10
    D9 --> MOCK
    D6 & D9 & D10 --> D11 --> D12
```

---

## 3. Danh mục 12 Sản phẩm BA (Deliverables Index)

| STT | Hạng mục BA (Deliverable) | Đường dẫn Tài liệu / File | Chuẩn & Kỹ thuật BA/IT sử dụng | Trạng thái |
| :-: | :--- | :--- | :--- | :-: |
| **00** | **Đề bài & Bối cảnh gốc** | [Bối cảnh đề tài Game Trust & Dispute Hub.md](file:///d:/Project/Trust%20&%20Dispute%20Hub/Bối%20cảnh%20đề%20tài%20Game%20Trust%20&%20Dispute%20Hub.md) | Market & Regulatory Research | ✅ Hoàn thành |
| **01** | **Problem Statement & Business Case** | [01-Problem-Statement-and-Business-Case.md](file:///d:/Project/Trust%20&%20Dispute%20Hub/01-Discovery-and-Strategy/01-Problem-Statement-and-Business-Case.md) | Ishikawa (Fishbone), ROI/NPV Financial Model, SMART KPIs | ✅ Hoàn thành |
| **02** | **Stakeholder Analysis & RACI Matrix** | [02-Stakeholder-Analysis-and-RACI.md](file:///d:/Project/Trust%20&%20Dispute%20Hub/01-Discovery-and-Strategy/02-Stakeholder-Analysis-and-RACI.md) | Power-Interest Grid, Conflict Matrix, RACI Matrix | ✅ Hoàn thành |
| **03** | **Elicitation Plan, Interview Notes & Needs** | [03-Elicitation-Plan-and-Interview-Notes.md](file:///d:/Project/Trust%20&%20Dispute%20Hub/01-Discovery-and-Strategy/03-Elicitation-Plan-and-Interview-Notes.md) | Semi-structured Interviews, Assumption Validation, Needs ID | ✅ Hoàn thành |
| **04** | **Quy trình AS-IS (3 Luồng cốt lõi)** | [04-AS-IS-Process-Models.md](file:///d:/Project/Trust%20&%20Dispute%20Hub/02-Process-and-Rules/04-AS-IS-Process-Models.md) | BPMN 2.0 Swimlanes, Cycle Time & Bottleneck Analysis | ✅ Hoàn thành |
| **05** | **Danh mục Quy tắc Nghiệp vụ (Business Rules)** | [05-Business-Rules-Catalog.md](file:///d:/Project/Trust%20&%20Dispute%20Hub/02-Process-and-Rules/05-Business-Rules-Catalog.md) | Decision Tables, Risk Scoring Formula, State Rules | ✅ Hoàn thành |
| **06** | **Yêu cầu Chức năng (User Stories) & Phi chức năng** | [06-Functional-and-NonFunctional-Requirements.md](file:///d:/Project/Trust%20&%20Dispute%20Hub/03-Requirements-Specification/06-Functional-and-NonFunctional-Requirements.md) | INVEST User Stories, Gherkin BDD (`Given/When/Then`), FURPS+ NFRs | ✅ Hoàn thành |
| **07** | **Use Case Diagram & Đặc tả Use Case** | [07-Use-Case-Diagram-and-Specifications.md](file:///d:/Project/Trust%20&%20Dispute%20Hub/03-Requirements-Specification/07-Use-Case-Diagram-and-Specifications.md) | UML 2.5 Use Case Model, Pre/Post-conditions, Exception Flows | ✅ Hoàn thành |
| **08** | **Quy trình TO-BE & Sequence/Activity Diagrams** | [08-TO-BE-Process-and-Sequence-Diagrams.md](file:///d:/Project/Trust%20&%20Dispute%20Hub/02-Process-and-Rules/08-TO-BE-Process-and-Sequence-Diagrams.md) | TO-BE BPMN, UML Sequence Diagram (API/DB/Engine calls), Statechart | ✅ Hoàn thành |
| **09** | **ERD, Data Dictionary, OpenAPI & Mock Data** | [09-ERD-and-Data-Dictionary.md](file:///d:/Project/Trust%20&%20Dispute%20Hub/04-Data-and-Integration/09-ERD-and-Data-Dictionary.md)<br>[10-API-Integration-Specification.yaml](file:///d:/Project/Trust%20&%20Dispute%20Hub/04-Data-and-Integration/10-API-Integration-Specification.yaml)<br>[schema.sql](file:///d:/Project/Trust%20&%20Dispute%20Hub/04-Data-and-Integration/mock-data/schema.sql) | Crow's Foot 3NF ERD, PII/PCI Classification, OpenAPI 3.0, SQL/CSV | ✅ Hoàn thành |
| **10** | **Wireframe Specs & Interactive HTML Prototype** | [10-Wireframe-Specifications.md](file:///d:/Project/Trust%20&%20Dispute%20Hub/05-UI-UX-Wireframes/10-Wireframe-Specifications.md)<br>[interactive-prototype.html](file:///d:/Project/Trust%20&%20Dispute%20Hub/05-UI-UX-Wireframes/interactive-prototype.html) | UI/UX State Specs, RBAC Masking UI, Standalone HTML/JS App | ✅ Hoàn thành |
| **11** | **Product Backlog (MoSCoW) & Ma trận Truy vết (RTM)** | [11-Product-Backlog-and-RTM.md](file:///d:/Project/Trust%20&%20Dispute%20Hub/06-Backlog-and-Testing/11-Product-Backlog-and-RTM.md) | MoSCoW Prioritization, End-to-End Bidirectional RTM | ✅ Hoàn thành |
| **12** | **Test Cases & Danh sách Kiểm tra UAT** | [12-Test-Cases-and-UAT-Checklist.md](file:///d:/Project/Trust%20&%20Dispute%20Hub/06-Backlog-and-Testing/12-Test-Cases-and-UAT-Checklist.md) | Boundary Value Analysis, Equivalence Partitioning, Department UAT | ✅ Hoàn thành |
| **13** | **Báo cáo Tổng kết Đồ án & Cẩm nang 10 Loại Biểu đồ** | [13-BA-Project-Summary-and-Diagram-Guide.md](file:///d:/Project/Trust%20&%20Dispute%20Hub/13-BA-Project-Summary-and-Diagram-Guide.md) | Master Executive Report & BA/IT Diagramming Handbook | ✅ Hoàn thành |
