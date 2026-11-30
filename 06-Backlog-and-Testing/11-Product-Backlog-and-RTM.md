# 11. Product Backlog (MoSCoW) & Requirements Traceability Matrix (RTM — Ma trận Truy vết Yêu cầu)

> **Mã tài liệu**: `BA-GTDH-11`  
> **Phiên bản**: `1.0`  
> **Giai đoạn BABOK**: Requirements Life Cycle Management (Prioritize & Trace Requirements)  
> **Chuẩn áp dụng**: MoSCoW Prioritization · Agile Release Roadmap · Bidirectional Requirements Traceability Matrix (RTM)  
> **Mục đích**: Sắp xếp thứ tự ưu tiên 35 User Stories vào **3 Giai đoạn Phát hành (Release Roadmap)** và thiết lập **Ma trận Truy vết Yêu cầu 2 chiều (Bidirectional RTM)** nối khép kín từ `Mục tiêu Kinh doanh (BO)` $\leftrightarrow$ `Nhu cầu Stakeholder (NEED)` $\leftrightarrow$ `Quy tắc Nghiệp vụ (BR)` $\leftrightarrow$ `User Story (US) & Use Case (UC)` $\leftrightarrow$ `Bảng Dữ liệu (ERD) & API` $\leftrightarrow$ `Màn hình Giao diện (UI)` $\leftrightarrow$ `Kịch bản Kiểm thử (TC)`.

---

## 1. Lộ trình Phát hành & Ưu tiên Product Backlog theo MoSCoW (Release Roadmap)

### 💡 Góc học tập BA & IT: Cách chia Phase (MVP vs. Phase 2/3) trong Dự án Thực tế
Nếu đưa cả 35 User Stories vào làm cùng một lúc, dự án sẽ kéo dài 6 tháng và không kịp cứu nguy cho mốc **01/04/2026 (Visa VAMP 1,5%)** và **03/08/2026 (Google Play Chargeback)**. Một IT BA giỏi sẽ chia Backlog theo nguyên tắc **Risk-First & Value-First**:
- **Phase 1 — MVP Core & Regulatory Compliance (Tháng 1–2 — `MUST HAVE`)**: Giải quyết ngay các yêu cầu bắt buộc của pháp luật (**Nghị định 147/2024 `<16 tuổi`**, **Luật BVDLCN 91/2025 `Masked PII & Audit Log`**, **PCI DSS v4.0.1**), nối **Google Play Review Refund API** và tự động gom bằng chứng 360° để chặn thua Chargeback.
- **Phase 2 — Smart Automation & RMT/Scam Defense (Tháng 3 — `SHOULD HAVE`)**: Đưa vào vận hành **Auto-Quarantine 24h (`< 10s`)**, **Đồ thị Liên kết 2 bậc (`Account Link Graph`)**, trừ âm Kim cương khi thua Chargeback (`Clawback`) và chấm điểm kép bắt bài **"Chủ cũ bán nick đòi lại"**.
- **Phase 3 — Dynamic Governance & Advanced Analytics (Tháng 4 — `COULD HAVE`)**: Giao diện tự cấu hình nóng tham số Rule Engine không cần sửa code và gói xuất hồ sơ điều tra hình sự tự động.

```mermaid
flowchart LR
    subgraph MVP["PHASE 1: MVP & TUÂN THỦ (Tháng 1 - 2)\n[23 Must-Have Stories · ~110 Story Points]"]
        M1["• Cổng Tiếp nhận + OTP Giám hộ <16t (NĐ 147)\n• Che PII mặc định + Immutable Audit Log (Luật BVDLCN)\n• Lọc 16 số thẻ PAN (PCI DSS v4.0.1)\n• Auto-Evidence (<3s) + Google Play Review Refund API\n• Bàn làm việc 360° + Đồng hồ Visa VAMP"]
    end

    subgraph P2["PHASE 2: TỰ ĐỘNG HÓA & ĐỒ THỊ (Tháng 3)\n[9 Should-Have Stories · ~52 Story Points]"]
        M2["• Auto-Quarantine 24h (<10s) chống tẩu tán đồ\n• Đồ thị Liên kết Lừa đảo 2 bậc (Link Graph)\n• Khóa cụm (Cluster Ban) & Hoàn trả vật phẩm\n• Trừ âm Kim cương khi thua Chargeback (Clawback)\n• CronJob xóa ảnh CCCD sau 180 ngày (NĐ 356/2025)"]
    end

    subgraph P3["PHASE 3: TỐI ƯU QUẢN TRỊ (Tháng 4)\n[3 Could-Have Stories · ~18 Story Points]"]
        M3["• UI Cấu hình nóng tham số Rule Engine (Hot-reload)\n• Trích xuất hồ sơ Pháp lý/Công an 1-Click\n• Cảnh báo xu hướng gian lận nâng cao"]
    end

    MVP --> P2 --> P3
```

