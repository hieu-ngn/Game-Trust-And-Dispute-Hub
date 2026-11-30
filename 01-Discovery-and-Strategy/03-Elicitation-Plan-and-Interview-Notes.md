# 03. Elicitation Plan, Interview Notes & Stakeholder Needs (Kế hoạch Khảo sát, Biên bản Phỏng vấn & Danh sách Nhu cầu)

> **Mã tài liệu**: `BA-GTDH-03`  
> **Phiên bản**: `1.0`  
> **Giai đoạn BABOK**: Elicitation and Collaboration (Khơi gợi Yêu cầu & Cộng tác)  
> **Mục đích**: Lập kế hoạch kiểm chứng các giả định của đề tài, ghi nhận biên bản phỏng vấn chuyên sâu với 5 đại diện Stakeholder tại **VinaPlay Studio**, đối chiếu Giả định vs. Thực tế, và đúc kết thành **22 Nhu cầu Nghiệp vụ (`NEED-01`..`NEED-22`)** làm đầu vào cho Quy tắc Nghiệp vụ và Yêu cầu Phần mềm.

---

## 1. Kế hoạch Khảo sát Yêu cầu (Elicitation Plan)

### 💡 Góc học tập BA & IT: Tại sao phải Kiểm chứng Giả định (Assumption Validation)?
Đề bài gốc đã lưu ý rất rõ: *"Cột 'nỗi đau' là giả định của đề tài; hãy kiểm chứng bằng phỏng vấn hoặc khảo sát trước khi đưa vào yêu cầu."*
Trong thực tế làm IT BA, nếu bạn bê nguyên văn lời phàn nàn ban đầu vào viết SRS (ví dụ: *"CSKH cần xem toàn bộ dữ liệu ở một nơi"*), hệ thống làm ra có thể **vi phạm pháp luật** (vì cho CSKH xem trọn bộ CCCD và số thẻ ngân hàng sẽ vi phạm Luật BVDLCN 91/2025 và PCI DSS v4.0.1) hoặc **bị hổng nghiệp vụ** (vì dữ liệu log tiêu thụ vật phẩm có độ trễ hoặc có trường hợp phụ huynh khiếu nại trẻ em nạp tiền).

Do đó, kế hoạch Elicitation của chúng ta kết hợp **3 kỹ thuật BABOK**:
1. **Phỏng vấn bán cấu trúc (Semi-structured Interviews)**: Phỏng vấn 1-1 với đại diện 4 phòng ban nội bộ để đào sâu vào các ca khó (Edge cases).
2. **Quan sát tại chỗ (Job Shadowing / Observation)**: Ngồi cạnh nhân viên CSKH và Kế toán trong 2 giờ để đo thời gian thật họ chuyển tab, chạy câu lệnh tra log và làm file kháng cáo.
3. **Phân tích Tài liệu & Log Giao dịch (Document & Interface Analysis)**: Kiểm tra cấu trúc JSON của **Google Play Review Refund API**, báo cáo **Visa VAMP** từ cổng thanh toán, và các trường dữ liệu định danh theo **Nghị định 147/2024/NĐ-CP**.

```mermaid
flowchart LR
    subgraph Step1["Bước 1: Chuẩn bị Giả định"]
        H1["6 Giả định gốc từ Đề bài\n(CSKH, Kế toán, T&S,\nPháp chế, Quản lý, Người chơi)"]
    end

    subgraph Step2["Bước 2: Thực hiện Khảo sát (Elicitation)"]
        I1["Phỏng vấn sâu 4 Phòng ban\n+ Khảo sát 50 Người chơi"]
        I2["Job Shadowing:\nĐo thời gian xử lý ca thực tế"]
        I3["Phân tích API Docs:\nGoogle Play, Visa VAMP, NĐ 147"]
    end

    subgraph Step3["Bước 3: Kiểm chứng & Hiệu chỉnh"]
        V1["Xác nhận (Validated)"]
        V2["Mở rộng / Hiệu chỉnh (Refined)\nPhát hiện 5 điểm mù mới!"]
    end

    subgraph Step4["Bước 4: Đúc kết Nhu cầu"]
        N1["Danh mục 22 Nhu cầu\n(NEED-01 .. NEED-22)\nTruy vết sang BR & User Stories"]
    end

    Step1 --> Step2 --> Step3 --> Step4
```

