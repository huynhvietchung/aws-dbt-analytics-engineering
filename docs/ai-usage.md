# Khai báo sử dụng AI và đóng góp

## Phụ lục B

| Phần công việc | Công cụ | Yêu cầu / cách sử dụng | Cách kiểm tra và điều chỉnh |
|---|---|---|---|
| Kế hoạch tuần 1, tư vấn dịch vụ AWS, thiết lập hạ tầng & Resource Tags (`report/BaoCaoweek1.docx`) | ChatGPT (GPT-5.2 Astra) | Hướng dẫn làm đề tài *Analytics Engineering with dbt on Athena/Redshift* trên AWS Academy Learner Lab; lập kế hoạch tuần 1; hướng dẫn thiết lập hạ tầng (S3, Glue, Athena, `LabRole`) và gắn tags `Project`, `Owner` | Nhóm tự nghiên cứu tài liệu AWS, đối chiếu với giới hạn Learner Lab ($50, `LabRole`) để chọn Athena thay Redshift; trực tiếp tạo 4 S3 buckets, gắn tags, cấu hình crawler `olist-raw-crawler` và chạy truy vấn kiểm thử trên Athena ở hai tài khoản cá nhân. |
| Đánh giá & điều chỉnh sơ đồ kiến trúc (`architecture/01_architecture_diagram.png`, `architecture/AWS_architecture_diagram.drawio`) | ChatGPT (GPT-5.2 Astra) | Đánh giá sơ đồ kiến trúc hệ thống có đáp ứng yêu cầu đề tài và giới hạn Learner Lab hay không | Nhóm rà soát lại các thành phần và phân định rõ phần đã triển khai ở tuần 1 (S3, Glue, Athena) với phần dự kiến ở tuần 2–3 (EC2/dbt, Cron, CloudWatch), sau đó tự chỉnh sửa sơ đồ bằng Draw.io. |
| README, worklog và hồ sơ nộp GitHub (`README.md`, `docs/worklog.md`, `docs/submission.md`) | ChatGPT (Codex) | Đọc Student Project Guide & Evaluation Rubric, đối chiếu với báo cáo tuần 1 và điều chỉnh cấu trúc repo | Đối chiếu lại với báo cáo `report/BaoCaoweek1.docx` và ảnh trong `evidence/week1/<MSSV>/`; hai thành viên tự kiểm tra lại ngày thực hành, Account ID, minh chứng và hướng dẫn trên lab của mình. |

> Ghi chú: Trong các tuần tiếp theo, mỗi thành viên bổ sung thêm các lần sử dụng AI đáng kể khác, tên file liên quan, phần đã tự sửa và cách kiểm tra kết quả.

| Thành viên (MSSV) | Trách nhiệm chính theo báo cáo tuần 1 | Tổng giờ thực tế (Tuần 1 / 4 tuần) | Chữ ký khi nộp |
|---|---|---:|---|
| Nguyễn Bảo Huy (24110020) | Trưởng nhóm (Data & Docs): kiến trúc, mô hình dữ liệu 3 tầng, triển khai trên lab cá nhân và báo cáo | 8,5 / ... giờ | |
| Huỳnh Viết Chung (24110009) | Thành viên (Cloud & Infra): hạ tầng AWS, triển khai trên lab cá nhân, GitHub và tổng hợp minh chứng | 8,5 / ... giờ | |

Khi nộp, hai thành viên xác nhận phần đã tự thực hiện trong Learner Lab, đối chiếu tổng giờ với worklog và ghi nguồn bên ngoài đã sử dụng.
