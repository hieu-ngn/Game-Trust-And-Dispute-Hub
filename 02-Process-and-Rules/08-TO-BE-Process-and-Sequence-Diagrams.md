# 08. TO-BE Process Models, Sequence Diagrams & State Machine (Quy trình TO-BE, Sơ đồ Tuần tự & Máy trạng thái)

> **Mã tài liệu**: `BA-GTDH-08`  
> **Phiên bản**: `1.0`  
> **Giai đoạn BABOK**: Solution Design & Technical Architecture Modeling  
> **Chuẩn ký hiệu**: OMG BPMN™ 2.0.2 · OMG UML® 2.5 Sequence Diagram & State Machine Diagram  
> **Mục đích**: Thiết kế quy trình tương lai (TO-BE) sau khi có **Game Trust & Dispute Hub**, đồng thời đi sâu vào kiến trúc phần mềm thông qua **3 Sơ đồ Tuần tự (UML Sequence Diagrams)** và **1 Sơ đồ Máy trạng thái (UML Statechart)** để đội ngũ Backend/Frontend/QA hiểu chính xác từng lời gọi API, bất đồng bộ và chuyển đổi trạng thái trong Database.

---

## 1. Hướng dẫn Phân biệt BPMN Process, UML Sequence & State Machine (Góc học tập BA & IT)

Nhiều sinh viên IT và Junior BA thường nhầm lẫn giữa 3 loại sơ đồ hành vi này. Dưới đây là quy tắc vàng để dùng đúng từng loại:

| Loại Sơ đồ | Câu hỏi Trọng tâm mà Sơ đồ trả lời | Đối tượng Đọc Chính | Mức độ Trừu tượng (Level of Detail) |
| :--- | :--- | :--- | :--- |
| **1. BPMN 2.0 Swimlane Flowchart** (Quy trình Nghiệp vụ TO-BE) | *"Công việc đi từ phòng ban nào sang hệ thống nào, ở đâu tự động hóa, ở đâu cần con người duyệt, và tiết kiệm được bao nhiêu giờ chờ đợi?"* | Khách hàng, Quản lý vận hành, Trưởng phòng CSKH/Kế toán/T&S, BA. | **Mức Nghiệp vụ (Business Process Level)** — Nhìn thấy sự phối hợp giữa Con người và Hệ thống. |
| **2. UML Sequence Diagram** (Sơ đồ Tuần tự Kỹ thuật) | *"Khi sự kiện xảy ra, dịch vụ A gọi REST API nào của dịch vụ B theo thứ tự thời gian từ trên xuống dưới, truyền payload gì, xử lý `alt` (if/else) hay `par` (song song) thế nào?"* | Backend Dev, Frontend Dev, Solution Architect, QA Automation. | **Mức Thiết kế Kỹ thuật (System Interaction / API Level)** — Nhìn thấy các `HTTP POST/GET`, `Webhook`, `DB Transaction`. |
| **3. UML State Machine Diagram** (Sơ đồ Chuyển trạng thái) | *"Một bản ghi Ca khiếu nại (`cases.status`) trong Database có thể mang những giá trị `ENUM` nào, và sự kiện nào được phép chuyển nó từ trạng thái A sang trạng thái B?"* | Backend Dev (viết State Guard), QA (test chuyển trạng thái hợp lệ/bất hợp lệ). | **Mức Vòng đời Thực thể (Entity Lifecycle Level)** — Tập trung vào 1 đối tượng dữ liệu duy nhất. |

---

## 2. Quy trình Nghiệp vụ Tương lai (TO-BE BPMN 2.0 Swimlane Models)

### 2.1. Sơ đồ BPMN TO-BE Tổng thể: Kiến trúc 1 Hub – 3 Module – Tự động Gom Bằng chứng

So với quy trình AS-IS (mất 3–5 ngày vì con người phải mở 4 tab tra cứu và nhắn Slack xin log IT), quy trình TO-BE đưa toàn bộ khâu tiếp nhận, kiểm tra tuổi `< 16` (NĐ 147), khóa tạm túi đồ, gom bằng chứng từ 3 nguồn và chấm điểm rủi ro về cho **Hệ thống Hub xử lý tự động trong `< 3 giây`**:

