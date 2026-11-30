# 04. AS-IS Process Models (Mô hình Quy trình Nghiệp vụ Hiện tại theo chuẩn BPMN 2.0)

> **Mã tài liệu**: `BA-GTDH-04`  
> **Phiên bản**: `1.0`  
> **Giai đoạn BABOK**: Strategy Analysis & Requirements Analysis (Current State Process Modeling)  
> **Chuẩn ký hiệu**: OMG BPMN™ 2.0.2 (biểu diễn qua Mermaid Swimlane Flowcharts để hiển thị trực tiếp trên GitHub)  
> **Mục đích**: Mô hình hóa chi tiết 3 quy trình xử lý hiện tại (AS-IS) tại **VinaPlay Studio** (Hoàn tiền & Chargeback, Khôi phục Tài khoản, Báo cáo Lừa đảo), chỉ rõ các **Điểm nghẽn (Bottlenecks)**, **Vòng lặp lãng phí (Rework Loops)**, **Thời gian chờ (Wait Time)** vs. **Thời gian thực làm (Touch Time)** làm cơ sở tái thiết kế quy trình TO-BE.

---

## 1. Hướng dẫn Đọc & Vẽ Sơ đồ BPMN 2.0 trên GitHub (Góc học tập BA & IT)

Khi đưa hồ sơ BA lên GitHub, file `.bpmn` hoặc ảnh chụp từ Visio/Camunda rất khó bảo trì bằng Git diff. Do đó, các kỹ sư BA/System Analyst hiện đại sử dụng **Mermaid `flowchart` với `subgraph` làm Swimlanes (Làn bơi)** và quy ước hình dáng nút (Node Shapes) khớp 1-1 với chuẩn **OMG BPMN 2.0.2**:

| Thành phần BPMN 2.0 | Ký hiệu Chuẩn | Cú pháp Mermaid tương ứng | Ý nghĩa Nghiệp vụ & Kỹ thuật (IT) |
| :--- | :--- | :--- | :--- |
| **Start / End Event** (Sự kiện Bắt đầu / Kết thúc) | Hình tròn đơn / Hình tròn viền đậm | `([Start / End])` (Stadium shape) | Điểm kích hoạt quy trình (Trigger: User submit form, Webhook bắn về) hoặc trạng thái kết thúc của 1 instance quy trình. |
| **User Task / Manual Task** (Tác vụ con người thực hiện) | Hình chữ nhật bo góc | `["👤 Tên tác vụ"]` | Bước con người phải thao tác trên UI hoặc làm thủ công (nơi dễ phát sinh **Wait Time** và **Human Error**). |
| **Service Task / Script Task** (Tác vụ hệ thống) | Hình chữ nhật có bánh răng | `[["⚙️ Tên tác vụ"]]` (Subroutine shape) | Bước hệ thống gọi API, truy vấn DB hoặc chạy скрипт. Trong AS-IS rất ít nút này; trong TO-BE ta sẽ chuyển các `👤 Manual Task` thành `⚙️ Service Task`. |
| **Exclusive Gateway (XOR)** (Điểm rẽ nhánh Độc quyền) | Hình thoi có dấu `X` | `{"❓ Điều kiện?"}` (Rhombus) | Tương đương câu lệnh `if / else if / else` trong lập trình: chỉ **1 nhánh duy nhất** có điều kiện `True` được đi tiếp. |
| **Parallel Gateway (AND)** (Điểm rẽ nhánh Song song) | Hình thoi có dấu `+` | `{"➕ Song song"}` | Tương đương `Promise.all()` / Multi-threading: tách thành nhiều luồng chạy đồng thời và đợi (Join) đủ các luồng trước khi đi tiếp. |
| **Data Store / External DB** (Kho dữ liệu) | Hình trụ (Cylinder) | `[("🗄️ Tên DB")]` | Cơ sở dữ liệu hoặc file Excel nơi tác vụ phải đọc/ghi dữ liệu. |
| **Bottleneck / Pain Point** (Điểm nghẽn) | Tô màu đỏ/cam cảnh báo | `style Node fill:#fee2e2,stroke:#dc2626` | Đánh dấu vị trí gây trễ SLA, thất thoát tiền hoặc vi phạm pháp lý. |

