# Infrastructure & Automation (`infra/`)

Thư mục lưu mẫu IaC (CloudFormation / SAM / Terraform) và các script triển khai, cấu hình CloudWatch, kiểm thử cũng như dọn dẹp tài nguyên AWS theo tiêu chí **Automation & Reproducibility (10đ)** và **Security & Lab Compliance (10đ)**.

## Quy ước bắt buộc
- Triển khai tại Region `us-east-1` (hoặc `us-west-2`), sử dụng `LabRole` / `LabInstanceProfile`.
- Không commit credentials, `.env`, `*.pem`, `*.ppk` hoặc `profiles.yml`.
- Cung cấp hướng dẫn chạy lại và xóa tài nguyên từ đầu trong `README.md`.