```mermaid
flowchart TB
    subgraph Lane_P["LÀN 1: NGƯỜI CHƠI / NGƯỜI GIÁM HỘ & ĐỐI TÁC STORE"]
        ST_TB(["🟢 Bắt đầu:\nNgười chơi gửi Form thông minh\nhoặc Webhook Chargeback bắn về"])
        GRD_OTP["👤 Người giám hộ nhập mã OTP\n(Chỉ áp dụng khi tài khoản < 16 tuổi)"]
        P_TRACK["👤 Theo dõi tiến độ thời gian thực\ntrên Case Tracker & Nhận thông báo"]
    end

    subgraph Lane_Hub["LÀN 2: GAME TRUST & DISPUTE HUB (AUTOMATED CORE ENGINE - < 3 GIÂY)"]
        HUB_VAL[["⚙️ 1. Kiểm tra Mã đơn, Dedup 72h,\nConsent Luật BVDLCN & Che số thẻ PAN"]]
        HUB_AGE{"❓ Tuổi < 16\n(KYC NĐ 147)?"}
        HUB_COLLECT[["⚙️ 2. Auto-Evidence Collector (Parallel <3s):\nLấy Log Nạp + Log Tiêu đồ + KYC + Device/IP\n+ Khóa tạm túi đồ (Inventory Lock)"]]
        HUB_RULE[["⚙️ 3. Rule & Risk Engine:\nChấm điểm CR%, Ownership vs. RMT Score,\nScam Link Graph & Tính SLA"]]
        HUB_ROUTE{"❓ Quyết định Phân luồng\n(Decision Tables)?"}
        HUB_AUTO_EXEC[["⚙️ Thực thi Tự động (< 5 phút):\n- Rollback đồ & Hoàn tiền tự động (R1/R3)\n- Từ chối & Đẩy Google Play Review Refund API (R5)\n- Auto-Quarantine 24h tài khoản lừa đảo (< 10s)"]]
        HUB_AUDIT[("🔒 Immutable Audit Log DB\n(Hash Chain SHA-256)")]
    end

    subgraph Lane_Spec["LÀN 3: BÀN LÀM VIỆC 360° CỦA CHUYÊN VIÊN (CSKH / KẾ TOÁN / TRUST & SAFETY)"]
        WS_CS["👤 CSKH Tier 2 (Ca Chuẩn / VIP):\nXem Badge khớp KYC (Masked PII) &\nDuyệt khôi phục nhanh RC2 (< 12h)"]
        WS_FIN["👤 Kế toán Đối soát (Ca Chargeback):\n1-Click xuất & nộp Representment Pack\nGiám sát đồng hồ Visa VAMP (< 0,65%)"]
        WS_TS["👤 Trust & Safety (Ca Scam & RMT Recall):\nXem Đồ thị Link Graph, Bắt bài chủ cũ bán nick\nKhóa cụm (Cluster Ban) & Thu hồi tài sản"]
    end

    %% Luồng kết nối
    ST_TB --> HUB_VAL --> HUB_AGE
    HUB_AGE -- "Dưới 16 tuổi (BR-REC-03)" --> GRD_OTP --> HUB_COLLECT
    HUB_AGE -- ">= 16 tuổi" --> HUB_COLLECT
    HUB_COLLECT --> HUB_RULE --> HUB_ROUTE

    HUB_ROUTE -- "65% Ca Rõ ràng:\nAUTO_APPROVE / AUTO_REJECT" --> HUB_AUTO_EXEC
    HUB_ROUTE -- "Ca Khôi phục chuẩn (RC2)\nHoàn tiền vừa (R4)" --> WS_CS
    HUB_ROUTE -- "Ca Kháng cáo Chargeback\nNgoại lệ Giám hộ (R6)" --> WS_FIN
    HUB_ROUTE -- "Ca Lừa đảo (Quarantined)\nBán nick đòi lại (RC3)" --> WS_TS

    HUB_AUTO_EXEC & WS_CS & WS_FIN & WS_TS --> HUB_AUDIT
    HUB_AUTO_EXEC & WS_CS & WS_FIN & WS_TS --> P_TRACK

    style HUB_COLLECT fill:#dcfce7,stroke:#16a34a,stroke-width:2px
    style HUB_RULE fill:#dcfce7,stroke:#16a34a,stroke-width:2px
    style HUB_AUTO_EXEC fill:#dcfce7,stroke:#16a34a,stroke-width:2px
    style HUB_AUDIT fill:#e0f2fe,stroke:#0284c7,stroke-width:2px
```