> **Công thức Đo lường Hiệu suất Quy trình (Lean Process Metrics)**:
> - **Touch Time (Thời gian thao tác thực - $T_{\text{touch}}$)**: Thời gian nhân viên thực sự ngồi xử lý ca (ví dụ: 45 phút).
> - **Wait Time (Thời gian chờ trong hàng đợi / chờ phòng ban khác - $T_{\text{wait}}$)**: Thời gian ca nằm chờ giữa các bàn làm việc hoặc chờ người chơi trả lời (ví dụ: 71 giờ).
> - **Cycle Time / Lead Time (Tổng thời gian hoàn tất - $T_{\text{cycle}}$)**: $T_{\text{cycle}} = T_{\text{touch}} + T_{\text{wait}}$.
> - **Process Cycle Efficiency (Hiệu suất chu trình - $\text{PCE}$)**: $\text{PCE} = \frac{T_{\text{touch}}}{T_{\text{cycle}}} \times 100\%$. Trong quy trình AS-IS thủ công, $\text{PCE}$ thường **< 2%** (98% thời gian là nằm chờ!).

---

## 2. Quy trình AS-IS 01: Xử lý Yêu cầu Hoàn tiền & Tranh chấp Chargeback

### 2.1. Mô tả Tổng quan & Kịch bản Thực tế
Quy trình này khởi phát từ 2 nguồn:
1. **Nguồn A (Direct Refund Request)**: Người chơi gửi email/ticket xin hoàn tiền trực tiếp với nhà phát hành (hoặc bấm xin hoàn tiền trên Google Play).
2. **Nguồn B (Chargeback Dispute Notification)**: Ngân hàng phát hành thẻ hoặc Google Play gửi thông báo tranh chấp (sau mốc **03/08/2026**, Google Play trừ doanh thu của nhà phát triển cộng phí phạt chargeback ngân hàng nếu nhà phát triển không chứng minh được giao dịch hợp lệ).

### 2.2. Sơ đồ BPMN AS-IS 01 (Swimlane Diagram)