### 1.1. Lịch trình & Đối tượng Khảo sát

| Mã Phiên | Đối tượng được phỏng vấn | Vai trò / Bộ phận | Kỹ thuật sử dụng | Thời lượng | Mục tiêu Kiểm chứng Trọng tâm |
| :---: | :--- | :--- | :--- | :---: | :--- |
| **`EL-01`** | Chị Nguyễn Thu Hà | Team Lead CSKH (Quản lý 15 nhân viên trực ca) | Phỏng vấn 1-1 + Job Shadowing | 90 phút | Kiểm chứng việc tra cứu nhiều hệ thống; tại sao mỗi nhân viên xử lý ca khôi phục tài khoản một kiểu; luồng xử lý tài khoản trẻ em `< 16 tuổi`. |
| **`EL-02`** | Anh Trần Minh Đức | Chuyên viên Kế toán Đối soát & Thanh toán | Phỏng vấn 1-1 + Phân tích File Đối soát | 60 phút | Kiểm chứng quy trình gom bằng chứng Chargeback sau mốc **03/08/2026** của Google Play và cách theo dõi tỷ lệ **Visa VAMP 1,5%**. |
| **`EL-03`** | Anh Lê Hoàng Nam | Trưởng nhóm Trust & Safety (Điều tra Gian lận) | Phỏng vấn 1-1 + Xem Log Case thực tế | 75 phút | Kiểm chứng thủ đoạn **"Bán tài khoản rồi dùng thông tin gốc báo hack đòi lại"** và tốc độ tẩu tán vật phẩm trong các vụ lừa đảo. |
| **`EL-04`** | Chị Phạm Thanh Thảo | Chuyên viên Pháp chế & Bảo vệ Dữ liệu (DPO) | Phỏng vấn 1-1 + Rà soát Văn bản Luật | 60 phút | Kiểm chứng yêu cầu của **Nghị định 147/2024**, **Luật BVDLCN 91/2025**, **NĐ 356/2025** và **PCI DSS v4.0.1** lên thiết kế phân quyền và Audit Log. |
| **`EL-05`** | Anh Vũ Quốc Tuấn & 50 Người chơi | Quản lý Vận hành (Ops Manager) & Nhóm người chơi từng gửi ticket | Phỏng vấn Quản lý + Khảo sát Form Người chơi | 60 phút | Kiểm chứng nhu cầu Dashboard KPI, cảnh báo sớm VAMP và nỗi đau "gửi bằng chứng nhiều lần, không biết tiến độ" của người chơi. |

---

## 2. Biên bản Phỏng vấn Chi tiết (Detailed Interview Notes & Insights)

### 2.1. Phiên `EL-01`: Phỏng vấn Team Lead CSKH (Chị Nguyễn Thu Hà)
- **Bộ câu hỏi chính**:
  1. *Khi nhận 1 yêu cầu hoàn tiền hoặc khôi phục tài khoản, nhân viên của chị đang phải mở những công cụ nào và mất bao lâu?*
  2. *Tại sao cùng một tình huống báo mất tài khoản mà hai nhân viên lại ra quyết định trái ngược nhau?*
  3. *Từ khi áp dụng Nghị định 147/2024 bắt buộc xác thực SĐT và thông tin ngày sinh, có tình huống phát sinh nào mới không?*