### 2.2. Bảng So sánh Hiệu suất Quy trình AS-IS vs. TO-BE

| Chỉ số Đo lường Quy trình | Quy trình AS-IS (Thủ công rời rạc) | Quy trình TO-BE (Game Trust & Dispute Hub) | Mức Cải thiện |
| :--- | :---: | :---: | :---: |
| **Thời gian gom bằng chứng 1 ca** | 45 – 90 phút (chờ IT 24–72h) | **`< 3 giây` (Tự động 100% qua API)** | Nhanh hơn **> 900 lần** |
| **Thời gian giải quyết Hoàn tiền (MTTR)** | 72 giờ | **`< 5 phút` (65% ca Auto) / `< 12 giờ` (Ca thẩm định)** | Giảm **83% – 99%** thời gian |
| **Thời gian phản ứng khóa chặn Lừa đảo** | 18 – 36 giờ (vật phẩm đã mất sạch) | **`< 10 giây` (Auto-Quarantine 24h)** | Giữ lại được **> 80% tài sản** |
| **Tỷ lệ thắng kháng cáo Chargeback** | 18% | **`>= 65%` (nhờ Review Refund API & Evidence Pack)** | Tăng **+47 điểm %** |
| **Hiệu suất chu trình ($\text{PCE} = T_{\text{touch}} / T_{\text{cycle}}$)** | `< 1,3%` | **`> 35%` (và `100%` với luồng tự động)** | Tăng **> 27 lần** |

---

## 3. Sơ đồ Tuần tự Kỹ thuật (UML 2.5 Sequence Diagrams cho 3 Luồng Khó)

### 💡 Góc học tập BA & IT: Cách đọc các khung `par`, `alt`, `opt` trong UML Sequence Diagram
Trong UML Sequence Diagram chuẩn kỹ thuật:
- Đường nét liền có mũi tên đặc (`->>`) là **Lời gọi đồng bộ (Synchronous Call / HTTP Request)**; đường nét đứt (`-->>`) là **Phản hồi (HTTP Response)**.
- Khung **`par [Song song]`**: Biểu diễn các lời gọi chạy đồng thời (ví dụ: Hub gọi cùng lúc 3 microservice Payment, Game Server và KYC DB).
- Khung **`alt [Rẽ nhánh if / else]`**: Biểu diễn các nhánh điều kiện loại trừ nhau của Rule Engine.
- Khung **`critical / Transaction`**: Biểu diễn bước giao dịch nguyên tử (Atomic Transaction), ví dụ phải thu hồi vật phẩm thành công (`ROLLBACK_SUCCESS`) rồi mới được phép gọi lệnh hoàn tiền.

---

### 3.1. Sequence Diagram 01: Luồng Hoàn tiền Tự động, Khóa Túi đồ & Đồng bộ Google Play Review Refund API

Sơ đồ này mô tả chi tiết luồng kỹ thuật giải quyết bài toán **Chargeback & Hoàn tiền trên Google Play sau ngày 03/08/2026** (quy tắc `BR-REF-01` đến `BR-REF-05`):