```mermaid
flowchart TB
    subgraph Lane_Player["LÀN 1: NGƯỜI CHƠI (PLAYER)"]
        ST1(["🟢 Bắt đầu:\nNgười chơi nạp IAP rồi\nđòi hoàn tiền / mở Chargeback"])
        P_REQ["👤 Gửi Email/Form xin hoàn tiền\n(Thường thiếu mã GPA / biên lai)"]
        P_REPLY["👤 Gửi lại ảnh chụp biên lai\n(Mất 12h - 36h mới phản hồi)"]
        END_P_WIN(["🔴 Kết thúc A:\nNgười chơi được hoàn tiền\nnhưng vẫn giữ đồ đã tiêu!"])
    end

    subgraph Lane_Store["LÀN 2: GOOGLE PLAY / NGÂN HÀNG (STORE & ACQUIRER)"]
        ST2(["🟠 Sự kiện ngoài:\nGoogle Play / Visa gửi thông báo\nChargeback hoặc Refund Request"])
        G_AUTO{"❓ Có dữ liệu từ\nReview Refund API?"}
        G_DEADLINE{"❓ NPH nộp kháng cáo\nđúng hạn 7-10 ngày?"}
        G_JUDGE["👤 Store/Ngân hàng chấm\nhồ sơ kháng cáo thủ công"]
    end

    subgraph Lane_CS["LÀN 3: NHÂN VIÊN CSKH (CUSTOMER SUPPORT)"]
        CS_READ["👤 Đọc ticket thủ công,\nphân loại bằng mắt"]
        CS_CHK1{"❓ Đủ Mã đơn &\nID nhân vật?"}
        CS_ASK["👤 Nhắn email yêu cầu\nngười chơi bổ sung bằng chứng"]
        CS_FWD["👤 Copy thông tin sang file Excel /\nGroup Slack chuyển Kế toán"]
    end

    subgraph Lane_Fin["LÀN 4: KẾ TOÁN ĐỐI SOÁT (FINANCE & RECONCILIATION)"]
        FIN_RCV["👤 Nhận ca từ CSKH hoặc\nđọc Email thông báo Chargeback"]
        FIN_PORTAL["👤 Đăng nhập Portal Cổng nạp\ntìm giao dịch & chụp màn hình"]
        FIN_ASK_IT["👤 Nhắn Slack nhờ IT Game\nxuất log nhận & tiêu Kim cương"]
        FIN_PACK["👤 Gom ảnh chụp + log text\nvào file Word/PDF kháng cáo"]
        FIN_DECIDE{"❓ Phê duyệt hoàn\nhay Kháng cáo?"}
    end

    subgraph Lane_IT["LÀN 5: KỸ THUẬT GAME SERVER (GAME OPS / IT)"]
        IT_SQL["👤 Chạy câu lệnh SQL/ELK thủ công\ntrích xuất log túi đồ & tiêu thụ\n(Chờ 24h - 72h vì bận vận hành)"]
        IT_DEDUCT["👤 Chạy lệnh trừ Kim cương thủ công\n(Thường thất bại vì người chơi đã tiêu hết)"]
        END_LOST(["🔴 Kết thúc B:\nThua Chargeback (82% ca),\nmất 100% đơn + 15 USD phí phạt,\ntăng tỷ lệ Visa VAMP"])
        END_WIN(["🟢 Kết thúc C:\nThắng kháng cáo (18% ca)\nhoặc Thu hồi đồ thành công"])
    end

    %% Luồng kết nối
    ST1 --> P_REQ --> CS_READ --> CS_CHK1
    CS_CHK1 -- "Thiếu (Vòng lặp lãng phí #1)" --> CS_ASK --> P_REPLY --> CS_READ
    CS_CHK1 -- "Đủ thông tin" --> CS_FWD --> FIN_RCV

    ST2 --> G_AUTO
    G_AUTO -- "Không (Chưa tích hợp API!)" --> END_P_WIN
    G_AUTO -- "Chuyển sang Dispute/Email" --> FIN_RCV

    FIN_RCV --> FIN_PORTAL --> FIN_ASK_IT --> IT_SQL --> FIN_PACK --> G_DEADLINE
    G_DEADLINE -- "Trễ hạn SLA (38% ca)" --> END_LOST
    G_DEADLINE -- "Kịp hạn" --> FIN_DECIDE
    FIN_DECIDE -- "Đồng ý hoàn tiền" --> IT_DEDUCT --> END_P_WIN
    FIN_DECIDE -- "Nộp kháng cáo (Representment)" --> G_JUDGE
    G_JUDGE -- "Bằng chứng rời rạc / Bác bỏ" --> END_LOST
    G_JUDGE -- "Chấp nhận bằng chứng" --> END_WIN

    %% Tô màu các điểm nghẽn (Bottlenecks)
    style G_AUTO fill:#fee2e2,stroke:#dc2626,stroke-width:2px
    style CS_ASK fill:#fef3c7,stroke:#d97706,stroke-width:2px
    style FIN_ASK_IT fill:#fee2e2,stroke:#dc2626,stroke-width:2px
    style IT_SQL fill:#fee2e2,stroke:#dc2626,stroke-width:2px
    style END_P_WIN fill:#fee2e2,stroke:#dc2626,stroke-width:2px
    style END_LOST fill:#fee2e2,stroke:#dc2626,stroke-width:2px
```

### 2.3. Phân tích Điểm nghẽn & Lãng phí (AS-IS 01 Bottleneck Analysis)

