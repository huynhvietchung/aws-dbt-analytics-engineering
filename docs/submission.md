# Checkpoint và hồ sơ nộp

| Tuần | Sản phẩm cần đối chiếu | Minh chứng cần bổ sung |
|---|---|---|
| 1 – Nền tảng | Sơ đồ v1, lý do chọn dịch vụ, Git, tag Project/Owner, tài nguyên đầu tiên và worklog | Đối chiếu ảnh gốc với từng tài khoản và bổ sung ngày thực hành |
| 2 – Chức năng lõi | EC2 chạy dbt-athena; code staging, intermediate, marts; dbt run và dbt test trên dữ liệu Olist | Commit của từng bạn, ảnh và log chạy thật, worklog |
| 3 – Tích hợp | Pipeline đầu cuối, dbt docs trên S3, cron, quyền truy cập, mã hóa, CloudWatch, script/IaC tái lập | Log lần chạy theo lịch, metrics/alarm/dashboard, kết quả dựng lại, worklog |
| 4 – Nghiệm thu | Kiểm thử, phân tích kết quả, chi phí, cleanup, báo cáo cuối, video và khai báo AI | Bằng chứng cho mỗi tài khoản, worklog và bảng đóng góp hoàn chỉnh |

Đặt minh chứng mới vào `evidence/weekN/<MSSV>/`. Chụp nguyên bản có Account ID, Region và ngày giờ; dùng màn hình không chứa credentials. Ghi tên tài nguyên, thao tác và kết quả quan sát được. Kiểm tra ảnh có đủ thông tin trước khi kết thúc phiên.

## Tự đối chiếu 100 điểm

| Tiêu chí | Điểm | Cách đối chiếu cho đề tài |
|---|---:|---|
| Kiến trúc và thiết kế | 15 | Sơ đồ cuối khớp tài nguyên đã triển khai. Giải thích Athena, Parquet, bảo mật, chi phí và ảnh hưởng khi EC2 dừng |
| Triển khai AWS | 25 | Đối chiếu từng sản phẩm với dòng đề tài trong De_tai_thuc_hanh_AWS.xlsx; dẫn minh chứng cho từng thành phần |
| Tự động hóa và tái lập | 10 | Chạy lại từ README và script/IaC trong lab; lưu lịch sử commit thực của cả hai |
| Bảo mật và giới hạn lab | 10 | Kiểm tra LabRole/LabInstanceProfile, security group, mã hóa S3 và quản lý secrets; triển khai tại us-east-1 theo thiết kế |
| Kiểm thử và giám sát | 10 | Đo thời gian và bytes scanned; kiểm tra unique, not_null, relationships; giải thích lỗi và đối chiếu CloudWatch |
| Chi phí và cleanup | 10 | Cost Explorer theo dịch vụ và tag; phân tích chi phí riêng từng tài khoản và lưu bằng chứng dừng/xóa |
| Báo cáo và tài liệu | 10 | Viết bằng lời của nhóm, dẫn ảnh, kết quả, lỗi thực tế và nguồn tham khảo |
| Demo | 5 | Video tối đa 10 phút, cả hai xuất hiện và trình bày hệ thống đang chạy trên AWS cùng phần giám sát |
| Quy trình, teamwork và AI | 5 | Worklog đủ 4 tuần, mỗi bạn ít nhất 32 giờ và đạt yêu cầu từng tuần; ghi rõ các phần dùng AI |

## Hồ sơ cuối kỳ

Tên thư mục theo mẫu `P<ProjectNo>_24110020_24110009`. Điền mã đề tài chính thức từ danh sách `De_tai_thuc_hanh_AWS.xlsx` của giảng viên.

- [ ] Báo cáo PDF/DOCX 15–30 trang (`report/`): mục tiêu và phạm vi; kiến trúc; triển khai; bảo mật; kiểm thử và giám sát; chi phí; sự cố và bài học; đóng góp và sử dụng AI; tài liệu tham khảo.
- [ ] Sơ đồ kiến trúc PNG/PDF (`architecture/`) dùng biểu tượng AWS, khớp phiên bản chạy demo.
- [ ] Link repo chứa mã nguồn dbt (`dbt/`), template/script IaC (`infra/`) và `README.md` triển khai, dọn dẹp.
- [ ] Thư mục minh chứng gốc (`evidence/weekN/<MSSV>/`), mỗi thành phần có ảnh hoặc đầu ra CLI rõ Account ID, Region và ngày giờ.
- [ ] Video demo trực tiếp trên AWS (`demo/`), tối đa 10 phút, cả hai thành viên cùng trình bày.
- [ ] Worklog đủ bốn tuần của cả hai thành viên (`docs/worklog.md`).
- [ ] Khai báo AI, nguồn tham khảo, bảng đóng góp và chữ ký thật (`docs/ai-usage.md`).
- [ ] Báo cáo chi phí theo dịch vụ/tag, phân tích và bằng chứng cleanup (`cost/`).

Mỗi thành viên cần giải thích được toàn hệ thống. Phần xác minh cá nhân kéo dài khoảng 15–25 phút, giảng viên chọn ngẫu nhiên 5 mục trong bài nộp.
