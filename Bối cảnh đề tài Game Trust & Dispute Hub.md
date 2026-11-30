# Bối cảnh đề tài: Game Trust & Dispute Hub

Nov 26, 2026 · @Híuthu2

## Tóm tắt đề tài

Game Trust & Dispute Hub là hệ thống tập trung giúp nhà phát hành game tại Việt Nam xử lý ba nhóm sự việc đang bị tách rời: hoàn tiền và chargeback, khôi phục tài khoản, và báo cáo lừa đảo. Người dùng hệ thống là đội CSKH, kế toán đối soát, trust & safety và pháp chế; người chơi là bên gửi yêu cầu.

Mục tiêu kinh doanh: rút ngắn thời gian xử lý, giảm thất thoát do tranh chấp thanh toán, và tăng niềm tin của người chơi vào nhà phát hành.

Đây là đề tài cho project BA. Trọng tâm là phân tích nghiệp vụ, yêu cầu, quy tắc và dữ liệu, không bắt buộc xây game hay cổng thanh toán thật.

## Bối cảnh thị trường

Game Việt tăng nhanh về quy mô, và cùng với đó nhà phát hành gánh thêm rủi ro thanh toán và rủi ro niềm tin của người chơi.

- **Quy mô**: năm 2025, các studio Việt phát hành hơn 27.000 game mới, đạt 4,9 tỷ lượt tải toàn cầu và đứng thứ hai thế giới về lượt tải game di động ([VTC News, 19/06/2026](https://vtcnews.vn/game-di-dong-cua-viet-nam-dung-thu-2-the-gioi-ve-luot-tai-ai-mo-ra-cuoc-dua-moi-ar1024288.html)).
- **Doanh thu IAP tăng**: theo báo cáo Gamota được nêu trong cùng bài, doanh thu mua hàng trong ứng dụng tăng khoảng 83% so với năm trước, và 73% studio Việt chuyển sang kết hợp quảng cáo với IAP. Càng nhiều giao dịch nạp, càng nhiều khả năng phát sinh khiếu nại.
- **Rủi ro chargeback chuyển sang nhà phát hành**: với đơn hàng đặt sau 03/08/2026, nhà phát triển trên Google Play chịu giá trị mua (trừ phí dịch vụ của Google) cộng phí chargeback từ ngân hàng ([Google Play Console Help](https://support.google.com/googleplay/android-developer/answer/17068375?hl=en)). Google cung cấp thêm Review Refund API tùy chọn để chia sẻ trạng thái giao hàng và tiêu thụ vật phẩm.
- **Mạng thẻ siết ngưỡng**: từ 01/04/2026, ngưỡng "excessive" của Visa cho merchant ở châu Á–Thái Bình Dương giảm xuống 1,5%. Chỉ số tính theo số lượng giao dịch gian lận cộng tranh chấp, chia cho số giao dịch đã thanh toán, trên giao dịch thẻ không trực tiếp ([Visa VAMP fact sheet](https://corporate.visa.com/content/dam/VCOM/corporate/visa-perspectives/security-and-trust/documents/visa-acquirer-monitoring-program-fact-sheet-2025.pdf)).
- **Pháp lý đòi hỏi nhiều dữ liệu người chơi hơn**: Nghị định 147/2024/NĐ-CP (hiệu lực 25/12/2024) yêu cầu doanh nghiệp lưu thông tin người chơi, xác thực tài khoản bằng số điện thoại và có hệ thống quản lý thời gian chơi của người dưới 18 tuổi ([LSVN](https://lsvn.vn/nguoi-duoi-18-tuoi-khong-duoc-choi-mot-game-qua-60-phut-ngay-a149774.html)).
- **Lừa đảo tài khoản là chuyện có thật**: năm 2023, công an Buôn Ma Thuột tạm giữ một nhóm lừa bán tài khoản game cho khoảng 300 nạn nhân, chiếm đoạt hơn 1 tỷ đồng ([Tuổi Trẻ](https://tuoitre.vn/lua-ban-tai-khoan-game-chiem-doat-hon-1-ti-dong-20230514115133021.htm)). Một bài của Helpshift nhận định tầng xã hội (phishing, mua bán tài khoản, giao dịch tiền thật) là khoảng trống nhiều studio để hở ([Helpshift, 11/06/2026](https://www.helpshift.com/?p=46425)).

Các áp lực này chạm vào nhiều phòng ban cùng lúc. Giả định của đề tài là nhà phát hành cần một đầu mối chung cho chúng; bạn nên kiểm chứng giả định này bằng phỏng vấn thực tế.

## Vấn đề cần giải quyết

Ba nhóm vấn đề dưới đây là phần lõi của đề tài. Mỗi nhóm kéo theo nhiều phòng ban và dữ liệu nằm rời rạc.

| Nhóm | Biểu hiện thường gặp | Hậu quả với nhà phát hành | Dữ liệu cần để xử lý |
| --- | --- | --- | --- |
| Hoàn tiền và chargeback | Người chơi đòi hoàn tiền hoặc tranh chấp với ngân hàng hay store; kế toán phải tự gom bằng chứng | Mất doanh thu, phí chargeback, nguy cơ vượt ngưỡng của mạng thẻ | Lịch sử nạp, trạng thái giao vật phẩm, đã tiêu thụ hay chưa, thiết bị, IP |
| Khôi phục và chứng minh chủ tài khoản | Tài khoản bị hack, hoặc chủ cũ đòi lại tài khoản sau khi mua bán | Khiếu nại kéo dài, người chơi mất niềm tin | Thông tin đăng ký, số điện thoại xác thực, thiết bị, lịch sử nạp |
| Lừa đảo và vi phạm | Người chơi báo bị lừa khi giao dịch tài khoản hay vật phẩm, giả mạo admin | Người chơi mất tiền, tổn hại thương hiệu, nguy cơ pháp lý | Báo cáo, bằng chứng chat, liên kết giữa các tài khoản và đối tượng |

Cơ chế "chủ cũ đòi lại tài khoản sau khi bán" được chính một nhà phát hành mô tả trong trang hỗ trợ của họ ([Riot Games Support](https://support.riotgames.com/vi-vn/league-of-legends/account/don-t-buy-accounts)).

Điểm khó của nghiệp vụ nằm ở sự giằng co: phải xử lý nhanh để giữ người chơi, nhưng phải đủ bằng chứng để không hoàn tiền nhầm hoặc trả tài khoản nhầm người.

## Stakeholder

Bảy bên liên quan chính. Cột "nỗi đau" là giả định của đề tài; hãy kiểm chứng bằng phỏng vấn hoặc khảo sát trước khi đưa vào yêu cầu.

| Stakeholder | Vai trò trong hệ thống | Nhu cầu chính | Nỗi đau giả định |
| --- | --- | --- | --- |
| Người chơi | Gửi yêu cầu hoàn tiền, khôi phục tài khoản, báo cáo lừa đảo | Được xử lý nhanh, biết trạng thái, không mất tài khoản oan | Không biết yêu cầu đang ở đâu; phải gửi lại bằng chứng nhiều lần |
| Nhân viên CSKH | Tiếp nhận, phân loại, xử lý ca thông thường | Xem đủ thông tin người chơi ở một nơi, có kịch bản xử lý rõ | Tra cứu nhiều hệ thống; mỗi người quyết định một kiểu |
| Kế toán đối soát | Đối chiếu giao dịch, xử lý chargeback | Bằng chứng giao dịch đầy đủ, phản hồi tranh chấp đúng hạn | Gom bằng chứng thủ công, dễ trễ hạn |
| Trust & Safety | Điều tra lừa đảo, khóa hoặc mở khóa tài khoản | Thấy mối liên hệ giữa các báo cáo và tài khoản | Báo cáo rời rạc, khó nhận ra nhóm đối tượng |
| Pháp chế và tuân thủ | Bảo đảm xử lý đúng quy định về dữ liệu và game | Nhật ký xử lý, kiểm soát quyền truy cập | Chưa có vết kiểm toán thống nhất |
| Quản lý vận hành | Theo dõi KPI, quyết định chính sách hoàn tiền | Báo cáo tỷ lệ chargeback, thời gian xử lý, tỷ lệ khôi phục | Thiếu số liệu tổng hợp theo thời gian |
| Đối tác thanh toán và store | Cung cấp dữ liệu giao dịch và quy tắc tranh chấp | Nhận bằng chứng đúng định dạng, đúng hạn | Quy tắc khác nhau giữa các kênh |

## Mục tiêu và phạm vi

Giả định nền: nhà phát hành là công ty game di động quy mô vừa tại Việt Nam, có nhiều kênh nạp tiền và đội CSKH nội bộ. Dữ liệu mẫu do bạn tự giả lập.

**Mục tiêu kinh doanh** (bạn tự đặt mức mục tiêu khi có dữ liệu giả lập):

- Rút ngắn thời gian xử lý trung bình của từng loại yêu cầu.
- Giảm số chargeback bị thua vì thiếu bằng chứng.
- Tăng tỷ lệ khôi phục tài khoản đúng chủ.
- Giảm tình trạng cùng một loại ca nhưng mỗi nhân viên xử lý một kiểu.

**Trong phạm vi**

1. Tiếp nhận và phân loại yêu cầu: hoàn tiền, khôi phục tài khoản, báo cáo lừa đảo.
2. Quản lý ca: trạng thái, hạn xử lý (SLA), phân công, lịch sử.
3. Gom bằng chứng từ dữ liệu giao dịch và tài khoản (dữ liệu giả lập).
4. Quy tắc quyết định và phân luồng theo mức rủi ro.
5. Thông báo tiến độ cho người chơi.
6. Báo cáo và dashboard KPI.
7. Phân quyền và nhật ký kiểm toán.

**Ngoài phạm vi**

- Xây game, cổng thanh toán hoặc hệ thống chống gian lận trong game.
- Sàn hoặc trung gian mua bán tài khoản và vật phẩm giữa người chơi, vì rủi ro pháp lý (xem phần ràng buộc pháp lý).
- Tích hợp thật với Google Play hay ngân hàng; bạn mô tả giao diện tích hợp và dùng dữ liệu giả lập.

## Quy trình AS-IS giả định

&#91;embedded content: AS-IS giả định · 5 bước, 1 điểm rẽ nhánh, 1 vòng lặp\]

Đây là quy trình giả định để bạn kiểm chứng khi phỏng vấn: yêu cầu được tiếp nhận thủ công, chia cho kế toán hoặc trust & safety, và quay lại hỏi người chơi khi thiếu bằng chứng.

## Hướng giải pháp TO-BE

&#91;embedded content: TO-BE · 1 hub, 3 module, 2 dịch vụ chung, 3 nguồn ngoài\]

Mọi yêu cầu đi qua một lớp quản lý ca chung rồi vào module phù hợp. Ba module dùng chung bộ quy tắc, nhật ký kiểm toán và hai nguồn dữ liệu giao dịch, tài khoản.

## Ràng buộc pháp lý và rủi ro

Bảng dưới là tổng hợp để bạn thiết kế yêu cầu, không phải tư vấn pháp lý. Nếu triển khai thật, hãy đối chiếu văn bản gốc và hỏi chuyên gia pháp lý.

| Chủ đề | Điều đã tìm thấy | Ảnh hưởng đến thiết kế | Nguồn |
| --- | --- | --- | --- |
| Nghị định 147/2024/NĐ-CP | Hiệu lực 25/12/2024, thay Nghị định 72/2013 và 27/2018. Doanh nghiệp phải lưu thông tin người chơi (họ tên, ngày sinh, số điện thoại), xác thực tài khoản bằng số điện thoại, và có hệ thống quản lý thời gian chơi của người dưới 18 tuổi | Dữ liệu xác minh theo luật có thể dùng làm bằng chứng chủ tài khoản; cần luồng riêng cho tài khoản của người dưới 16 tuổi do cha mẹ hoặc người giám hộ đăng ký | [LSVN](https://lsvn.vn/nguoi-duoi-18-tuoi-khong-duoc-choi-mot-game-qua-60-phut-ngay-a149774.html) |
| Dự thảo sửa Nghị định 147 | Bản tin tháng 07/2026 nêu dự thảo đề xuất giới hạn 60 phút mỗi ngày cho người dưới 16 tuổi và bắt buộc gắn nhãn độ tuổi. Đây mới là đề xuất | Ghi vào danh sách rủi ro thay đổi, không đưa vào yêu cầu bắt buộc | [Tiền Phong](https://tienphong.vn/de-xuat-nguoi-duoi-16-tuoi-chi-duoc-choi-game-60-phutngay-game-phai-gan-nhan-do-tuoi-post1862173.tpo) |
| Bảo vệ dữ liệu cá nhân | Luật Bảo vệ dữ liệu cá nhân (số 91/2025/QH15) có hiệu lực từ 01/01/2026. Nghị định 356/2025/NĐ-CP hướng dẫn thi hành; theo LuatVietnam, nghị định này thay Nghị định 13/2023 từ cùng ngày | Cần cơ sở xử lý dữ liệu, phân quyền truy cập, nhật ký truy cập và thời hạn lưu trữ | [EY](https://www.ey.com/vi_vn/technical/tax/tax-and-law-updates/nghi-dinh-so-356-2025-nd-cp-quy-dinh-chi-tiet-mot-so-dieu-va-bien-phap-thi-hanh-luat-bao-ve-du-lieu-ca-nhan), [LuatVietnam](https://luatvietnam.vn/bai-viet-lien-quan/13-2023-nd-cp-249791.html) |
| Mua bán tài khoản và vật phẩm ảo | Các bài phân tích cho rằng hành vi này có thể bị xử phạt hành chính, và có thể bị xử lý hình sự nếu cấu thành lừa đảo | Không thiết kế tính năng trung gian giao dịch; xử lý như một loại vi phạm trong luồng báo cáo | [Luật Minh Khuê](https://luatminhkhue.vn/co-duoc-phep-mua-ban-tai-khoan-game-online-hay-khong.aspx), [Báo Pháp luật](https://doanhnhan.baophapluat.vn/nghi-dinh-1472024nd-cp-khong-mua-ban-vat-pham-ao-giua-nhung-nguoi-choi-tro-choi-dien-tu-voi-nhau-79021.html) |
| Chargeback trên Google Play | Với đơn đặt sau 03/08/2026, nhà phát triển chịu giá trị mua (trừ phí dịch vụ của Google) cộng phí chargeback. Review Refund API là tùy chọn | Cần trường dữ liệu trạng thái giao hàng và tiêu thụ vật phẩm; cần luồng gom bằng chứng | [Google Play Console Help](https://support.google.com/googleplay/android-developer/answer/17068375?hl=en) |
| Visa VAMP | Ngưỡng "excessive" cho merchant ở châu Á–Thái Bình Dương là 1,5% từ 01/04/2026, kèm mức tối thiểu 1.500 sự việc gian lận và tranh chấp mỗi tháng. Ngưỡng này áp dụng khi acquirer không vượt ngưỡng riêng của họ (0,5% và 0,7%) | KPI theo dõi tỷ lệ tranh chấp cộng gian lận; cảnh báo sớm khi tiến gần ngưỡng | [Visa fact sheet](https://corporate.visa.com/content/dam/VCOM/corporate/visa-perspectives/security-and-trust/documents/visa-acquirer-monitoring-program-fact-sheet-2025.pdf) |
| PCI DSS | Chuẩn bảo mật dữ liệu thẻ do PCI SSC ban hành; thư viện chính thức liệt kê phiên bản v4.0.1 (06/2024) | Khuyến nghị: Hub không lưu số thẻ đầy đủ, chỉ lưu mã tham chiếu giao dịch | [PCI SSC](https://www.pcisecuritystandards.org/document_library) |

**Rủi ro của chính project**

- Khó có dữ liệu thật: dùng dữ liệu giả lập và ghi rõ giả định.
- Phạm vi phình to: giữ đúng 7 hạng mục trong phạm vi.
- Giả định về nỗi đau chưa kiểm chứng: lên kế hoạch phỏng vấn ít nhất vài người làm CSKH hoặc kế toán game.
- Nhiều con số chi phí đến từ nhà cung cấp giải pháp: khi trích dẫn, ghi rõ đó là nguồn thương mại.

## Sản phẩm BA nên làm

Thứ tự gợi ý từ phân tích đến kiểm thử. Bạn có thể rút gọn tùy thời gian, nhưng nên giữ đủ chuỗi từ nghiệp vụ đến yêu cầu đến dữ liệu.

1. Problem statement và business case (một đến hai trang).
2. Phân tích stakeholder và ma trận RACI.
3. Kế hoạch phỏng vấn, ghi chú phỏng vấn, danh sách nhu cầu.
4. Quy trình AS-IS bằng BPMN cho ba luồng: hoàn tiền, khôi phục tài khoản, báo cáo lừa đảo.
5. Danh mục quy tắc nghiệp vụ, ví dụ điều kiện tự động hoàn tiền và điều kiện xác minh chủ tài khoản.
6. Yêu cầu chức năng dạng user story kèm tiêu chí chấp nhận; yêu cầu phi chức năng về bảo mật, nhật ký kiểm toán và hạn xử lý.
7. Use case diagram và đặc tả các use case chính.
8. Quy trình TO-BE bằng BPMN, cộng sequence hoặc activity diagram cho luồng khó.
9. ERD và data dictionary.
10. Wireframe: form tiếp nhận, màn hình quản lý ca, dashboard KPI.
11. Product backlog ưu tiên theo MoSCoW và ma trận truy vết yêu cầu.
12. Test case và danh sách kiểm tra UAT.

## Nguồn tham khảo

Cột "Mức kiểm chứng": "Đã mở trang" nghĩa là mình đã đọc nội dung trang; "Đoạn trích" nghĩa là chỉ đọc phần hiển thị trong kết quả tìm kiếm, bạn nên mở trang gốc trước khi trích số liệu; "Nguồn thương mại" là bài của nhà cung cấp giải pháp, có thể thiên lệch. Tra cứu ngày 26/11/2026.

| Nhóm | Nguồn | Dùng để làm gì | Mức kiểm chứng |
| --- | --- | --- | --- |
| Thị trường | [VTC News: game di động Việt Nam đứng thứ 2 thế giới về lượt tải](https://vtcnews.vn/game-di-dong-cua-viet-nam-dung-thu-2-the-gioi-ve-luot-tai-ai-mo-ra-cuoc-dua-moi-ar1024288.html) | Quy mô, tăng trưởng IAP | Đã mở trang |
| Thị trường | [Brands Vietnam: báo cáo marketing game mobile Đông Nam Á 2026](https://www.brandsvietnam.com/congdong/topic/bao-cao-marketing-game-mobile-dong-nam-a-2026) | Tỷ trọng tải và doanh thu IAP của Việt Nam | Đoạn trích (trang chặn truy cập tự động) |
| Thanh toán | [Google Play Console Help: refund và chargeback](https://support.google.com/googleplay/android-developer/answer/17068375?hl=en) | Quy tắc chia chi phí chargeback, Review Refund API | Đã mở trang |
| Thanh toán | [Visa VAMP fact sheet](https://corporate.visa.com/content/dam/VCOM/corporate/visa-perspectives/security-and-trust/documents/visa-acquirer-monitoring-program-fact-sheet-2025.pdf) | Công thức và ngưỡng VAMP | Đã mở trang |
| Thanh toán | [Merchant Risk Council: ngưỡng VAMP 1,5%](https://merchantriskcouncil.org/learning/resource-center/member-news/blog/2026/stricter-vamp-ratio-thresholds-are-now-in-effect-heres-how-to-stay-compliant) | Giải thích cho merchant | Đoạn trích |
| Thanh toán | [Tebex: chargeback trên Google Play 2026](https://tebex.io/resources/google-play-chargebacks-2026-developers-responsible) | Ví dụ chi phí mỗi tranh chấp | Đoạn trích, nguồn thương mại |
| Thanh toán | [GamesBeat: chính sách chargeback của Google Play](https://gamesbeat.com/why-google-plays-2026-chargeback-policy-update-pushes-more-financial-risk-onto-mobile-game-developers/) | Góc nhìn của ngành | Đoạn trích |
| Lừa đảo | [Helpshift: phòng chống gian lận và gian lận trong game](https://www.helpshift.com/?p=46425) | Các lớp phòng thủ, khoảng trống tầng xã hội | Đoạn trích, nguồn thương mại |
| Lừa đảo | [Tuổi Trẻ: lừa bán tài khoản game hơn 1 tỷ đồng](https://tuoitre.vn/lua-ban-tai-khoan-game-chiem-doat-hon-1-ti-dong-20230514115133021.htm) | Vụ án thực tế | Đoạn trích |
| Lừa đảo | [Riot Games Support: đừng mua tài khoản](https://support.riotgames.com/vi-vn/league-of-legends/account/don-t-buy-accounts) | Cách nhà phát hành mô tả rủi ro mua bán tài khoản | Đoạn trích |
| Lừa đảo | [Lao Động: hơn 88.000 tài khoản game ở Việt Nam bị đánh cắp](https://news.laodong.vn/cong-nghe/viet-nam-co-hon-88000-tai-khoan-game-bi-danh-cap-thong-tin-1568975.ldo) | Cảnh báo của Kaspersky | Chỉ đọc phần mở đầu; chưa rõ năm báo cáo, cần kiểm tra trước khi trích số |
| Pháp lý | [LSVN: Nghị định 147/2024/NĐ-CP về game](https://lsvn.vn/nguoi-duoi-18-tuoi-khong-duoc-choi-mot-game-qua-60-phut-ngay-a149774.html) | Yêu cầu với nhà cung cấp game | Đã mở trang |
| Pháp lý | [Tiền Phong: dự thảo sửa Nghị định 147](https://tienphong.vn/de-xuat-nguoi-duoi-16-tuoi-chi-duoc-choi-game-60-phutngay-game-phai-gan-nhan-do-tuoi-post1862173.tpo) | Thay đổi đang đề xuất | Đoạn trích |
| Pháp lý | [EY: Nghị định 356/2025/NĐ-CP](https://www.ey.com/vi_vn/technical/tax/tax-and-law-updates/nghi-dinh-so-356-2025-nd-cp-quy-dinh-chi-tiet-mot-so-dieu-va-bien-phap-thi-hanh-luat-bao-ve-du-lieu-ca-nhan) | Hướng dẫn Luật Bảo vệ dữ liệu cá nhân | Đoạn trích |
| Pháp lý | [LuatVietnam: tin liên quan Nghị định 13/2023](https://luatvietnam.vn/bai-viet-lien-quan/13-2023-nd-cp-249791.html) | Quan hệ giữa Nghị định 356 và Nghị định 13 | Đoạn trích |
| Pháp lý | [Luật Minh Khuê: mua bán tài khoản game](https://luatminhkhue.vn/co-duoc-phep-mua-ban-tai-khoan-game-online-hay-khong.aspx) | Khung xử phạt | Đoạn trích |
| Chuẩn BA | [IIBA: BABOK Guide](https://www.iiba.org/career-resources/a-business-analysis-professionals-foundation-for-success/babok/) | Khung kiến thức và kỹ thuật BA | Đoạn trích |
| Chuẩn mô hình | [OMG: BPMN](https://www.omg.org/spec/BPMN/) | Ký hiệu cho sơ đồ quy trình; bản chính thức mới nhất liệt kê là 2.0.2 (01/2014) | Đoạn trích |
| Chuẩn bảo mật | [PCI SSC: Document Library](https://www.pcisecuritystandards.org/document_library) | Chuẩn bảo mật dữ liệu thẻ, v4.0.1 | Đoạn trích |
