# Khai báo sử dụng AI và đóng góp

## Phụ lục B

| Phần công việc | Công cụ | Yêu cầu / cách sử dụng | Cách kiểm tra và điều chỉnh |
|---|---|---|---|
| Kế hoạch tuần 1, tư vấn dịch vụ AWS, thiết lập hạ tầng & Resource Tags (`report/BaoCaoweek1.docx`) | ChatGPT (GPT-5.2 Astra) | Hướng dẫn làm đề tài *Analytics Engineering with dbt on Athena/Redshift* trên AWS Academy Learner Lab; lập kế hoạch tuần 1; hướng dẫn thiết lập hạ tầng (S3, Glue, Athena, `LabRole`) và gắn tags `Project`, `Owner` | Nhóm tự nghiên cứu tài liệu AWS, đối chiếu với giới hạn Learner Lab ($50, `LabRole`) để chọn Athena thay Redshift; trực tiếp tạo 4 S3 buckets, gắn tags, cấu hình crawler `olist-raw-crawler` và chạy truy vấn kiểm thử trên Athena ở hai tài khoản cá nhân. |
| Đánh giá & điều chỉnh sơ đồ kiến trúc (`architecture/01_architecture_diagram.png`, `architecture/AWS_architecture_diagram.drawio`) | ChatGPT (GPT-5.2 Astra) | Đánh giá sơ đồ kiến trúc hệ thống có đáp ứng yêu cầu đề tài và giới hạn Learner Lab hay không | Nhóm rà soát lại các thành phần và phân định rõ phần đã triển khai ở tuần 1 (S3, Glue, Athena) với phần dự kiến ở tuần 2–3 (EC2/dbt, Cron, CloudWatch), sau đó tự chỉnh sửa sơ đồ bằng Draw.io. |
| README, worklog và hồ sơ nộp GitHub (`README.md`, `docs/worklog.md`, `docs/submission.md`) | ChatGPT (Codex) | Đọc Student Project Guide & Evaluation Rubric, đối chiếu với báo cáo tuần 1 và điều chỉnh cấu trúc repo | Đối chiếu lại với báo cáo `report/BaoCaoweek1.docx` và ảnh trong `evidence/week1/<MSSV>/`; hai thành viên tự kiểm tra lại ngày thực hành, Account ID, minh chứng và hướng dẫn trên lab của mình. |
| Tuần 2 – Xây dựng dbt Models, Data Quality Tests và Infrastructure Scripts (`dbt/`, `infra/`) | ChatGPT | Gợi ý cấu trúc 3 tầng dbt (`stg_*`, `int_*`, `mart_*`), viết Generic/Singular Tests, hỗ trợ tạo scripts cài đặt/chạy dbt và xử lý xung đột thư viện Python trên CloudShell | Hai thành viên tự điều chỉnh SQL theo schema thực tế của bộ dữ liệu Olist, cô lập môi trường bằng `~/dbt-venv`, trực tiếp chạy `dbt debug` và `dbt build` trên hai tài khoản AWS Learner Lab (`PASS=33`, sau đó chốt `PASS=37`) và kiểm chứng kết quả trên Athena. |
| Tuần 3 – Kế hoạch tích hợp, triển khai S3 Docs, Scheduled Runs, IaC & CI (`infra/deploy_docs.sh`, `infra/scheduled_dbt_run.sh`, `infra/iac/`, `.github/workflows/dbt_ci.yml`) | Gemini / ChatGPT | Lập kế hoạch Tuần 3 bám sát giới hạn Learner Lab, hỗ trợ viết script deploy dbt Docs (`--static` + Presigned URL), script cron đẩy CloudWatch Logs, CloudFormation template và workflow GitHub Actions CI | Huy tự chạy tái lập `dbt build` (`PASS=37`), deploy `index.html` lên S3 Docs Bucket và kiểm tra bảo mật S3/IAM/Glue/Athena bằng AWS CLI. Chung tự điều chỉnh `template.yaml` (dùng `LabInstanceProfile`, SSM, CloudWatch Agent), triển khai stack `aws-dbt-week3-automation` thành công trên tài khoản `0158-0352-7569` và kiểm tra CI. |
| Tuần 3 – Rà soát tài liệu, tạo `docs/security_review.md` và cập nhật sơ đồ kiến trúc (`README.md`, `docs/worklog.md`, `architecture/`) | Antigravity (Gemini) | Đối chiếu toàn bộ repo với Rubric và yêu cầu Tuần 3, tạo `docs/security_review.md`, cập nhật `README.md`, `docs/worklog.md`, `cost/README.md` và xuất sơ đồ kiến trúc cập nhật | Hai thành viên kiểm tra lại toàn bộ đường dẫn file, số liệu `PASS=37`, thông tin tài khoản, Resource Tags và rà soát qua Pull Request trước khi merge vào `main`. |

> Ghi chú: Trong tuần tiếp theo, mỗi thành viên bổ sung thêm các lần sử dụng AI đáng kể khác, tên file liên quan, phần đã tự sửa và cách kiểm tra kết quả.

| Thành viên (MSSV) | Trách nhiệm chính (Tuần 1–3) | Tổng giờ thực tế (Tuần 1–3 / 4 tuần) | Chữ ký khi nộp |
|---|---|---:|---|
| Nguyễn Bảo Huy (24110020) | Trưởng nhóm (Data & Docs): kiến trúc, Intermediate/Marts models, dbt Docs S3, Security Review, báo cáo & tài liệu | 25,5 / ... giờ | |
| Huỳnh Viết Chung (24110009) | Thành viên (Cloud & Infra): hạ tầng AWS, Staging models & tests, EC2/Cron/CloudWatch, CloudFormation IaC, GitHub CI | 25,5 / ... giờ | |

Khi nộp, hai thành viên xác nhận phần đã tự thực hiện trong Learner Lab, đối chiếu tổng giờ với worklog và ghi nguồn bên ngoài đã sử dụng.