### 1.1. Bảng Tổng hợp Phân bổ MoSCoW Backlog

| Phân nhóm MoSCoW | Số lượng User Stories | Tỷ trọng Effort (Story Points) | Danh sách Mã User Story (`US-*`) | Lý do Xếp hạng Ưu tiên |
| :--- | :---: | :---: | :--- | :--- |
| **M — Must Have** (Bắt buộc có ở MVP Go-live) | **24 US** | `110 SP (61%)` | `US-01`..`US-09`, `US-11`..`US-17`, `US-19`, `US-20`, `US-22`, `US-24`..`US-26`, `US-28`, `US-29`, `US-31`..`US-34` | Nếu thiếu bất kỳ tính năng nào trong nhóm này, hệ thống hoặc sẽ **vi phạm pháp luật** (NĐ 147, Luật BVDLCN 91/2025, PCI DSS), hoặc **không giải quyết được bài toán cốt lõi** (Google Play Chargeback & Visa VAMP). |
| **S — Should Have** (Quan trọng cao - Phase 2) | **8 US** | `52 SP (29%)` | `US-10`, `US-18`, `US-21`, `US-23`, `US-27`, `US-35` | Gia tăng mạnh tỷ lệ tự động hóa (Auto-Quarantine `< 10s`, Clawback nợ cước, tự động xóa ảnh CCCD quá 180 ngày); ở Phase 1 có thể tạm chạy bán tự động qua nút bấm của chuyên viên. |
| **C — Could Have** (Nên có nếu đủ nguồn lực - Phase 3) | **3 US** | `18 SP (10%)` | `US-14 (Báo cáo Công an)`, `US-30 (UI Config Rule)` | Tăng sự tiện lợi cho Quản lý vận hành (ở Phase 1 có thể thay đổi tham số trực tiếp trong bảng `system_rule_configs` qua script DBA). |
| **W — Won't Have** (Không làm trong phạm vi dự án) | **Ngoại phạm vi** | `0 SP (0%)` | *Sàn trung gian mua bán tài khoản RMT; Hệ thống Anti-Cheat trong trận đấu; Lưu số thẻ Full PAN; Chatbot AI tư vấn gameplay.* | Đã khóa chặt trong ranh giới **Out-of-Scope** (Tài liệu số 01) để chống phình to phạm vi (`RSK-05`) và tránh rủi ro pháp lý Nghị định 147/2024. |

---

## 2. Ma trận Truy vết Yêu cầu 2 Chiều (Bidirectional Requirements Traceability Matrix — RTM)

### 💡 Góc học tập BA & IT: Tại sao Ma trận Truy vết (RTM) là "Xương sống" của một Đồ án BA Xuất sắc?
Trong kiểm toán phần mềm, một Ma trận RTM chuẩn phải trả lời được 2 chiều:
1. **Truy vết Thuận (Forward Traceability — Từ Kinh doanh xuống Kỹ thuật)**: *Mỗi mục tiêu kinh doanh (`BO-*`) và nỗi đau của Stakeholder (`NEED-*`) đã được hiện thực hóa bằng Quy tắc (`BR-*`), User Story (`US-*`), Bảng dữ liệu (`ERD`), API và Test Case (`TC-*`) nào chưa? Có yêu cầu nào bị bỏ quên không?*
2. **Truy vết Ngược (Backward Traceability — Từ Kỹ thuật ngược lên Kinh doanh)**: *Tại sao lập trình viên phải tốn công code bảng `guardian_consents` hay nút `Unmask PII 30s`? Nó phục vụ User Story nào, Quy tắc pháp lý nào và Mục tiêu kinh doanh nào? (Chống Gold-Plating — tức là code những tính năng thừa không ai cần).*