| Mã Điểm nghẽn | Bước trong Quy trình | Bản chất Kỹ thuật & Nghiệp vụ của Điểm nghẽn | Thời gian thực làm ($T_{\text{touch}}$) | Thời gian chờ ($T_{\text{wait}}$) | Hậu quả Định lượng |
| :---: | :--- | :--- | :---: | :---: | :--- |
| **`BN-01.1`** | `G_AUTO`: Chưa tích hợp **Google Play Review Refund API** | Khi người chơi yêu cầu hoàn tiền trên Google Play, hệ thống của Google không nhận được cờ `consumptionState = CONSUMED` từ VinaPlay nên tự động duyệt hoàn tiền cho người chơi. | 0 phút | Tức thời | Thất thoát **~180 ca/tháng** (người chơi vừa được hoàn tiền vừa giữ nguyên vật phẩm đã quay Gacha). |
| **`BN-01.2`** | `CS_ASK` $\leftrightarrow$ `P_REPLY`: Vòng lặp hỏi bổ sung mã đơn | Form tiếp nhận hiện tại là form text tự do, không bắt buộc định dạng mã đơn (`GPA.xxxx-xxxx-xxxx-xxxxx`) và không tự động tra cứu danh sách giao dịch gần nhất của tài khoản. | 10 phút | **12 – 36 giờ** | 45% số ca hoàn tiền bị kẹt ở vòng lặp hỏi đáp qua lại này; người chơi bức xúc quay sang mở Chargeback ngân hàng. |
| **`BN-01.3`** | `FIN_ASK_IT` $\rightarrow$ `IT_SQL`: Xin log tiêu thụ vật phẩm qua Slack | Kế toán không có quyền/công cụ truy xuất trực tiếp log `in_game_deliveries` và `item_consumption_logs` từ Game Server; phải phụ thuộc vào lịch trực của kỹ sư Game Ops. | 25 phút | **24 – 72 giờ** | Làm **38% ca Chargeback bị trễ hạn phản hồi** và tổng tỷ lệ thua Chargeback lên tới **82%**, đẩy tỷ lệ **Visa VAMP lên 1,28%**. |
| **`BN-01.4`** | `IT_DEDUCT`: Không khóa túi đồ khi mở ca (No Inventory Lock) | Trong 3 ngày chờ CSKH và Kế toán duyệt hoàn tiền, tài khoản người chơi vẫn tự do vào game tiêu hết số Kim cương đang khiếu nại. Khi lệnh thu hồi chạy thì số dư đã bằng `0`. | 15 phút | **48 – 72 giờ** | Không thu hồi được vật phẩm; nếu khóa nick thì người chơi khiếu nại lên hội bảo vệ người tiêu dùng. |

- **Tổng kết Hiệu suất AS-IS 01**: $T_{\text{touch}} \approx 55 \text{ phút}$, $T_{\text{wait}} \approx 71 \text{ giờ}$ ($4.260 \text{ phút}$) $\rightarrow$ **Hiệu suất chu trình $\text{PCE} = 1,27\%$**.

---

## 3. Quy trình AS-IS 02: Khôi phục & Chứng minh Chủ sở hữu Tài khoản

### 3.1. Mô tả Tổng quan & Kịch bản Thực tế
Quy trình này xử lý khi người chơi báo mất quyền truy cập tài khoản (quên mật khẩu/SĐT, bị kẻ gian hack chiếm đoạt - ATO) hoặc trường hợp đặc biệt nhức nhối trong ngành game: **Chủ cũ sau khi bán tài khoản trên các hội nhóm Facebook (RMT) quay lại dùng thông tin đăng ký gốc (SĐT đầu tiên, CCCD gốc) để báo mất nhằm lấy lại tài khoản từ tay người mua**. Ngoài ra còn có trường hợp tài khoản của học sinh **dưới 16 tuổi** (theo **Nghị định 147/2024/NĐ-CP**) gửi yêu cầu thay đổi thông tin định danh.

### 3.2. Sơ đồ BPMN AS-IS 02 (Swimlane Diagram)

