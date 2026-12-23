# Security Review – Week 3

Rà soát bảo mật hệ thống **AWS dbt Analytics Engineering** trên môi trường **AWS Academy Learner Lab** (`us-east-1`).

## Tổng hợp kết quả kiểm tra

| Hạng mục | Nội dung kiểm tra | Trạng thái | Minh chứng |
|---|---|---|---|
| **Amazon S3** | Cả 4 buckets (`raw`, `results`, `marts`, `docs`) đều bật **Block all public access (On)** và **Default encryption (SSE-S3 / AES256)**. Truy cập dbt Docs sử dụng **Presigned URL** có thời hạn 24h thay vì mở public bucket. | Đạt | `evidence/week3/24110020/04_security_s3.png` |
| **AWS IAM** | Không tạo mới IAM User hoặc IAM Role. Toàn bộ dịch vụ sử dụng role mặc định của Learner Lab (`LabRole` cho Glue Crawler, `LabInstanceProfile` cho EC2, `voclabs` cho CloudShell). | Đạt | `evidence/week3/24110020/05_security_iam_repo.png` |
| **GitHub Repository** | Quét mã nguồn bằng `git grep -i "aws_secret_access_key"` xác nhận không lưu AWS Credentials, Access Key, GitHub Token hoặc `profiles.yml` cá nhân trong repo. | Đạt | `evidence/week3/24110020/05_security_iam_repo.png` |
| **AWS Glue & Athena** | Glue Crawler `olist-raw-crawler` hoạt động bằng `LabRole` (`READY`), quản lý `raw_ecommerce_db`. Athena Workgroup `primary` đã cấu hình cố định `OutputLocation` về S3 results bucket (`s3://dbt-athena-results-24110020-24110009/athena-results/`). | Đạt | `evidence/week3/24110020/06_security_glue_athena.png` |

## Ghi chú về giới hạn Learner Lab

- Môi trường Learner Lab giới hạn quyền tạo/chỉnh sửa IAM Policy và IAM Role mới, do đó nhóm áp dụng nguyên tắc tái sử dụng `LabRole` và `LabInstanceProfile` có sẵn, kết hợp kiểm soát truy cập ở mức S3 Bucket và không lưu khóa truy cập tĩnh (static credentials) trong mã nguồn.