```mermaid
sequenceDiagram
    autonumber
    actor P as 👤 Người chơi
    participant UI as 🌐 Dispute Hub UI / API
    participant EV as ⚙️ Auto-Evidence Service
    participant RE as 🧠 Rule & Risk Engine
    participant GS as 🎮 Game Server API
    participant GP as 🏦 Google Play Review Refund API / Payment GW
    participant DB as 🗄️ Hub DB & Immutable Audit Log

    P->>UI: POST /api/v1/cases (case_type=REFUND, orderId="GPA.3381...", consent=true)
    UI->>UI: Kiểm tra Regex GPA, Dedup 72h & Luhn PAN Masking (BR-INT-01, BR-CMP-04)
    UI->>DB: INSERT INTO cases (status='NEW', consent_timestamp=NOW())
    UI-->>P: 201 Created (case_id="CASE-2026-0001", status="COLLECTING_EVIDENCE")

    Note over UI,GS: Bước 1: Tự động gom bằng chứng song song (< 3 giây - NFR-01)
    UI->>EV: Trigger Async Evidence Collection (case_id)
    par Lấy dữ liệu Giao dịch, Telemetry Game & Khóa tạm túi đồ
        EV->>GP: GET /internal/payments/transactions/GPA.3381...
        GP-->>EV: {amount: 200000, status: "SETTLED", priorRefunds90d: 0}
    and
        EV->>GS: POST /game-api/v1/inventory/inspect-and-lock (playerId, orderId)
        GS-->>EV: {deliveryStatus: "DELIVERED", consumptionRatio: 0.0 (hoặc 1.0), lockStatus: "LOCKED"}
    end
    EV->>DB: INSERT INTO case_evidences (snapshot_json)

    Note over EV,RE: Bước 2: Đánh giá Bảng quyết định Hoàn tiền (DT-REF-01)
    EV->>RE: Evaluate Refund Rules (Evidence Snapshot)

    alt Trường hợp A (Rule R3): Chưa tiêu thụ (CR = 0%), <= 200.000đ, Tài khoản sạch
        RE-->>EV: Decision = AUTO_APPROVE_WITH_ROLLBACK
        EV->>GS: POST /game-api/v1/inventory/atomic-rollback (orderId)
        alt Thu hồi vật phẩm thành công (Atomic Guard - BR-REF-04)
            GS-->>EV: 200 OK {rollbackStatus: "ROLLBACK_SUCCESS", deductedItems: 2000}
            EV->>GP: POST /payment-gw/v1/refunds/execute (orderId, amount: 200000)
            GP-->>EV: 200 OK {refundRef: "REF-99881"}
            EV->>DB: UPDATE cases SET status='RESOLVED_REFUNDED' + INSERT audit_logs
            EV-->>P: Thông báo: "Hoàn tiền thành công 200.000đ (Đã thu hồi 2.000 Kim Cương)"
        else Người chơi lách tiêu mất đồ trước khi khóa (Race Condition)
            GS-->>EV: 409 Conflict {rollbackStatus: "ROLLBACK_FAILED_INSUFFICIENT_BALANCE"}
            EV->>DB: UPDATE cases SET status='REJECTED_CONSUMED' + INSERT audit_logs
        end

    else Trường hợp B (Rule R5): Đã tiêu thụ vật phẩm (CR > 0%) - Chặn Friendly Fraud sau 03/08/2026
        RE-->>EV: Decision = AUTO_REJECT_CONSUMED
        EV->>GP: POST /google-play/v1/orders/GPA.3381...:reviewRefund (BR-REF-03)
        Note right of EV: Payload gửi Google Play:<br/>{deliveryStatus: "DELIVERED",<br/>consumptionState: "FULLY_CONSUMED",<br/>consumptionRatio: 1.0,<br/>refundRecommendation: "REJECT_REFUND"}
        GP-->>EV: 200 OK {syncedAt: "2026-11-26T10:15:03Z"}
        EV->>DB: UPDATE cases SET status='REJECTED_CONSUMED' + INSERT audit_logs
        EV-->>P: Thông báo: "Từ chối hoàn tiền do vật phẩm đã được tiêu thụ lúc 10:04:12"
    end
```

---

### 3.2. Sequence Diagram 02: Luồng Khôi phục Tài khoản, Kiểm tra Giám hộ `< 16 tuổi` (NĐ 147) & Bắt bài "Chủ cũ bán nick đòi lại" (RMT Recall)

Sơ đồ này mô tả cách hệ thống phối hợp giữa **Luật pháp (Nghị định 147/2024 & Luật BVDLCN 91/2025)** và **Thuật toán chấm điểm 2 trục ($S_{\text{own}}$ vs. $S_{\text{rmt}}$)**:

```mermaid
sequenceDiagram
    autonumber
    actor REQ as 👤 Người yêu cầu / Giám hộ
    participant UI as 🌐 Hub Portal & Workspace
    participant KYC as 🔐 Identity & KYC DB (NĐ 147)
    participant GS as 🎮 Game Telemetry API
    participant RE as 🧠 2D Scoring Engine (Own vs RMT)
    actor TS as 🕵️ Chuyên viên CSKH / Trust & Safety
    participant AUD as 🔒 Immutable Audit Log

    REQ->>UI: Gửi form Khôi phục tài khoản (targetAccountId, claimedPhone, claimedCCCD)
    UI->>KYC: GET /kyc-api/v1/profiles/{targetAccountId}/verify-hash
    KYC-->>UI: {ageGroup: "UNDER_16" hoặc "ADULT", guardianPhoneMasked: "0912***789", phoneMatch: true, cccdMatch: true}

    opt Nhánh Bắt buộc theo Nghị định 147/2024: Tài khoản dưới 16 tuổi (BR-REC-03)
        UI-->>REQ: Yêu cầu xác thực OTP từ SĐT Người giám hộ (0912***789)
        REQ->>UI: Nhập mã OTP Giám hộ (6 số)
        UI->>KYC: POST /kyc-api/v1/guardian-otp/verify
        KYC-->>UI: 200 OK {guardianVerified: true}
    end

    UI->>GS: GET /game-api/v1/telemetry/{targetAccountId}/security-30d
    GS-->>UI: {firstDeviceMatch: false, otpSelfChanged7dAgo: true, inventoryViewedBeforeChange: true, newDeviceTopupVnd: 1500000}

    UI->>RE: Chấm điểm 2 trục: Ownership Score (BR-REC-01) & RMT Anomaly Score (BR-REC-02)
    RE-->>UI: Kết quả: S_own = 95/100 (HIGH_MATCH) | S_rmt = 80/100 (HIGH_RMT_RECALL_RISK)

    alt Nhánh RC2 (Chủ thật bị hack: S_own >= 80 & S_rmt < 40)
        UI->>TS: Định tuyến vào hàng đợi CSKH (Hiển thị Badge "✅ Khớp KYC 100%" - Masked PII)
        TS->>UI: Bấm "Phê duyệt Khôi phục về SĐT Gốc NĐ 147"
        UI->>KYC: POST /kyc-api/v1/accounts/{targetAccountId}/restore-original-owner
        UI->>AUD: INSERT audit_logs (action='APPROVE_RECOVERY', pii_unmasked=false)
        UI-->>REQ: Thông báo khôi phục thành công

    else Nhánh RC3 (Cảnh báo Đỏ: Chủ cũ bán nick rồi báo mất đòi lại! S_own >= 80 & S_rmt >= 60)
        UI->>GS: POST /game-api/v1/accounts/{targetAccountId}/temp-freeze (duration=72h)
        UI->>TS: Chuyển thẳng hàng đợi TRUST & SAFETY (Khóa nút duyệt của CSKH Tier 1/2!)
        
        opt Chuyên viên T&S cần xem SĐT/Họ tên gốc để đối chất (BR-CMP-03 - Luật BVDLCN 91/2025)
            TS->>UI: Bấm nút "👁️ Giải mã PII gốc (30s)" + Chọn reason="RMT_RECALL_INVESTIGATION"
            UI->>AUD: INSERT INTO audit_logs (actor=TS_ID, action='UNMASK_PII', case_id, reason, hash_chain)
            AUD-->>UI: Audit Recorded OK
            UI-->>TS: Hiển thị SĐT & Họ tên rõ trong 30 giây (Tự động che lại sau 30s)
        end

        TS->>UI: Xác nhận vi phạm mua bán tài khoản (RMT) -> Bấm "Từ chối trả nick & Khóa vi phạm ToS/NĐ 147"
        UI->>GS: POST /game-api/v1/accounts/{targetAccountId}/ban (reason="RMT_FRAUD_RECALL")
        UI->>AUD: INSERT INTO audit_logs (action='SANCTION_RMT_RECALL')
        UI-->>REQ: Thông báo từ chối khôi phục do vi phạm quy định mua bán tài khoản
    end
```

---

### 3.3. Sequence Diagram 03: Luồng Điều tra Lừa đảo, Tạm khóa 24h (`Auto-Quarantine`) & Khóa Cụm theo Đồ thị Liên kết (`Account Link Graph`)

Sơ đồ này mô tả cách hệ thống thắng cuộc đua thời gian với kẻ lừa đảo (chặn đứng hành vi tẩu tán vật phẩm qua các tài khoản Mule trong **< 10 giây**):