```mermaid
flowchart TB
    subgraph Lane_Requester["LÀN 1: NGƯỜI YÊU CẦU (CHỦ THẬT / KẺ BÁN NICK ĐÒI LẠI / TRẺ EM <16T)"]
        ST_REC(["🟢 Bắt đầu:\nGửi yêu cầu khôi phục tài khoản\n& đổi SĐT/Email liên kết"])
        REQ_SEND["👤 Gửi ảnh chụp CCCD, SĐT gốc,\nhóa đơn nạp thẻ qua Email/Form"]
        REQ_RE_DISPUTE["👤 Người mua nick (hoặc Phụ huynh)\nphát hiện mất nick -> Gửi khiếu nại ngược!"]
    end

    subgraph Lane_CS_Rec["LÀN 2: NHÂN VIÊN CSKH (CUSTOMER SUPPORT TIER 1)"]
        CS_OPEN["👤 Mở ticket, tải ảnh CCCD về\nmáy tính cá nhân để xem"]
        CS_TAB1["👤 Mở Tab 1 (KYC DB): Tra cứu\nHọ tên, Ngày sinh, SĐT NĐ 147"]
        CS_TAB2["👤 Mở Tab 2 (Payment Portal):\nTra hóa đơn nạp đầu tiên"]
        CS_TAB3["👤 Mở Tab 3 (Game CMS):\nXem lịch sử đăng nhập sơ bộ"]
        CS_GUESS{"❓ Nhân viên tự phán đoán:\nCó phải chủ tài khoản?\n(Không có thang điểm chuẩn!)"}
        CS_RESET["👤 Tự bấm đổi SĐT/Email về lại\ncho người gửi yêu cầu"]
    end

    subgraph Lane_TS_Rec["LÀN 3: CHUYÊN VIÊN TRUST & SAFETY"]
        TS_ESCALATE["👤 Nhận ca khiếu nại ngược\n(2 người cùng nhận là chủ 1 nick)"]
        TS_DEEP["👤 Kiểm tra sâu Device Fingerprint,\nIP tỉnh/thành & dấu hiệu mua bán RMT"]
        TS_LOCK["👤 Khóa vĩnh viễn tài khoản do\nvi phạm mua bán RMT hoặc trả lại chủ"]
        END_WRONG(["🔴 Kết thúc A:\nTrả nhầm tài khoản cho kẻ bán nick RMT\nhoặc xử lý tài khoản <16t không có Giám hộ\n(22% ca bị khiếu nại ngược)"])
        END_REJECT(["🟡 Kết thúc B:\nTừ chối oan chủ thật vì thiếu 1 hóa đơn,\nngười chơi VIP bỏ game"])
        END_LOCK(["🔴 Kết thúc C:\nTranh chấp kéo dài 5-7 ngày,\nmất uy tín nhà phát hành"])
    end

    subgraph Lane_Legal_Rec["LÀN 4: RỦI RO PHÁP LÝ & DỮ LIỆU (COMPLIANCE BLIND SPOT)"]
        RISK_PII[("⚠️ Vi phạm Luật BVDLCN 91/2025:\nẢnh CCCD lưu trên máy cá nhân CSKH,\nkhông có Audit Log ai đã xem!\nKhông tách luồng Giám hộ <16 tuổi NĐ 147")]
    end

    %% Luồng kết nối
    ST_REC --> REQ_SEND --> CS_OPEN
    CS_OPEN -. "Tải file PII không kiểm soát" .-> RISK_PII
    CS_OPEN --> CS_TAB1 --> CS_TAB2 --> CS_TAB3 --> CS_GUESS

    CS_GUESS -- "Nhân viên A (Dễ tính):\nThấy khớp CCCD gốc là duyệt ngay\n(Không biết chủ cũ vừa bán nick!)" --> CS_RESET
    CS_RESET --> END_WRONG --> REQ_RE_DISPUTE --> TS_ESCALATE --> TS_DEEP --> TS_LOCK --> END_LOCK

    CS_GUESS -- "Nhân viên B (Khắt khe):\nThiếu hóa đơn đầu tiên -> Từ chối" --> END_REJECT
    CS_GUESS -- "Nhân viên C (Nghi ngờ):\nChuyển Trust & Safety hỏi ý kiến" --> TS_ESCALATE

    %% Tô màu điểm nghẽn
    style CS_OPEN fill:#fee2e2,stroke:#dc2626,stroke-width:2px
    style CS_GUESS fill:#fee2e2,stroke:#dc2626,stroke-width:2px
    style RISK_PII fill:#fee2e2,stroke:#dc2626,stroke-width:2px
    style END_WRONG fill:#fee2e2,stroke:#dc2626,stroke-width:2px
    style END_LOCK fill:#fef3c7,stroke:#d97706,stroke-width:2px
```

### 3.3. Phân tích Điểm nghẽn & Lỗ hổng Nghiệp vụ (AS-IS 02 Bottleneck Analysis)