- **Ghi chú trả lời thực tế (Key Quotes & Findings)**:
  - **Về công cụ tra cứu**: *"Hiện tại để xử lý 1 ca, các bạn phải mở 4 tab: (1) Zendesk/Email để đọc phiếu, (2) CMS Game Admin để xem nhân vật có online hay đã tiêu Kim cương chưa, (3) Portal Cổng thanh toán để tra mã giao dịch `GPA.xxxx`, và (4) Trang tra cứu KYC để xem SĐT đăng ký ban đầu. Riêng việc copy UserID qua lại và chụp màn hình dán vào ticket đã mất 20-30 phút."*
  - **Về sự thiếu nhất quán**: *"Không có thang điểm cụ thể! Ví dụ người chơi nhớ đúng SĐT gốc và số CCCD, nhưng lại không nhớ ngày tạo tài khoản và thiết bị đăng nhập đầu tiên. Nhân viên mới thì thấy đúng CCCD là trả nick ngay; nhân viên cũ có kinh nghiệm thì nghi ngờ đây là ca bán nick rồi đòi lại nên từ chối. Thế là người chơi bức xúc tạo ticket mới để gặp nhân viên khác dễ tính hơn!"*
  - **Phát hiện mới cực kỳ quan trọng (Refined Insight #1 — Tài khoản dưới 16 tuổi)**: *"Sau Nghị định 147/2024, rất nhiều tài khoản game Casual và RPG của học sinh cấp 2 (< 16 tuổi) dùng thông tin và SĐT của bố mẹ để đăng ký người giám hộ. Có trường hợp cháu bé tự lấy thẻ/ví của mẹ nạp 2 triệu đồng, mẹ gọi lên đòi hoàn tiền; hoặc cháu bé bị bạn lừa mất nick, cháu tự nhắn lên CSKH xin đổi SĐT nhưng theo luật tài khoản dưới 16 tuổi thì mọi thay đổi định danh hoặc hoàn tiền phải có xác nhận của Người giám hộ đã đăng ký!"*

### 2.2. Phiên `EL-02`: Phỏng vấn Kế toán Đối soát (Anh Trần Minh Đức)
- **Bộ câu hỏi chính**:
  1. *Chính sách mới của Google Play (sau 03/08/2026) và ngưỡng Visa VAMP 1,5% (từ 01/04/2026) đã tác động thực tế thế nào đến công việc của anh?*
  2. *Khâu nào làm anh mất thời gian nhất hoặc dẫn đến bị thua tranh chấp (Chargeback Lost)?*
- **Ghi chú trả lời thực tế (Key Quotes & Findings)**:
  - **Về Google Play Chargeback & Review Refund API**: *"Trước tháng 8/2026 Google còn đỡ cho một phần, chứ với đơn hàng sau 03/08/2026 là công ty chịu nguyên giá trị đơn (trừ phí Google) cộng thêm phí phạt chargeback ngân hàng 15 USD. Đau nhất là nhiều người chơi nạp gói 2.000.000đ, vào game quay Gacha hết sạch Kim cương trong 10 phút nhưng không ra tướng hiếm, liền quay sang Google Play bấm yêu cầu Refund hoặc gọi ngân hàng báo giao dịch không nhận diện. Vì bên mình chưa nối dữ liệu tự động vào **Google Play Review Refund API**, nên khi Google xét duyệt hoàn tiền tự động, họ không thấy bằng chứng là vật phẩm đã được giao (`DELIVERED`) và đã tiêu thụ 100% (`CONSUMED`). Thế là họ hoàn tiền luôn cho người chơi!"*
  - **Về thời hạn SLA và định dạng bằng chứng**: *"Khi có thông báo Chargeback về, bên cổng thẻ chỉ cho 7 đến 10 ngày để nộp gói bằng chứng (Representment Pack) gồm: Mã đơn, IP lúc nạp, Device ID, thời점 giao vật phẩm vào túi đồ, thời điểm tiêu thụ vật phẩm, và lịch sử người chơi đã từng nạp thành công trên chính thiết bị đó trước đây. Mình phải nhắn qua Slack nhờ đội Kỹ thuật Game xuất log text, nhiều khi anh em kỹ thuật bận bảo trì server trả log chậm 3 ngày là mình trễ hạn thua trắng."*
  - **Về Visa VAMP**: *"Ngưỡng 1,5% của Visa APAC tính gộp cả báo cáo gian lận thẻ (TC40) và tranh chấp (TC15) chia cho tổng giao dịch thẻ CNP thành công. Mình cần một cái đồng hồ cảnh báo ngay từ khi tỷ lệ này chạm **0,8% - 0,9%**, và nếu phát hiện 1 thẻ hoặc 1 Device ID đang spam nạp rồi dispute liên tiếp là phải chặn ngay từ sớm trước khi nó biến thành hàng chục vụ TC40/TC15."*

### 2.3. Phiên `EL-03`: Phỏng vấn Trưởng nhóm Trust & Safety (Anh Lê Hoàng Nam)
- **Bộ câu hỏi chính**:
  1. *Làm sao anh phân biệt được một ca tài khoản bị hack thật (Account Takeover) với một ca chủ cũ bán tài khoản trên Facebook rồi quay lại báo mất để đòi lại nick (RMT Account Recall)?*
  2. *Khi có báo cáo lừa đảo trong game, tại sao hiện tại rất khó thu hồi vật phẩm cho nạn nhân?*
- **Ghi chú trả lời thực tế (Key Quotes & Findings)**:
  - **Dấu hiệu nhận biết "Chủ cũ bán nick rồi đòi lại" (Refined Insight #2 — RMT Recall Signatures)**: *"Rất nhiều vụ chủ cũ bán nick giá 5 triệu qua trung gian Facebook, giao cả mật khẩu và mã OTP đổi SĐT cho người mua. Đúng 7 ngày sau, chủ cũ vào form hỗ trợ của nhà phát hành, trưng ra CCCD gốc, SĐT đăng ký đầu tiên và hóa đơn nạp thẻ đầu tiên cách đây 1 năm để bảo 'Em bị hack, xin lấy lại nick'. Nếu CSKH chỉ nhìn giấy tờ gốc sẽ bị lừa ngay! Điểm khác biệt nằm ở **Telemetry kỹ thuật**:*
    - *Nếu **Bị hack thật (ATO)**: Thường có log đăng nhập thất bại nhiều lần, IP lạ (VPN/Proxy nước ngoài), hoặc vừa vào được là kẻ gian tẩu tán hết đồ đạc, đổi mật khẩu trong vài chục giây.*
    - *Nếu **Mua bán tài khoản (RMT)**: Перед khi đổi thông tin thường có lịch sử người chủ cũ tự đăng nhập trên thiết bị quen thuộc để chụp ảnh kho đồ, chủ động nhận OTP đổi SĐT/Email một cách mượt mà, sau đó thiết bị mới ở tỉnh/thành khác đăng nhập chơi bình thường, thậm chí nạp thêm tiền mới trong nhiều ngày mà chủ cũ không hề báo mất ngay lúc đó!"*
  - **Tốc độ tẩu tán của nhóm Lừa đảo chuyên nghiệp (Refined Insight #3 — Scam Ring Graph)**: *"Các nhóm lừa đảo giống vụ ở Buôn Ma Thuột không bao giờ dùng 1 tài khoản. Chúng dùng 1 tài khoản đi chat giả mạo Admin hoặc rao bán code, khi lừa được vật phẩm/tài khoản của nạn nhân, trong vòng **15–30 phút** chúng chuyển đồ qua 3–4 lớp tài khoản trung gian (Mule accounts). Nhưng tất cả các tài khoản phụ này thường dùng chung 1 cụm **Device Fingerprint (giả lập Android)** hoặc chung **dải IP**. Nếu lúc nạn nhân vừa báo cáo mà hệ thống tự động phát hiện nghi phạm đang có liên kết Device/IP với các ca báo cáo khác và **tạm khóa giao dịch (Quarantine 24h)** ngay lập tức, chúng tôi sẽ giữ lại được 80% tài sản."*

### 2.4. Phiên `EL-04`: Phỏng vấn Pháp chế & Tuân thủ / DPO (Chị Phạm Thanh Thảo)
- **Bộ câu hỏi chính**:
  1. *Những ràng buộc pháp lý nào bắt buộc phải đưa vào kiến trúc kỹ thuật của hệ thống Game Trust & Dispute Hub?*
- **Ghi chú trả lời thực tế (Key Quotes & Findings)**:
  - **Luật Bảo vệ dữ liệu cá nhân 91/2025/QH15 & Nghị định 356/2025/NĐ-CP (hiệu lực 01/01/2026)**: *"Họ tên, số điện thoại, số CCCD, ngày sinh của người chơi (đặc biệt là dữ liệu của trẻ em dưới 16 tuổi theo Nghị định 147) là dữ liệu cá nhân cần bảo vệ nghiêm ngặt. Hệ thống bắt buộc phải có:*
    1. *Checkbox thu thập sự đồng ý (Consent) rõ ràng về mục đích xử lý dữ liệu khi người chơi gửi form khiếu nại.*
    2. *Mặc định che dấu (Masking) thông tin nhạy cảm trên màn hình nhân viên; chỉ những vai trò được cấp quyền và khi có lý do nghiệp vụ chính đáng mới được bấm xem đầy đủ (Unmask), và mọi lần bấm xem hay xuất file phải ghi **Audit Log bất biến** (Ai xem, lúc nào, mã ca nào, IP nào, lý do gì).*
    3. *Chính sách thời hạn lưu trữ (Data Retention): Hồ sơ bằng chứng tranh chấp tài chính lưu tối đa theo luật kế toán (5–10 năm), nhưng ảnh chụp CCCD/bằng chứng cá nhân sau khi đóng ca hết thời hạn khiếu nại (ví dụ 180 ngày) phải được tự động mã hóa lưu trữ lạnh hoặc xóa/ẩn danh hóa."*
  - **Cấm làm trung gian mua bán tài khoản & PCI DSS v4.0.1**: *"Nghị định 147/2024 cấm mua bán vật phẩm ảo/tài khoản giữa người chơi với nhau. Do đó khi phát hiện ca tranh chấp là do mua bán tài khoản ngầm, hệ thống tuyệt đối không được đứng ra phân xử 'ai trả tiền cho ai', mà phải xử lý theo hướng vi phạm quy định sử dụng (khóa tài khoản hoặc cảnh cáo theo quy chế). Ngoài ra, theo **PCI DSS v4.0.1**, hệ thống Hub tuyệt đối không được lưu số thẻ đầy đủ (16 số PAN) dù trong DB hay trong ảnh đính kèm chưa che."*

---

## 3. Bảng Tổng hợp Kiểm chứng Giả định (Assumption Validation Matrix)

| STT | Giả định ban đầu từ Đề bài | Kết quả Kiểm chứng | Điểm Hiệu chỉnh / Mở rộng sau Khảo sát (BA Refinement) |
| :-: | :--- | :---: | :--- |
| **1** | Người chơi không biết yêu cầu đang ở đâu; phải gửi lại bằng chứng nhiều lần. | ✅ **Xác nhận 100%** | Bổ sung thêm: Cần luồng xác thực **OTP Người giám hộ** ngay trên cổng tiếp nhận nếu hệ thống phát hiện tài khoản yêu cầu thuộc nhóm `< 16 tuổi` theo dữ liệu KYC Nghị định 147. |
| **2** | CSKH phải tra cứu nhiều hệ thống; mỗi người quyết định một kiểu. | ✅ **Xác nhận 100%** | Hiệu chỉnh kỹ thuật: CSKH cần màn hình 360°, nhưng **không được hiển thị PII trần (Unmasked)**. Thay vào đó, Backend tự so khớp dữ liệu người chơi nhập với DB KYC NĐ 147 và hiển thị kết quả khớp (`Match %` + `Ownership Score`). |
| **3** | Kế toán gom bằng chứng thủ công, dễ trễ hạn. | ✅ **Xác nhận & Mở rộng** | Bổ sung yêu cầu tích hợp tự động 2 chiều: (1) Đẩy dữ liệu `deliveryStatus` & `consumptionState` qua **Google Play Review Refund API** ngay khi có yêu cầu hoàn tiền; (2) Tự động khóa tạm thời túi đồ (Inventory Lock) lúc xét duyệt để chống tiêu đồ trong lúc chờ hoàn tiền. |
| **4** | Trust & Safety thấy báo cáo rời rạc, khó nhận ra nhóm đối tượng. | ✅ **Xác nhận & Mở rộng** | Bổ sung 2 cơ chế kỹ thuật: (1) **RMT Anomaly Score** để tách bạch ca bị hack thật (ATO) với ca chủ cũ bán nick rồi báo mất đòi lại; (2) **Auto-Quarantine 24h** và **Account Link Graph** (nối theo Device Fingerprint, IP, Trade Log) để chặn tẩu tán đồ trong 15–30 phút đầu. |
| **5** | Pháp chế chưa có vết kiểm toán thống nhất. | ✅ **Xác nhận 100%** | Cụ thể hóa thành bảng `audit_logs` chỉ cho phép `INSERT` (Append-only), ghi vết mọi thao tác `UNMASK_PII`, `EXPORT_EVIDENCE`, `OVERRIDE_RULE`, và tự động che 12 chữ số đầu nếu người chơi tải lên ảnh/text có số thẻ ngân hàng (PCI DSS v4.0.1). |
| **6** | Quản lý vận hành thiếu số liệu tổng hợp theo thời gian. | ✅ **Xác nhận 100%** | Cần đồng hồ đo **Visa VAMP Ratio** theo thời gian thực kèm 2 ngưỡng cảnh báo sớm (`0,8%` Warning và `1,0%` Critical) trước khi chạm trần `1,5%` của Visa APAC. |

---

## 4. Danh mục Nhu cầu Nghiệp vụ đã Chuẩn hóa (Validated Stakeholder Needs List)

Danh sách **22 Nhu cầu Nghiệp vụ (`NEED-01` đến `NEED-22`)** dưới đây là cầu nối trực tiếp từ Khảo sát (Elicitation) sang Quy tắc Nghiệp vụ (Deliverable #5), Yêu cầu Chức năng (Deliverable #6) và Ma trận Truy vết (Deliverable #11):

| Mã Nhu cầu | Nhóm Nghiệp vụ | Chủ sở hữu (Stakeholder) | Mô tả Nhu cầu Nghiệp vụ (Validated Need Description) | Mục tiêu Kinh doanh Liên kết | Mức Ưu tiên (MoSCoW) |
| :---: | :--- | :--- | :--- | :---: | :---: |
| **`NEED-01`** | Tiếp nhận & Cổng người chơi | `SH-01` (Người chơi) | Cần biểu mẫu gửi yêu cầu thông minh, tự động hiển thị đúng các trường bằng chứng cần thiết theo 3 loại sự việc (Hoàn tiền, Khôi phục tài khoản, Báo cáo lừa đảo) để không phải gửi bổ sung nhiều lần. | `BO-01` | **Must Have** |
| **`NEED-02`** | Tiếp nhận & Cổng người chơi | `SH-01` (Người chơi) | Cần trang tra cứu trạng thái ca trực tuyến (Case Tracker) và nhận thông báo tự động mỗi khi ca chuyển bước xử lý hoặc khi có kết quả. | `BO-01` | **Must Have** |
| **`NEED-03`** | Tiếp nhận & Tuân thủ NĐ 147 | `SH-01`, `SH-05` (Giám hộ & Pháp chế) | Cần cơ chế tự động kiểm tra độ tuổi tài khoản từ hồ sơ KYC Nghị định 147; nếu người chơi `< 16 tuổi`, bắt buộc xác thực OTP và sự đồng thuận của Cha mẹ/Người giám hộ đã đăng ký. | `BO-05` | **Must Have** |
| **`NEED-04`** | Quản lý ca (Case Management) | `SH-02` (CSKH) | Cần hệ thống quản lý vòng đời ca tập trung, tự động tính hạn xử lý (SLA Countdown) theo loại ca và kênh thanh toán, tự động cảnh báo khi sắp trễ hạn. | `BO-01`, `BO-02` | **Must Have** |
| **`NEED-05`** | Gom bằng chứng tự động | `SH-02`, `SH-03` (CSKH & Kế toán) | Cần trình gom bằng chứng tự động (Auto-Evidence Collector) lấy tức thời lịch sử nạp, trạng thái giao vật phẩm, log tiêu thụ vật phẩm, lịch sử thiết bị/IP và trạng thái khớp KYC NĐ 147 trong vòng `< 3 giây` khi mở ca. | `BO-01`, `BO-02` | **Must Have** |
| **`NEED-06`** | Hoàn tiền & Chargeback | `SH-03` (Kế toán) | Cần cơ chế tự động duyệt hoàn tiền và thu hồi vật phẩm (Item Rollback) đối với các giao dịch lỗi chưa giao hàng hoặc giao dịch giá trị nhỏ chưa tiêu thụ vật phẩm, không có tiền sử gian lận. | `BO-01`, `BO-04` | **Must Have** |
| **`NEED-07`** | Hoàn tiền & Chargeback | `SH-03`, `SH-07` (Kế toán & Store) | Cần tích hợp chia sẻ dữ liệu trạng thái giao hàng (`deliveryStatus`) và mức độ tiêu thụ vật phẩm (`consumptionState`) theo chuẩn **Google Play Review Refund API** để chặn hoàn tiền gian lận đối với đơn hàng sau 03/08/2026. | `BO-02` | **Must Have** |
| **`NEED-08`** | Hoàn tiền & Chargeback | `SH-03` (Kế toán) | Cần tính năng đóng gói Hồ sơ Kháng cáo Chargeback (Representment Evidence Pack) chuẩn hóa (PDF/JSON) gồm log giao dịch, IP, Device ID và log tiêu thụ vật phẩm để nộp cho cổng thanh toán/ngân hàng trước hạn SLA. | `BO-02` | **Must Have** |
| **`NEED-09`** | Hoàn tiền & Chargeback | `SH-03`, `SH-04` (Kế toán & T&S) | Cần cơ chế khóa tạm thời số dư vật phẩm (Inventory Lock) khi ca hoàn tiền đang chờ xử lý và tự động khấu trừ/khóa tài khoản nếu người chơi cố tình Chargeback sau khi đã tiêu thụ hết vật phẩm. | `BO-02` | **Should Have** |
| **`NEED-10`** | Khôi phục Tài khoản | `SH-02`, `SH-04` (CSKH & T&S) | Cần công thức chấm điểm Xác minh Chủ sở hữu gốc (`Ownership Verification Score`) dựa trên đối chiếu tự động SĐT định danh NĐ 147, CCCD/Ngày sinh, Thiết bị gốc đầu tiên và Hóa đơn nạp đầu tiên. | `BO-03`, `BO-04` | **Must Have** |
| **`NEED-11`** | Khôi phục Tài khoản | `SH-04`, `SH-05` (T&S & Pháp chế) | Cần bộ quy tắc phát hiện dấu hiệu **"Chủ cũ bán tài khoản rồi báo mất đòi lại" (`RMT Recall Signal`)** dựa trên hành vi đổi thông tin đồng loạt và thay đổi vị trí địa lý/thiết bị để ngăn chặn lợi dụng CSKH lừa đảo người mua. | `BO-03`, `BO-05` | **Must Have** |
| **`NEED-12`** | Điều tra Lừa đảo (Scam) | `SH-04` (Trust & Safety) | Cần công cụ gom nhóm các báo cáo lừa đảo có cùng đối tượng bị tố cáo và xây dựng **Đồ thị Liên kết Tài khoản (Account Link Graph)** theo Device Fingerprint, địa chỉ IP và lịch sử giao dịch/chuyển vật phẩm trong game. | `BO-01`, `BO-03` | **Must Have** |
| **`NEED-13`** | Điều tra Lừa đảo (Scam) | `SH-04` (Trust & Safety) | Cần quy tắc tự động tạm khóa giao dịch (Auto-Quarantine 24h) đối với tài khoản bị nhiều người chơi tố cáo lừa đảo hoặc nhận vật phẩm từ tài khoản vừa bị chiếm đoạt để ngăn tẩu tán tài sản trong 30 phút đầu. | `BO-01` | **Should Have** |
| **`NEED-14`** | Điều tra Lừa đảo (Scam) | `SH-04`, `SH-05` (T&S & Pháp chế) | Cần tính năng khóa theo cụm (Bulk Account Ban) đối với mạng lưới tài khoản lừa đảo và xuất hồ sơ bằng chứng chuẩn hóa phục vụ cơ quan chức năng khi vụ việc có dấu hiệu hình sự. | `BO-05` | **Could Have** |
| **`NEED-15`** | Quy tắc & Chuẩn hóa | `SH-02`, `SH-06` (CSKH & Ops) | Cần Động cơ Quy tắc (Rule Engine) hiển thị rõ khuyến nghị quyết định (`AUTO_APPROVE`, `AUTO_REJECT`, `ESCALATE_T&S`, `ESCALATE_FINANCE`) kèm giải thích lý do trên màn hình xử lý ca; mọi thao tác làm khác khuyến nghị phải được cấp Lead phê duyệt. | `BO-04` | **Must Have** |
| **`NEED-16`** | Báo cáo & Giám sát VAMP | `SH-03`, `SH-06` (Kế toán & Ops) | Cần bộ theo dõi tỷ lệ **Visa VAMP Ratio** thời gian thực `[(TC40 Fraud + TC15 Disputes) / Settled CNP Txns]` kèm cảnh báo sớm ở mốc `0,8%` và `1,0%` để không vượt ngưỡng `1,5%` của Visa APAC. | `BO-02` | **Must Have** |
| **`NEED-17`** | Báo cáo & Dashboard KPI | `SH-06` (Quản lý Vận hành) | Cần Dashboard tổng hợp theo thời gian thực các chỉ số: MTTR theo từng loại ca, Tỷ lệ tuân thủ SLA, Tỷ lệ thắng Chargeback theo kênh thanh toán, Tỷ lệ khôi phục tài khoản chính xác và Top nguyên nhân khiếu nại. | `BO-01`, `BO-02`, `BO-03` | **Must Have** |
| **`NEED-18`** | Bảo mật & Tuân thủ Luật BVDLCN | `SH-05` (Pháp chế / DPO) | Cần cơ chế thu thập sự đồng ý xử lý dữ liệu cá nhân (Consent Checkbox) trên form người chơi và mặc định che dấu dữ liệu nhạy cảm (`Masked PII`: SĐT, CCCD, Email, Họ tên) trên mọi màn hình nhân viên theo Luật BVDLCN 91/2025 & NĐ 356/2025. | `BO-05` | **Must Have** |
| **`NEED-19`** | Bảo mật & Nhật ký Kiểm toán | `SH-05` (Pháp chế / DPO) | Cần Nhật ký Kiểm toán bất biến (`Immutable Audit Log`) ghi nhận 100% thao tác xem dữ liệu PII gốc (`Unmask`), thay đổi trạng thái ca, ghi đè quy tắc, khóa tài khoản và xuất báo cáo. | `BO-05` | **Must Have** |
| **`NEED-20`** | Bảo mật Thẻ (PCI DSS v4.0.1) | `SH-03`, `SH-05` (Kế toán & Pháp chế) | Cần đảm bảo hệ thống không bao giờ lưu trữ số thẻ đầy đủ (Full PAN) hay CVV; chỉ lưu 4 số cuối (`masked_pan`) và mã tham chiếu giao dịch (`gateway_txn_ref`), đồng thời tự động quét/che dãy 16 số thẻ trong nội dung văn bản người chơi gửi lên. | `BO-05` | **Must Have** |
| **`NEED-21`** | Lưu trữ Dữ liệu (Data Retention) | `SH-05` (Pháp chế / DPO) | Cần cơ chế tự động ẩn danh hóa hoặc xóa tệp đính kèm chứa giấy tờ tùy thân (CCCD) sau khi ca đã đóng và hết thời hạn lưu trữ nghiệp vụ (180 ngày), trong khi vẫn giữ lại biên bản đối soát kế toán. | `BO-05` | **Should Have** |
| **`NEED-22`** | Quản trị Cấu hình Quy tắc | `SH-06` (Quản lý Vận hành) | Cần giao diện hoặc bảng tham số cấu hình động để thay đổi ngưỡng tiền hoàn tự động, ngưỡng tuổi cần giám hộ (`16 tuổi` / `18 tuổi`) và ngưỡng điểm rủi ro mà không cần sửa mã nguồn (Code deployment). | `BO-04`, `BO-05` | **Could Have** |