```mermaid
sequenceDiagram
    autonumber
    actor V as 👤 Nạn nhân bị lừa
    participant HUB as 🛡️ Dispute Hub & Velocity Engine
    participant GS as 🎮 Game Server API
    participant GRAPH as 🕸️ Account Link Graph Service
    actor TS as 🕵️ Chuyên viên Trust & Safety
    actor OPS as 📊 Quản lý Vận hành (Ops Manager)
    participant AUD as 🔒 Immutable Audit Log

    V->>HUB: POST /api/v1/cases (case_type=SCAM_REPORT, suspectAccount="PLY-9991", chatProofImages)
    HUB->>HUB: Kiểm tra Velocity Rule (BR-SCM-01): PLY-9991 bị >= 2 người tố cáo trong 24h!

    Note over HUB,GS: Phản ứng tức thời trong < 10 giây (NFR-02) để chặn tẩu tán đồ!
    HUB->>GS: POST /game-api/v1/accounts/PLY-9991/quarantine (lockTrade=true, durationHours=24)
    GS-->>HUB: 200 OK {tradeStatus: "QUARANTINED_24H", frozenAssetsCount: 14}
    HUB->>AUD: INSERT audit_logs (actor='SYSTEM', action='AUTO_QUARANTINE_24H', target='PLY-9991')

    Note over HUB,GRAPH: Bước 2: Mở rộng Đồ thị Liên kết 2 bậc (2-Hop BFS Link Graph - BR-SCM-02)
    TS->>HUB: Mở ca điều tra SCAM trên Bàn làm việc Trust & Safety
    HUB->>GRAPH: GET /graph-api/v1/link-analysis?seedAccount=PLY-9991&depth=2
    GRAPH-->>HUB: Trả về Đồ thị Cụm Lừa đảo (4 Nodes, 5 Edges) trong < 2.5s (NFR-03):
    Note right of GRAPH: - Node 1: PLY-9991 (Acc đi lừa / Lure)<br/>- Node 2: PLY-9992 (Acc Mule 1 - Cùng Device DEV-666)<br/>- Node 3: PLY-9993 (Acc Mule 2 - Cùng IP 113.161.x.x)<br/>- Node 4: PLY-9999 (Acc Kho chứa / Vault - Nhận 98% đồ)

    HUB-->>TS: Hiển thị Sơ đồ Mạng lưới Lừa đảo & Danh sách Vật phẩm đang bị đóng băng
    TS->>HUB: Chọn toàn bộ 4 tài khoản trong cụm -> Bấm "Khóa Cụm & Thu hồi Vật phẩm cho Nạn nhân"

    opt Giá trị vật phẩm hoàn trả > 5.000.000 VNĐ (Dual-Approval Guard - BR-SCM-03)
        HUB->>OPS: Gửi yêu cầu đồng phê duyệt hoàn trả tài sản giá trị cao
        OPS->>HUB: Phê duyệt (Approve Asset Restoration)
    end

    HUB->>GS: POST /game-api/v1/sanctions/cluster-ban-and-clawback (accounts=[9991..9999], restoreTo=Victim_ID)
    GS-->>HUB: 200 OK {bannedCount: 4, restoredItemsToVictim: "Kiếm Thần +15, 50.000 KC"}
    HUB->>AUD: INSERT audit_logs (action='CLUSTER_BAN_AND_RESTORE', cluster_size=4)
    HUB-->>V: Thông báo: "Đã xử lý nhóm lừa đảo và hoàn trả vật phẩm vào Hộp thư trong game"
```

---

## 4. Sơ đồ Máy Trạng thái Vòng đời Ca Khiếu nại (UML State Machine Diagram — `Case Lifecycle`)

### 💡 Góc học tập BA & IT: Tại sao Lập trình viên Backend luôn cần Sơ đồ State Machine?
Trong Database, bảng `cases` có cột `status`. Nếu BA chỉ liệt kê một danh sách các trạng thái (`NEW`, `IN_PROGRESS`, `CLOSED`...) mà không vẽ **State Machine Diagram**, lập trình viên sẽ không biết:
- Một ca đang ở `REJECTED` có được chuyển thẳng sang `APPROVED` không? (Không! Phải qua bước `REOPENED_APPEAL` rồi thẩm định lại).
- Khi nào đồng hồ đếm ngược SLA (`SLA Timer`) đang chạy, và ở trạng thái nào đồng hồ SLA phải **Tạm dừng (`SLA_PAUSED`)** để không tính oan thời gian chờ người chơi trả lời vào KPI của nhân viên?

Sơ đồ `stateDiagram-v2` chuẩn UML dưới đây định nghĩa toàn bộ các trạng thái và điều kiện chuyển tiếp (Transitions) của thực thể `Case`:

```mermaid
stateDiagram-v2
    [*] --> NEW : Người chơi gửi Form (UC-01)\nhoặc Nhận Webhook Chargeback

    state "AWAITING_GUARDIAN_OTP\n(⏸️ SLA Paused)" as GUARDIAN
    state "COLLECTING_EVIDENCE\n(⚙️ Auto < 3s + Inventory Lock)" as COLLECT
    state "QUARANTINED_24H\n(🔒 Đóng băng giao dịch nghi phạm)" as QUARANTINE
    state "QUEUED_FOR_REVIEW\n(⏱️ SLA Timer Running)" as QUEUED
    state "IN_REVIEW\n(👤 Chuyên viên đang xử lý)" as REVIEW
    state "PENDING_PLAYER_INFO\n(⏸️ SLA Paused - Chờ bổ sung)" as PENDING_INFO
    state "PENDING_LEAD_APPROVAL\n(⚠️ Chờ Lead/Ops duyệt Override)" as PENDING_LEAD
    state "REPRESENTMENT_SUBMITTED\n(📤 Đã nộp kháng cáo lên Store/NH)" as REPRESENTMENT

    state "RESOLVED_APPROVED\n(🟢 Đã Hoàn tiền / Khôi phục /\nThu hồi đồ trả nạn nhân)" as RESOLVED
    state "REJECTED\n(🔴 Từ chối có bằng chứng /\nKhóa tài khoản RMT Recall)" as REJECTED
    state "REOPENED_APPEAL\n(🔄 Kháng nghị 1 lần trong 48h)" as APPEAL
    state "CLOSED\n(⬛ Đóng ca & Đếm ngược 180 ngày\nxóa ảnh CCCD - NĐ 356/2025)" as CLOSED

    NEW --> GUARDIAN : age_group == UNDER_16\n(BR-REC-03 - NĐ 147)
    GUARDIAN --> COLLECT : Người giám hộ nhập đúng OTP
    GUARDIAN --> CLOSED : Quá 48h không xác nhận OTP

    NEW --> COLLECT : age_group >= 16\nhoặc Webhook hệ thống
    
    COLLECT --> RESOLVED : Rule Engine = AUTO_APPROVE\n(R1, R3 - Rollback đồ thành công)
    COLLECT --> REJECTED : Rule Engine = AUTO_REJECT\n(R5, RC6 - Đẩy Google Play API)
    COLLECT --> QUARANTINE : Ca Lừa đảo thỏa BR-SCM-01\n(Khóa giao dịch < 10s)
    COLLECT --> QUEUED : Ca cần con người thẩm định\n(R2, R4, R6, RC2, RC3, RC4)

    QUARANTINE --> REVIEW : Chuyên viên Trust & Safety mở ca
    QUEUED --> REVIEW : Nhân viên CSKH / Kế toán / T&S nhận ca

    REVIEW --> PENDING_INFO : Yêu cầu người chơi bổ sung bằng chứng (RC4)
    PENDING_INFO --> REVIEW : Người chơi tải lên bằng chứng mới
    PENDING_INFO --> CLOSED : Quá 7 ngày người chơi không phản hồi (US-10)

    REVIEW --> PENDING_LEAD : Nhân viên làm khác khuyến nghị Rule Engine\nhoặc Hoàn trả đồ > 5 triệu (US-20, BR-SCM-03)
    PENDING_LEAD --> RESOLVED : CS Lead / Ops Manager phê duyệt
    PENDING_LEAD --> REVIEW : CS Lead từ chối Override -> Yêu cầu xử lý lại

    REVIEW --> REPRESENTMENT : Kế toán nộp gói kháng cáo Chargeback (UC-04)
    REPRESENTMENT --> RESOLVED : Store/Ngân hàng xử Thắng (DISPUTE_WON)
    REPRESENTMENT --> REJECTED : Store/Ngân hàng xử Thua (DISPUTE_LOST)\n-> Kích hoạt trừ âm Kim cương (BR-REF-06)

    REVIEW --> RESOLVED : Phê duyệt theo đúng khuyến nghị Rule Engine
    REVIEW --> REJECTED : Từ chối / Xử phạt khóa cụm lừa đảo

    REJECTED --> APPEAL : Người chơi gửi bằng chứng mới trong 48h (US-27)
    APPEAL --> REVIEW : Chuyển CSKH Tier 2 / T&S tái thẩm định

    RESOLVED --> CLOSED : Sau 48h không có phản hồi thêm
    REJECTED --> CLOSED : Hết thời hạn kháng nghị 48h
    CLOSED --> [*]
```