| Mã Điểm nghẽn | Bước trong Quy trình | Bản chất Kỹ thuật & Nghiệp vụ của Điểm nghẽn | Thời gian thực làm ($T_{\text{touch}}$) | Thời gian chờ ($T_{\text{wait}}$) | Hậu quả Định lượng & Pháp lý |
| :---: | :--- | :--- | :---: | :---: | :--- |
| **`BN-02.1`** | `CS_OPEN` & `RISK_PII`: Lộ lọt PII & Thiếu luồng `< 16 tuổi` | Nhân viên CSKH nhìn trực tiếp và tải file ảnh CCCD/SĐT về máy cá nhân mà không có `Audit Log`; đồng thời không có bước kiểm tra tuổi `< 16` để yêu cầu xác nhận của Cha mẹ/Người giám hộ. | 5 phút | — | Vi phạm trực diện **Nghị định 147/2024/NĐ-CP** (quản lý người chơi vị thành niên) và **Luật BVDLCN 91/2025/QH15 + NĐ 356/2025/NĐ-CP**. |
| **`BN-02.2`** | `CS_TAB1` $\rightarrow$ `CS_TAB3`: Tra cứu 3 hệ thống rời rạc | CSKH phải tự đối chiếu bằng mắt giữa ảnh chụp người chơi gửi với 3 màn hình: KYC DB, Payment Portal và Game CMS. | 30 phút | **24 – 48 giờ** | Tốn thời gian nhân sự; dễ nhìn nhầm chuỗi số dài (UserID, Device ID, Mã giao dịch). |
| **`BN-02.3`** | `CS_GUESS`: Phán đoán cảm tính & Bẫy "Chủ cũ bán nick đòi lại" | Không có công thức tính `Ownership Verification Score` và không có thuật toán phát hiện `RMT Anomaly Signal` (chủ cũ chủ động nhận OTP đổi thông tin cho người mua rồi 7 ngày sau báo hack). | 15 phút | **48 – 72 giờ** | **22% số ca khôi phục bị khiếu nại ngược** (trả nhầm nick cho kẻ lừa bán tài khoản); độ lệch quyết định giữa các nhân viên CSKH lên tới **34%**. |

- **Tổng kết Hiệu suất AS-IS 02**: $T_{\text{touch}} \approx 50 \text{ phút}$, $T_{\text{wait}} \approx 119 \text{ giờ}$ ($\sim 5 \text{ ngày}$) $\rightarrow$ **Hiệu suất chu trình $\text{PCE} = 0,70\%$**.

---

## 4. Quy trình AS-IS 03: Tiếp nhận & Điều tra Báo cáo Lừa đảo (Scam & Trust/Safety)

### 4.1. Mô tả Tổng quan & Kịch bản Thực tế
Người chơi báo cáo bị kẻ gian trong game hoặc trên mạng xã hội lừa đảo (giả mạo Admin thông báo trúng thưởng, gửi link phishing đánh cắp tài khoản, hoặc lừa nhận tiền/thẻ cào khi mua bán vật phẩm rồi chặn liên lạc). Điểm chí tử của luồng này là **tốc độ**: kẻ gian chỉ cần **15 – 45 phút** để chuyển toàn bộ trang bị/vật phẩm quý từ tài khoản nạn nhân qua 3 – 4 lớp tài khoản trung gian (Mule accounts) rồi tiêu thụ hết.

### 4.2. Sơ đồ BPMN AS-IS 03 (Swimlane Diagram)

