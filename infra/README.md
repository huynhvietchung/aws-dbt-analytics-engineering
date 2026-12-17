# Infrastructure & Automation (`infra/`)

Thư mục lưu mẫu IaC (CloudFormation / SAM / Terraform) và các script triển khai, cấu hình CloudWatch, kiểm thử cũng như dọn dẹp tài nguyên AWS theo tiêu chí **Automation & Reproducibility (10đ)** và **Security & Lab Compliance (10đ)**.

## Quy ước bắt buộc
- Triển khai tại Region `us-east-1` (hoặc `us-west-2`), sử dụng `LabRole` / `LabInstanceProfile`.
- Không commit credentials, `.env`, `*.pem`, `*.ppk` hoặc `profiles.yml`.
- Cung cấp hướng dẫn chạy lại và xóa tài nguyên từ đầu trong `README.md`.

## Week 2 - Hướng dẫn triển khai

### 1. Cài môi trường

Chạy tại thư mục gốc repository.

```bash
bash infra/setup_environment.sh
source ~/dbt-venv/bin/activate
dbt --version
```

Nếu thiếu GCC hoặc Python headers trên CloudShell Python 3.13.

```bash
sudo dnf install -y gcc python3.13-devel
```

Sau đó chạy lại script cài đặt.

### 2. Cấu hình Athena

Tạo thư mục profile.

```bash
mkdir -p ~/.dbt
cp infra/profiles.yml.example ~/.dbt/profiles.yml
```

Nếu đã có profile hoạt động, hãy giữ lại hoặc sao lưu trước khi copy.

Đặt đường dẫn S3 theo tài khoản AWS của từng thành viên.

```bash
export AWS_REGION="us-east-1"
export DBT_S3_STAGING_DIR="s3://YOUR-RESULTS-BUCKET/athena-results/"
export DBT_S3_DATA_DIR="s3://YOUR-MARTS-BUCKET/dbt-data/"
```

Thay tên bucket bằng bucket thực tế có quyền ghi.

### 3. Kiểm tra AWS

```bash
bash infra/check_aws.sh
```

### 4. Chạy pipeline

```bash
bash infra/run_dbt.sh
```

Script kiểm tra kết nối Athena và chạy các model, data tests.

### 5. Kiểm tra cú pháp script

```bash
bash -n infra/setup_environment.sh
bash -n infra/check_aws.sh
bash -n infra/run_dbt.sh
```

### Bảo mật

- Không commit AWS Access Key, Secret Key hoặc Session Token.
- Không commit GitHub Personal Access Token.
- Mỗi thành viên sử dụng tài nguyên AWS Learner Lab riêng.
- Kiểm tra chi phí AWS sau khi chạy pipeline.