| Mã Truy vết | Mục tiêu Kinh doanh (`BO-*`) | Nhu cầu Stakeholder (`NEED-*`) | Quy tắc Nghiệp vụ & Bảng Quyết định (`BR-*` / `DT-*`) | User Story (`US-*`) & Use Case (`UC-*`) | Bảng Dữ liệu (`ERD`) & Endpoint (`OpenAPI`) | Màn hình Giao diện (`UI Wireframe`) | Kịch bản Kiểm thử & UAT (`TC-*`) |
| :---: | :---: | :---: | :---: | :---: | :--- | :---: | :---: |
| **`RTM-01`** | `BO-01` (Giảm MTTR) | `NEED-01` (Form động, 1-click chọn mã đơn) | `BR-INT-01` (Regex GPA/VPAY & Kiểm tra đơn 90 ngày) | `US-01`, `US-02` · `UC-01` | `payment_transactions`, `cases` · `POST /cases` | `SCR-01` (`UI-01.1`, `UI-01.3`) | `TC-INT-01`, `TC-INT-02` |
| **`RTM-02`** | `BO-05` (Tuân thủ NĐ 147/2024) | `NEED-03` (Xác thực Giám hộ cho trẻ `< 16 tuổi`) | `BR-REC-03` (Khóa luồng nếu `< 16 tuổi` thiếu OTP Giám hộ) | `US-03` · `UC-01`, `UC-01A` | `player_kyc_profiles`, `guardian_consents`, `cases` | `SCR-01` (`UI-01.2`), `SCR-02` | `TC-CMP-01`, `TC-CMP-02` |
| **`RTM-03`** | `BO-05` (Luật BVDLCN 91/2025 & PCI DSS) | `NEED-18`, `NEED-20` (Consent & Không lưu Full PAN) | `BR-CMP-01` (Explicit Consent), `BR-CMP-04` (Luhn 16-digit Redaction) | `US-04`, `US-34` · `UC-01` | `cases.consent_timestamp`, `payment_transactions.masked_pan` | `SCR-01` (`UI-01.6`, `UI-01.7`) | `TC-CMP-03`, `TC-CMP-04` |
| **`RTM-04`** | `BO-01` (Chống ngập hàng đợi) | `NEED-04` (Quản lý ca & SLA) | `BR-INT-02` (Dedup 72h), `BR-INT-03` (Rate Limit 5 ca/h), `BR-INT-04` (VIP Routing) | `US-05`..`US-10` · `UC-01`, `UC-02` | `cases` (`sla_due_at`, `priority`, `assigned_queue`) | `SCR-02` (Cột 1: Smart SLA Queue) | `TC-INT-03`, `TC-SLA-01` |
| **`RTM-05`** | `BO-01`, `BO-02` (Gom bằng chứng `< 3s`) | `NEED-05` (Auto-Evidence 360°) | `BR-REF-01` (Inventory Lock), `BR-REF-02` (Tính tỷ lệ tiêu thụ $CR\%$), `NFR-01` | `US-11`..`US-13` · `UC-02` | `case_evidences`, `in_game_deliveries` · `POST /game-server/inventory/inspect-and-lock` | `SCR-02` (Cột 2: Auto-Evidence Timeline) | `TC-REF-01`, `TC-NFR-01` |
| **`RTM-06`** | `BO-01`, `BO-04` (Tự động hóa 65% ca Hoàn tiền) | `NEED-06` (Hoàn tiền tự động & Thu hồi đồ) | `BR-REF-04` (Atomic Rollback Guard), `DT-REF-01` (`R1`, `R2`, `R3`, `R4`, `R6`) | `US-16` · `UC-03` | `in_game_deliveries`, `payment_transactions` | `SCR-01` (`UI-01.8`), `SCR-02` (Cột 3) | `TC-REF-02`, `TC-REF-03`, `TC-REF-04` |
| **`RTM-07`** | `BO-02` (Thắng Chargeback Google Play sau 03/08/2026) | `NEED-07`, `NEED-08` (Đồng bộ Review Refund API & Evidence Pack) | `BR-REF-03` (Sync Google Play API), `BR-REF-05` (Auto-Representment), `DT-REF-01 (R5)` | `US-15`, `US-17` · `UC-03`, `UC-04` | `chargeback_disputes`, `in_game_deliveries` · `POST /integrations/google-play/orders/{id}:reviewRefund` | `SCR-02` (Nút Xuất Gói Kháng Cáo) | `TC-REF-05`, `TC-REF-06` |
| **`RTM-08`** | `BO-02` (Chống quỵt tiền nạp Gacha) | `NEED-09` (Khấu trừ nợ Chargeback) | `BR-REF-06` (Trừ âm Kim cương & Khóa tài khoản nợ Chargeback) | `US-18` · `UC-04` | `players.diamond_balance`, `chargeback_disputes.clawback_executed` | `SCR-02` (Trạng thái `SUSPENDED_DEBT`) | `TC-REF-07` |
| **`RTM-09`** | `BO-03`, `BO-04` (Khôi phục đúng chủ, bắt bài bán nick RMT) | `NEED-10`, `NEED-11`, `NEED-15` (Điểm kép $S_{\text{own}}$ vs. $S_{\text{rmt}}$) | `BR-REC-01` ($S_{\text{own}}$), `BR-REC-02` ($S_{\text{rmt}}$), `DT-REC-01` (`RC1`..`RC6`) | `US-14`, `US-19`, `US-20` · `UC-05` | `account_recovery_claims`, `player_kyc_profiles`, `player_devices_ips` | `SCR-02` (Khối KYC Badges & Rule Copilot) | `TC-REC-01`, `TC-REC-02`, `TC-REC-03` |
| **`RTM-10`** | `BO-01`, `BO-03` (Chặn tẩu tán đồ lừa đảo trong 10 giây) | `NEED-12`, `NEED-13`, `NEED-14` (Auto-Quarantine & Link Graph) | `BR-SCM-01` (Auto-Quarantine 24h), `BR-SCM-02` (2-Hop Link Graph), `BR-SCM-03`, `BR-SCM-04`, `NFR-02` | `US-21`..`US-24` · `UC-06` | `scam_reports`, `account_link_edges` · `POST /game-server/sanctions/quarantine-and-clawback` | `SCR-02` (Khối 3: Đồ thị Liên kết Lừa đảo) | `TC-SCM-01`, `TC-SCM-02`, `TC-SCM-03` |
| **`RTM-11`** | `BO-02` (Giữ tỷ lệ Visa VAMP `< 0,65%`, dưới trần `1,5%`) | `NEED-16`, `NEED-17`, `NEED-22` (Dashboard KPI & Cảnh báo VAMP) | `BR-SLA-03` (Cảnh báo Vàng `0,8%` $\rightarrow$ Proactive Refund; Đỏ `1,0%` $\rightarrow$ 3DS2) | `US-28`..`US-30` · `UC-07` | `payment_transactions.is_cnp_card_txn`, `chargeback_disputes` · `POST /webhooks/payment-disputes` | `SCR-03` (Đồng hồ Visa VAMP & KPI Cards) | `TC-VMP-01`, `TC-VMP-02` |
| **`RTM-12`** | `BO-05` (Kiểm toán Luật BVDLCN 91/2025 & NĐ 356/2025) | `NEED-18`, `NEED-19`, `NEED-21` (Masked PII, Unmask 30s, Xóa ảnh 180 ngày) | `BR-CMP-02` (Default Masking), `BR-CMP-03` (Unmask Audit), `BR-CMP-05` (180d Retention), `NFR-07` | `US-31`..`US-33`, `US-35` · `UC-08`, `UC-08A` | `audit_logs` (`prev_hash`, `record_hash`), `account_recovery_claims.id_attachment_purge_date` · `POST /compliance/pii/unmask` | `SCR-02` (Modal Giải mã 30s), `SCR-03` (Bảng Audit Log) | `TC-CMP-05`, `TC-CMP-06`, `TC-CMP-07` |