```mermaid
flowchart TB
    subgraph Lane_Victim["LÀN 1: NẠN NHÂN & KẺ LỪA ĐẢO (VICTIM & SCAMMER RING)"]
        ST_SCM(["🟢 Bắt đầu (T = 0 phút):\nNgười chơi bị lừa mất tài khoản / vật phẩm\nhoặc bị giả mạo Admin lừa tiền"])
        V_REPORT["👤 Nạn nhân gửi báo cáo kèm\nảnh chụp màn hình chat (T = 20 phút)"]
        SCM_MULE[["⚡ Kẻ lừa đảo chuyển đồ qua 4 acc phụ\n(Mule 1 -> Mule 2 -> Mule 3 -> Chợ đen)\nHoàn tất tẩu tán ở T = 35 phút!"]]
    end

    subgraph Lane_CS_Scm["LÀN 2: NHÂN VIÊN CSKH (TIER 1)"]
        CS_QUEUE["👤 Ticket nằm trong hàng đợi chung\ncùng hàng trăm ticket hỏi đáp khác\n(Mở đọc ở T = 18 giờ!)"]
        CS_VIEW["👤 Xem ảnh chụp chat, chỉ thấy\n1 tên nhân vật lừa đảo đơn lẻ"]
        CS_ESC_TS["👤 Chuyển ticket sang hàng đợi\ncủa đội Trust & Safety (T = 20 giờ)"]
    end

    subgraph Lane_TS_Scm["LÀN 3: CHUYÊN VIÊN TRUST & SAFETY"]
        TS_RCV["👤 Nhận ca điều tra ở T = 24 - 36 giờ"]
        TS_QUERY["👤 Tra cứu thủ công lịch sử Trade\ntừng cấp một bằng câu lệnh/Excel"]
        TS_CHK_ASSET{"❓ Vật phẩm còn trong\ntài khoản kẻ lừa đảo?"}
        TS_BAN_ONE["👤 Chỉ khóa được 1 tài khoản clone\nbề nổi (Acc chính của scammer vẫn an toàn)"]
        END_SCM_FAIL(["🔴 Kết thúc A (85% số ca):\nVật phẩm đã bị tiêu hủy/tẩu tán sạch,\nkhông khôi phục được cho nạn nhân,\nnhóm lừa đảo tạo clone mới tiếp tục lừa!"])
        END_SCM_PART(["🟡 Kết thúc B (15% số ca):\nThu hồi được một phần vật phẩm,\nmất 3-4 ngày tra cứu thủ công"])
    end

    %% Luồng kết nối
    ST_SCM --> V_REPORT
    ST_SCM --> SCM_MULE
    V_REPORT --> CS_QUEUE --> CS_VIEW --> CS_ESC_TS --> TS_RCV
    SCM_MULE -. "Tẩu tán xong trước khi CSKH đọc ticket 17 tiếng!" .-> TS_RCV
    TS_RCV --> TS_QUERY --> TS_CHK_ASSET
    TS_CHK_ASSET -- "Đã tẩu tán qua 4 lớp Mule" --> TS_BAN_ONE --> END_SCM_FAIL
    TS_CHK_ASSET -- "Kẻ gian chưa kịp tẩu tán" --> END_SCM_PART

    %% Tô màu điểm nghẽn
    style SCM_MULE fill:#fee2e2,stroke:#dc2626,stroke-width:2px
    style CS_QUEUE fill:#fee2e2,stroke:#dc2626,stroke-width:2px
    style TS_QUERY fill:#fef3c7,stroke:#d97706,stroke-width:2px
    style END_SCM_FAIL fill:#fee2e2,stroke:#dc2626,stroke-width:2px
```

### 4.3. Phân tích Điểm nghẽn & Lỗ hổng Nghiệp vụ (AS-IS 03 Bottleneck Analysis)

| Mã Điểm nghẽn | Bước trong Quy trình | Bản chất Kỹ thuật & Nghiệp vụ của Điểm nghẽn | Thời gian thực làm ($T_{\text{touch}}$) | Thời gian chờ ($T_{\text{wait}}$) | Hậu quả Định lượng |
| :---: | :--- | :--- | :---: | :---: | :--- |
| **`BN-03.1`** | `CS_QUEUE` vs. `SCM_MULE`: Độ trễ tiếp nhận vs. Tốc độ tẩu tán | Báo cáo lừa đảo khẩn cấp bị xếp chung hàng đợi FIFO với các ticket thông thường, và **không có cơ chế Auto-Quarantine (Tạm khóa giao dịch tự động)** khi 1 tài khoản bị báo cáo hoặc có luồng chuyển đồ bất thường. | 5 phút | **18 – 24 giờ** | Kẻ gian chỉ mất **35 phút** để tẩu tán xong, trong khi 18 giờ sau nhân viên mới mở ticket $\rightarrow$ **85% vụ việc không thu hồi được tài sản**. |
| **`BN-03.2`** | `CS_VIEW` & `TS_QUERY`: Thiếu Đồ thị Liên kết (No Link Graph) | Mỗi báo cáo được xem như 1 sự vụ cô lập. Nhân viên không thấy rằng 5 ticket của 5 nạn nhân khác nhau thực chất đang tố cáo 3 nhân vật chạy trên **cùng 1 Device Fingerprint (`DEV-9981`)** và chuyển đồ về **cùng 1 tài khoản trùm (`Vault Account`)**. | 40 phút | **12 – 24 giờ** | Chỉ khóa được "tài khoản tốt thí" (cấp 1); kẻ lừa đảo tái phạm trung bình **6,4 lần** trên cùng thiết bị trước khi bị triệt phá. |

---

## 5. Bảng Đối chiếu Tổng hợp Hiện trạng AS-IS & Mục tiêu Chuyển đổi sang TO-BE

Bảng tổng hợp dưới đây chỉ rõ cách mỗi Điểm nghẽn (`BN-*`) trong quy trình AS-IS sẽ được giải quyết bằng **Quy tắc Nghiệp vụ (`BR-*`)** ở Tài liệu số 05 và **Kiến trúc TO-BE** ở Tài liệu số 08:

| Mã Điểm nghẽn | Mô tả Điểm nghẽn AS-IS | Giải pháp Tái thiết kế trong TO-BE (Process Re-engineering) | Quy tắc Nghiệp vụ Liên kết (File 05) | Yêu cầu Nhu cầu Liên kết (File 03) |
| :---: | :--- | :--- | :---: | :---: |
| **`BN-01.1`** | Thua hoàn tiền tự động trên Google Play vì thiếu dữ liệu tiêu thụ | Tích hợp tự động đẩy `deliveryStatus` và `consumptionState` qua **Google Play Review Refund API** ngay khi vật phẩm được tiêu thụ hoặc khi có sự kiện tra cứu. | `BR-REF-01`, `BR-REF-03` | `NEED-07` |
| **`BN-01.2`** | Vòng lặp hỏi lại mã đơn / bằng chứng (mất 12–36h) | Form tiếp nhận động tự động liệt kê danh sách giao dịch nạp gần nhất của người chơi để chọn 1-click và kiểm tra định dạng mã đơn ngay trên UI. | `BR-INT-01` | `NEED-01` |
| **`BN-01.3`** | Kế toán chờ IT xuất log tiêu thụ vật phẩm qua Slack (mất 24–72h) | Xây dựng **Auto-Evidence Collector** tự động gọi API lấy log nạp + log giao đồ + log tiêu thụ + Device/IP trong `< 3 giây` và đóng gói sẵn **Representment Pack**. | `BR-REF-02`, `BR-SLA-01` | `NEED-05`, `NEED-08` |
| **`BN-01.4`** | Người chơi tiêu hết vật phẩm trong lúc chờ duyệt hoàn tiền | Tự động gọi lệnh **Real-time Inventory Lock** (tạm giữ số dư vật phẩm tương ứng gói nạp) ngay tại thời điểm ca hoàn tiền được khởi tạo. | `BR-REF-04` | `NEED-06`, `NEED-09` |
| **`BN-02.1`** | Lộ lọt ảnh CCCD/SĐT và không kiểm soát tài khoản `< 16 tuổi` | Tự động kiểm tra `age_group = UNDER_16` để bắt buộc **OTP Người giám hộ** (NĐ 147); che dấu `Masked PII` mặc định và ghi `Immutable Audit Log` khi `Unmask`. | `BR-REC-03`, `BR-CMP-01`, `BR-CMP-02` | `NEED-03`, `NEED-18`, `NEED-19` |
| **`BN-02.2`** | CSKH mở 3 tab đối chiếu thủ công bằng mắt | Tích hợp 360° Case Workspace tự động so khớp ngầm dữ liệu người chơi khai với KYC DB NĐ 147 và hiển thị huy hiệu `% Match`. | `BR-REC-01` | `NEED-05`, `NEED-10` |
| **`BN-02.3`** | Phán đoán cảm tính & bị lừa bởi chiêu "Chủ cũ bán nick đòi lại" | Áp dụng bảng chấm điểm kép: **Original Owner Score (`0-100`)** kết hợp **RMT Anomaly Score (`0-100`)** để tự động bắt bài hành vi bán tài khoản rồi báo mất. | `BR-REC-01`, `BR-REC-02` | `NEED-10`, `NEED-11`, `NEED-15` |
| **`BN-03.1`** | Báo cáo lừa đảo nằm chờ 18h trong khi kẻ gian tẩu tán đồ trong 35 phút | Đặt quy tắc **Auto-Quarantine 24h** (tạm khóa giao dịch chuyển đồ) ngay lập tức nếu tài khoản bị tố cáo vượt ngưỡng điểm rủi ro hoặc trùng cụm scammer đã biết. | `BR-SCM-01`, `BR-SCM-02` | `NEED-13` |
| **`BN-03.2`** | Điều tra từng tài khoản lẻ, không thấy mạng lưới Mule accounts | Xây dựng **Account Link Graph Engine** tự động nối các nút tài khoản có chung `Device Fingerprint`, `IP Subnet (/24)`, hoặc `Unbalanced Trade Flow`. | `BR-SCM-03`, `BR-SCM-04` | `NEED-12`, `NEED-14` |
