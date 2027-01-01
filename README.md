# AWS dbt Analytics Engineering

Đồ án Điện toán đám mây – HK1 2026–2027 (Đợt 2).

**Đề tài:** Analytics Engineering with dbt on Athena/Redshift.

Nhóm sử dụng Amazon Athena để truy vấn dữ liệu thương mại điện tử Olist trên Amazon S3, kết hợp AWS Glue và dbt Core để xây dựng quy trình biến đổi, kiểm thử và phân tích dữ liệu theo kiến trúc Staging → Intermediate → Marts.

## Thành viên nhóm

| Thành viên | Vai trò | Môi trường thực hành |
|---|---|---|
| Nguyễn Bảo Huy (24110020) | Trưởng nhóm, Data & Docs | Learner Lab cá nhân |
| Huỳnh Viết Chung (24110009) | Thành viên, Cloud & Infra | Learner Lab cá nhân |

Hai thành viên đều trực tiếp thực hành trên AWS. Mỗi tài khoản có tài nguyên, minh chứng và ngân sách riêng.

Đây là thông tin hiệu chỉnh cho câu mô tả một tài khoản tại mục 2.3 của [báo cáo tuần 1](report/BaoCaoweek1.docx).

## Công nghệ sử dụng

- Amazon S3
- AWS Glue Crawler & Data Catalog
- Amazon Athena
- AWS CloudShell
- AWS IAM (LabRole)
- dbt Core 1.12.8
- dbt Athena Adapter 1.11.3
- Python Virtual Environment
- SQL, YAML, Bash
- Git & GitHub (GitHub Actions CI)
- Amazon EC2 (Cron Scheduler), Amazon CloudWatch Logs và AWS CloudFormation (IaC)

## Cấu trúc thư mục (theo Rubric)

```text
aws-dbt-analytics-engineering/
├── .github/
│   └── workflows/
│       └── dbt_ci.yml
├── .gitignore
├── README.md
├── architecture/
│   ├── 01_architecture_diagram.png
│   └── AWS_architecture_diagram.drawio
├── dbt/
│   ├── README.md
│   ├── dbt_project.yml
│   ├── models/
│   │   ├── staging/
│   │   │   ├── stg_customers.sql
│   │   │   ├── stg_orders.sql
│   │   │   ├── stg_order_items.sql
│   │   │   └── stg_products.sql
│   │   ├── intermediate/
│   │   │   ├── int_order_details.sql
│   │   │   └── int_customer_orders.sql
│   │   └── marts/
│   │       ├── mart_daily_revenue.sql
│   │       ├── mart_product_performance.sql
│   │       └── mart_customer_summary.sql
│   └── tests/
│       ├── assert_non_negative_price.sql
│       ├── assert_unique_order_items.sql
│       └── assert_revenue_consistency.sql
├── infra/
│   ├── README.md
│   ├── setup_environment.sh
│   ├── check_aws.sh
│   ├── run_dbt.sh
│   ├── deploy_docs.sh
│   ├── scheduled_dbt_run.sh
│   ├── profiles.yml.example
│   └── iac/
│       ├── README.md
│       └── template.yaml
├── evidence/
│   ├── README.md
│   ├── week1/
│   │   ├── 24110009/
│   │   └── 24110020/
│   ├── week2/
│   │   ├── 24110009/
│   │   └── 24110020/
│   ├── week3/
│   │   ├── 24110009/
│   │   └── 24110020/
│   └── week4/
│       ├── 24110009/
│       └── 24110020/
├── cost/
│   ├── README.md
│   ├── week1_budget_24110009.png
│   ├── week1_budget_24110020.png
│   ├── week2_budget_24110009.png
│   ├── week2_budget_24110020.png
│   ├── week3_budget_24110009.png
│   ├── week3_budget_24110020.png
│   ├── week4_budget_24110009.jpg
│   └── week4_budget_24110020.png
├── report/
│   ├── BaoCaoweek1.docx
│   └── Final_Report.docx
└── docs/
    ├── worklog.md
    ├── ai-usage.md
    ├── security_review.md
    └── submission.md
```

## Kiến trúc hệ thống

[Sơ đồ kiến trúc](architecture/01_architecture_diagram.png) · [Bản chỉnh sửa Draw.io](architecture/AWS_architecture_diagram.drawio)

![AWS Architecture](architecture/01_architecture_diagram.png)

### Luồng xử lý dữ liệu

```text
Olist E-Commerce Dataset (CSV)
              |
              v
        Amazon S3 (Raw)
              |
              v
     AWS Glue Data Catalog
              |
              v
        Amazon Athena
              |
              v
      dbt Core (CloudShell)
              |
              v
        Staging Layer
              |
              v
      Intermediate Layer
              |
              v
         Marts Layer
              |
              v
    Amazon S3 / Athena Tables
```

### Trạng thái các thành phần

| Thành phần | Vai trò | Trạng thái |
|---|---|---|
| Amazon S3 | Lưu dữ liệu nguồn, kết quả truy vấn, dữ liệu phân tích và tài liệu | Đã triển khai hạ tầng |
| AWS Glue | Nhận diện schema và quản lý metadata | Hoàn thành |
| Amazon Athena | Truy vấn và kiểm chứng dữ liệu | Hoàn thành |
| AWS CloudShell | Môi trường cài đặt và thực thi dbt | Hoàn thành |
| dbt Core | Biến đổi và kiểm thử dữ liệu | Hoàn thành |
| dbt Docs | Tài liệu mô hình và Data Lineage Graph | Hoàn thành |
| Shell Scripts | Hỗ trợ thiết lập, tái lập môi trường, triển khai docs và chạy định kỳ | Hoàn thành |
| Amazon EC2 / Scheduled Runs | Tự động thực thi dbt theo lịch trên EC2 (`t3.micro`, `LabInstanceProfile`) | Hoàn thành |
| Amazon CloudWatch | Giám sát và lưu trữ log (`/aws-dbt/scheduled-runs`) | Hoàn thành |
| AWS CloudFormation (IaC) | Khởi tạo hạ tầng tự động trong giới hạn Learner Lab (`infra/iac/template.yaml`) | Hoàn thành |
| GitHub Actions CI | Tự động kiểm tra `dbt parse` và cú pháp shell script (`.github/workflows/dbt_ci.yml`) | Hoàn thành |
| S3 Docs Hosting | Lưu trữ tài liệu dbt tĩnh (`--static`) và truy cập qua Presigned URL | Hoàn thành |

## Tiến độ thực hiện

| Tuần | Nội dung | Trạng thái |
|---|---|---|
| Week 1 | Thiết kế kiến trúc, thiết lập AWS, S3, Glue, Athena và Resource Tags | Hoàn thành |
| Week 2 | Xây dựng dbt Models, Data Quality Tests, Data Lineage và Infrastructure Scripts | Hoàn thành phần chức năng cốt lõi |
| Week 3 | Tích hợp, bảo mật, tự động hóa và giám sát hệ thống | Hoàn thành |
| Week 4 | Kiểm thử tổng thể, đánh giá hiệu năng Athena, phân tích chi phí, cleanup và chuẩn bị demo | Hoàn thành |

## Week 1 – Architecture & AWS Foundation

### Nội dung thực hiện

- Thiết kế sơ đồ kiến trúc hệ thống trên Draw.io.
- Lựa chọn Amazon Athena thay cho Amazon Redshift để phù hợp với giới hạn Learner Lab.
- Tạo 4 S3 Buckets phục vụ raw, results, marts và docs.
- Tải bộ dữ liệu Olist E-Commerce lên Amazon S3.
- Cấu hình Glue Crawler `olist-raw-crawler`.
- Tạo database `raw_ecommerce_db` và nhận diện 4 bảng dữ liệu nguồn.
- Thực thi truy vấn kiểm thử trên Amazon Athena.
- Gắn Resource Tags và quản lý ngân sách AWS.
- Chuẩn hóa cấu trúc GitHub Repository theo Evaluation Rubric.

### Hướng dẫn tái lập tuần 1

1. Mở AWS Academy Learner Lab tại Region `us-east-1`.
2. Tạo 4 S3 Buckets cho `raw`, `results`, `marts`, `docs` với tên riêng theo từng tài khoản.
3. Bật Block Public Access, sử dụng mã hóa mặc định và gắn Resource Tags.
4. Tạo các prefix `orders/`, `order_items/`, `customers/`, `products/` trong raw bucket và tải CSV tương ứng.
5. Tạo Glue Database `raw_ecommerce_db` và Crawler `olist-raw-crawler` sử dụng `LabRole`.
6. Chạy Crawler và kiểm tra schema của 4 bảng nguồn.
7. Cấu hình Athena Query Result Location vào results bucket.
8. Thực thi truy vấn kiểm thử:

```sql
SELECT *
FROM raw_ecommerce_db.orders
LIMIT 10;
```

Kiểm tra thuộc tính bỏ qua dòng tiêu đề CSV nếu header xuất hiện như một dòng dữ liệu.

### Minh chứng tuần 1

- [S3 Buckets](evidence/week1/24110009/02_s3_buckets.png)
- [Resource Tags](evidence/week1/24110009/03_resource_tags.png)
- [Glue Crawler](evidence/week1/24110020/04_glue_crawler.png)
- [Athena Query Completed](evidence/week1/24110009/05_athena_completed.png)
- [Athena Query Results](evidence/week1/24110009/06_athena_orders_10_rows.png)
- [Báo cáo tuần 1](report/BaoCaoweek1.docx)

## Week 2 – Core Implementation & Testing

### Nội dung thực hiện

- Cài đặt dbt Core và Athena Adapter trên AWS CloudShell.
- Sử dụng Python Virtual Environment để hạn chế xung đột thư viện.
- Cấu hình dbt Project và kiểm tra kết nối Amazon Athena.
- Xây dựng 9 dbt Models theo kiến trúc 3 tầng.
- Xây dựng Generic Tests và Singular Tests để kiểm tra chất lượng dữ liệu.
- Thực thi `dbt build` và kiểm chứng kết quả trên Athena.
- Tạo dbt Docs và Data Lineage Graph.
- Xây dựng Infrastructure Scripts hỗ trợ tái lập hệ thống.
- Quản lý mã nguồn bằng Feature Branch, Pull Request và Merge trên GitHub.

### dbt Models

| Layer | Model | Chức năng |
|---|---|---|
| Staging | `stg_customers` | Chuẩn hóa dữ liệu khách hàng |
| Staging | `stg_orders` | Chuẩn hóa dữ liệu đơn hàng |
| Staging | `stg_order_items` | Chuẩn hóa chi tiết đơn hàng |
| Staging | `stg_products` | Chuẩn hóa dữ liệu sản phẩm |
| Intermediate | `int_order_details` | Tích hợp dữ liệu chi tiết đơn hàng |
| Intermediate | `int_customer_orders` | Tổng hợp thông tin đơn hàng theo khách hàng |
| Marts | `mart_daily_revenue` | Phân tích doanh thu theo ngày |
| Marts | `mart_product_performance` | Phân tích hiệu suất sản phẩm |
| Marts | `mart_customer_summary` | Tổng hợp hành vi mua hàng của khách hàng |

### Data Quality Tests

Các bài kiểm thử được sử dụng:

- `unique`: Kiểm tra tính duy nhất của dữ liệu.
- `not_null`: Kiểm tra dữ liệu bắt buộc không bị thiếu.
- `relationships`: Kiểm tra tính toàn vẹn giữa các bảng.
- `assert_non_negative_price`: Kiểm tra giá sản phẩm không âm.
- `assert_unique_order_items`: Kiểm tra trùng lặp chi tiết đơn hàng.
- `assert_revenue_consistency`: Kiểm tra tính nhất quán của doanh thu.

### Kết quả dbt build

Kết quả thực thi tái lập trên nhánh `main` được ghi nhận trong minh chứng tuần 3 (`01_repro_dbt_build.png`):

```text
PASS=37
WARN=0
ERROR=0
SKIP=0
TOTAL=37

Execution time: 45.49 seconds
```

| Thành phần | Số lượng |
|---|---:|
| Staging Models | 4 |
| Intermediate Models | 2 |
| Marts Models | 3 |
| Tổng dbt Models | 9 |
| SQL Views | 6 |
| SQL Tables | 3 |
| Tests thực thi thành công | 28 |
| Errors | 0 |

### Kết quả truy vấn Amazon Athena

Các bảng Marts được triển khai trong schema `olist_analytics`.

| Bảng | Số dòng ghi nhận |
|---|---:|
| `mart_daily_revenue` | 612 |
| `mart_product_performance` | 32.216 |
| `mart_customer_summary` | 93.358 |

Kết quả được kiểm chứng bằng các truy vấn phân tích doanh thu theo ngày, hiệu suất sản phẩm và tổng chi tiêu của khách hàng trên Amazon Athena.

### Infrastructure Scripts

| File | Chức năng |
|---|---|
| `setup_environment.sh` | Thiết lập môi trường Python và dbt |
| `check_aws.sh` | Kiểm tra môi trường và tài nguyên AWS |
| `run_dbt.sh` | Kiểm tra kết nối và thực thi dbt |
| `profiles.yml.example` | Cấu hình kết nối Athena mẫu |
| `README.md` | Hướng dẫn thiết lập và sử dụng |

Chi tiết tại [Infrastructure Documentation](infra/README.md).

### Quản lý mã nguồn

- Sử dụng Feature Branch để phát triển các chức năng riêng.
- Pull Request #1: Staging Models & Tests.
- Pull Request #2: AWS Setup Scripts & Instructions.
- Merge thành công hai Pull Request vào nhánh `main`.
- Đồng bộ mã nguồn GitHub với môi trường AWS CloudShell.
- Không lưu AWS Credentials hoặc GitHub Token trong repository.

### Phân công công việc tuần 2

| Thành viên | Công việc |
|---|---|
| Nguyễn Bảo Huy (24110020) | Cài đặt dbt, xây dựng Intermediate và Marts Models, kiểm thử dữ liệu, chạy dbt build, tạo Data Lineage Graph và thu thập minh chứng |
| Huỳnh Viết Chung (24110009) | Xây dựng Staging Models và Tests, thiết lập Infrastructure Scripts, quản lý GitHub, Pull Request và thu thập minh chứng |

Chi tiết thời gian thực hiện tại [Weekly Worklog](docs/worklog.md).

### Minh chứng tuần 2

- [Minh chứng Huỳnh Viết Chung – 24110009](evidence/week2/24110009/)
- [Minh chứng Nguyễn Bảo Huy – 24110020](evidence/week2/24110020/)

Nội dung minh chứng gồm:

- Cài đặt và kiểm tra phiên bản dbt.
- Kiểm tra kết nối bằng dbt debug.
- Kết quả thực thi dbt build.
- Kết quả truy vấn 3 bảng Marts trên Athena.
- dbt Data Lineage Graph.
- Infrastructure Scripts và GitHub Pull Requests.

## Hướng dẫn tái lập tuần 2

### 1. Clone Repository

Mở AWS CloudShell trong AWS Academy Learner Lab:

```bash
git clone https://github.com/huynhvietchung/aws-dbt-analytics-engineering.git

cd aws-dbt-analytics-engineering
```

Nếu đã clone repository:

```bash
git pull origin main
```

### 2. Thiết lập môi trường

Tham khảo hướng dẫn tại `infra/README.md` và sử dụng các script tương ứng.

```bash
bash infra/setup_environment.sh
```

Kích hoạt Python Virtual Environment theo hướng dẫn trong script.

Kiểm tra phiên bản:

```bash
dbt --version
```

### 3. Cấu hình kết nối Athena

Sử dụng file:

```text
infra/profiles.yml.example
```

Điều chỉnh cấu hình phù hợp với tài khoản Learner Lab cá nhân:

- AWS Region: `us-east-1`.
- S3 Query Result Location.
- S3 Data Location.
- Athena Workgroup.
- Database và Schema.
- Tên profile tương ứng trong `dbt_project.yml`.

Không commit file `profiles.yml` chứa cấu hình cá nhân lên GitHub.

Kiểm tra tên các bảng nguồn trong Glue Data Catalog có khớp với khai báo Sources của dbt hay không. Nếu dbt sử dụng các bảng `_csv_checked`, cần chuẩn bị các bảng tương ứng trước khi thực thi.

### 4. Kiểm tra và thực thi dbt

Sau khi kích hoạt môi trường và cấu hình profile:

```bash
cd dbt

dbt debug
dbt build
```

Có thể sử dụng các script trong thư mục `infra/` theo hướng dẫn tại `infra/README.md`.

### 5. Tạo dbt Docs

```bash
dbt docs generate
```

Kiểm tra tài liệu Models, Sources, Tests và Data Lineage Graph.

### 6. Kiểm chứng kết quả trên Athena

```sql
SELECT *
FROM olist_analytics.mart_daily_revenue
LIMIT 10;
```

```sql
SELECT *
FROM olist_analytics.mart_product_performance
LIMIT 10;
```

```sql
SELECT *
FROM olist_analytics.mart_customer_summary
LIMIT 10;
```

## Week 3 – Integration, Security & Automation

### Nội dung thực hiện

- Kiểm tra tái lập toàn bộ dbt Pipeline từ nhánh `main` trên hai tài khoản AWS Academy Learner Lab cá nhân và chốt số lượng tests chính thức (`PASS=37`: 9 models, 28 data tests).
- Xây dựng script `infra/deploy_docs.sh`, đóng gói tài liệu dbt tĩnh (`dbt docs generate --static`), tải `index.html` lên Amazon S3 Docs Bucket và cấp quyền truy cập tạm thời qua Presigned URL (24 giờ).
- Rà soát bảo mật toàn hệ thống: S3 (Block Public Access, SSE-S3/AES256), IAM (`LabRole` / `LabInstanceProfile`), quét secret trong GitHub repository, AWS Glue Crawler `olist-raw-crawler` và cố định `OutputLocation` trên Athena Workgroup `primary`.
- Xây dựng script `infra/scheduled_dbt_run.sh` và CloudFormation template `infra/iac/template.yaml` triển khai Amazon EC2 (`t3.micro`, `LabInstanceProfile`, Security Group chỉ mở egress, không mở inbound SSH), lập lịch chạy định kỳ bằng Cron (`0 2 * * *` UTC) và đẩy log thực thi lên Amazon CloudWatch Logs (`/aws-dbt/scheduled-runs`, retention 7 ngày).
- Thiết lập GitHub Actions CI (`.github/workflows/dbt_ci.yml`) tự động chạy `dbt parse` (không dùng AWS Credentials) và kiểm tra cú pháp shell scripts (`bash -n infra/*.sh`) cho mọi Push/Pull Request.
- Cập nhật sơ đồ kiến trúc hệ thống (`architecture/AWS_architecture_diagram.drawio`, `architecture/01_architecture_diagram.png`), `docs/security_review.md`, `docs/worklog.md`, `cost/README.md` và `docs/ai-usage.md`.

### Kết quả tái lập & triển khai

| Hạng mục | Chi tiết triển khai | Trạng thái |
|---|---|---|
| Tái lập `dbt build` trên `main` | 6 SQL Views + 3 SQL Tables + 28 Data Tests → `PASS=37, WARN=0, ERROR=0` (`45.49s` trên CloudShell `24110020`; xác nhận `PASS=37` trên EC2 `24110009`) | Hoàn thành |
| S3 Static dbt Docs | `dbt docs generate --static` → `s3://dbt-athena-docs-24110020-24110009/index.html` (`2.5 MB`) + Presigned URL 24h | Hoàn thành |
| CloudFormation IaC | Stack `aws-dbt-week3-automation` (`CREATE_COMPLETE`) trên tài khoản `0158-0352-7569`, gắn tags `Project`/`Owner` | Hoàn thành |
| EC2 + Cron Scheduler | `i-049ed81c080da0f7e` (`t3.micro`, Amazon Linux 2023, `LabInstanceProfile`, quản lý qua SSM, cron hàng ngày `02:00 UTC`) | Hoàn thành |
| CloudWatch Logs | Log group `/aws-dbt/scheduled-runs` (retention 7 ngày), xác nhận log chạy định kỳ thành công từ EC2 | Hoàn thành |
| GitHub Actions CI | Workflow `dbt CI` tự động kiểm tra `dbt parse` và `bash -n infra/*.sh` trên `main` và Pull Request | Hoàn thành |

### Rà soát bảo mật (Security Review)

| Hạng mục | Kết quả kiểm tra | Trạng thái |
|---|---|---|
| Amazon S3 | Cả 4 buckets (`raw`, `results`, `marts`, `docs`) bật Block Public Access (`On`) và mã hóa mặc định SSE-S3 (`AES256`); xem dbt Docs bằng Presigned URL 24h | Đạt |
| AWS IAM | Không tạo mới IAM User/Role; tái sử dụng `LabRole` (Glue), `LabInstanceProfile` (EC2) và `voclabs` (CloudShell) | Đạt |
| GitHub Repository | Quét `git grep -i "aws_secret_access_key"` sạch; không lưu credentials, token hay `profiles.yml` cá nhân | Đạt |
| AWS Glue & Athena | Crawler `olist-raw-crawler` dùng `LabRole` (`READY`); Athena Workgroup `primary` cố định `OutputLocation` về bucket `results` | Đạt |
| EC2 Security Group | Chỉ cho phép outbound traffic (egress-only), đóng hoàn toàn inbound SSH; quản trị qua AWS Systems Manager (SSM) | Đạt |

Chi tiết đầy đủ tại [Security Review](docs/security_review.md).

### Scripts, IaC & CI bổ sung tuần 3

| File | Chức năng |
|---|---|
| `infra/deploy_docs.sh` | Build `dbt docs --static`, tải `index.html` lên S3 Docs Bucket và tạo Presigned URL 24h |
| `infra/scheduled_dbt_run.sh` | Kiểm tra profile, chạy `dbt debug`/`dbt build` và đẩy trạng thái log lên CloudWatch Logs |
| `infra/iac/template.yaml` | CloudFormation template khởi tạo Log Group, egress-only Security Group và EC2 `t3.micro` + Cron + CloudWatch Agent |
| `infra/iac/README.md` | Hướng dẫn deploy, kiểm chứng kết quả và cleanup stack CloudFormation trong giới hạn Learner Lab |
| `.github/workflows/dbt_ci.yml` | GitHub Actions CI kiểm tra `dbt parse` không cần credentials và kiểm tra cú pháp `infra/*.sh` |

Chi tiết triển khai IaC tại [IaC Documentation](infra/iac/README.md).

### Quản lý mã nguồn

- Phát triển song song trên 2 nhánh tính năng và hợp nhất qua Pull Request:
  - Pull Request #5 (`feat/week3-docs-security`): Triển khai S3 Docs, rà soát bảo mật, cập nhật sơ đồ kiến trúc và tài liệu.
  - Pull Request #6 (`feat/week3-automation-iac`): Scheduled runner, CloudFormation IaC (`template.yaml`), hướng dẫn triển khai và GitHub Actions CI.
- Merge thành công PR #5 và PR #6 vào nhánh `main`.
- Kích hoạt kiểm tra tự động bằng GitHub Actions CI (`.github/workflows/dbt_ci.yml`).

### Phân công công việc tuần 3

| Thành viên | Công việc |
|---|---|
| Nguyễn Bảo Huy (24110020) | Kiểm tra tái lập `dbt build` (`PASS=37`), viết `infra/deploy_docs.sh`, triển khai dbt Docs tĩnh lên S3 + Presigned URL, rà soát bảo mật S3/IAM/Repo/Glue/Athena, cập nhật sơ đồ Draw.io, `README.md`, `docs/security_review.md` và `docs/worklog.md` |
| Huỳnh Viết Chung (24110009) | Kiểm tra tái lập từ `main`, viết `infra/scheduled_dbt_run.sh`, triển khai EC2 (`t3.micro`, `LabInstanceProfile`) + Cron + CloudWatch Logs (`/aws-dbt/scheduled-runs`), xây dựng CloudFormation IaC (`infra/iac/`) và thiết lập GitHub Actions CI |

Chi tiết giờ công và nhật ký thực hành tại [Weekly Worklog](docs/worklog.md).

### Minh chứng tuần 3

- [Security Review](docs/security_review.md)
- [IaC Deployment Notes](infra/iac/README.md)
- [Minh chứng Nguyễn Bảo Huy – 24110020](evidence/week3/24110020/):
  - [Tái lập dbt build (`PASS=37`)](evidence/week3/24110020/01_repro_dbt_build.png)
  - [S3 Docs Bucket (`index.html`)](evidence/week3/24110020/02_s3_docs_bucket.png)
  - [Giao diện dbt Docs & Lineage mở từ S3](evidence/week3/24110020/03_s3_dbt_docs_ui.png)
  - [Rà soát bảo mật S3 (Block Public Access & AES256)](evidence/week3/24110020/04_security_s3.png)
  - [Rà soát IAM (`LabRole`) & quét secret GitHub repo](evidence/week3/24110020/05_security_iam_repo.png)
  - [Rà soát Glue Crawler & Athena Workgroup `primary`](evidence/week3/24110020/06_security_glue_athena.png)
- [Minh chứng Huỳnh Viết Chung – 24110009](evidence/week3/24110009/):
  - [Cấu hình Cron Scheduler & biến môi trường SSM trên EC2](evidence/week3/24110009/01-cron-schedule-and-ssm.jpg)
  - [CloudFormation `CREATE_COMPLETE`, EC2 `t3.micro` & CloudWatch Logs (`PASS=37`)](evidence/week3/24110009/02-aws-ec2-cloudwatch-pass37.jpg)
  - [Kết quả chạy `dbt build` baseline trên CloudShell (`PASS=20`)](evidence/week3/24110009/03-dbt-local-baseline-pass20.jpg)

## Hướng dẫn tái lập tuần 3

### 1. Tái lập `dbt build` từ nhánh `main`

```bash
git pull origin main
bash infra/setup_environment.sh
source "$HOME/dbt-venv/bin/activate"
bash infra/check_aws.sh
bash infra/run_dbt.sh
```

Xác nhận kết quả tổng kết đạt `PASS=37, WARN=0, ERROR=0`.

### 2. Triển khai dbt Docs tĩnh lên Amazon S3

```bash
bash infra/deploy_docs.sh <ten-s3-docs-bucket-cua-ban> us-east-1
```

Mở Presigned URL (có hiệu lực 24 giờ) được in ra ở terminal trên trình duyệt để kiểm tra tài liệu mô hình và Data Lineage Graph mà không cần mở public bucket.

### 3. Triển khai Scheduled Runs (EC2 + Cron + CloudWatch) bằng CloudFormation

Chọn Default VPC và một Public Subnet tại `us-east-1`, sau đó chạy:

```bash
aws cloudformation deploy \
  --template-file infra/iac/template.yaml \
  --stack-name aws-dbt-week3-automation \
  --capabilities CAPABILITY_IAM \
  --parameter-overrides VpcId=<vpc-id> SubnetId=<subnet-id>
```

Sau khi stack đạt `CREATE_COMPLETE`, kiểm tra log thực thi tại CloudWatch Log Group `/aws-dbt/scheduled-runs`.

### 4. Rà soát bảo mật & dọn dẹp stack IaC

Kiểm tra nhanh không lộ secret trong repo và xóa stack sau khi hoàn tất phiên thực hành để bảo toàn ngân sách Learner Lab:

```bash
git grep -i "aws_secret_access_key" || echo "Clean: No secrets found"
aws cloudformation delete-stack --stack-name aws-dbt-week3-automation --region us-east-1
aws cloudformation wait stack-delete-complete --stack-name aws-dbt-week3-automation --region us-east-1
```

## Week 4 – Final Testing, Cost & Demo

### Nội dung thực hiện

- Kiểm thử tổng thể pipeline `dbt build` trên cả hai môi trường: **AWS CloudShell** (`24110020`) và **Amazon EC2** (`24110009`), cùng xác nhận **`PASS=37, WARN=0, ERROR=0`** (9 models, 28 data quality tests).
- Đo thời gian thực thi (`TotalExecutionTimeInMillis`) và dung lượng quét (`DataScannedInBytes`) của Amazon Athena trên 3 bảng Marts (`mart_daily_revenue`, `mart_product_performance`, `mart_customer_summary`).
- Tổng hợp báo cáo chi phí 4 tuần cho cả hai tài khoản Learner Lab (`0158-0352-7569` và `5489-4987-0838`) trong [cost/README.md](cost/README.md).
- Thực hiện cleanup tài nguyên kèm bằng chứng trước/sau: dừng EC2 `i-049ed81c080da0f7e` (`24110009`), xóa sạch Glue Crawler `olist-raw-crawler`, 2 Glue Databases và 4 S3 Buckets (`24110020`), bấm **End Lab**.
- Tổng hợp Worklog đủ 4 tuần (`34 giờ/thành viên`) tại [docs/worklog.md](docs/worklog.md) và cập nhật [docs/ai-usage.md](docs/ai-usage.md) có xác nhận của hai thành viên.

### Kết quả kiểm thử tổng thể & hiệu năng Athena

- **CloudShell (`24110020` – `5489-4987-0838`):** `PASS=37, WARN=0, ERROR=0` trong **`50.22 giây`**.
- **EC2 `i-049ed81c080da0f7e` (`24110009` – `0158-0352-7569`):** `PASS=37, WARN=0, ERROR=0` trong **`50.94 giây`**.

| Truy vấn | Bảng Marts (`olist_analytics`) | Dung lượng quét (`24110020`) | Thời gian 3 lần chạy (ms) | Trung bình (ms) |
|---|---|---:|---|---:|
| **Q1** – Doanh thu theo ngày (`TOP 10`) | `mart_daily_revenue` (612 dòng) | `4.98 KB` (`5,098 B`) | `588`, `555`, `496` | **546.3 ms** |
| **Q2** – Hiệu suất sản phẩm (`TOP 10`) | `mart_product_performance` (32.216 dòng) | `748.84 KB` (`766,815 B`) | `688`, `1080`, `600` | **789.3 ms** |
| **Q3** – Phân khúc khách hàng (`GROUP BY`) | `mart_customer_summary` (93.358 dòng) | `269.51 KB` (`275,979 B`) | `705`, `759`, `907` | **790.3 ms** |

*(Tài khoản `24110009` đo từ EC2 cũng ghi nhận mức tương đương: `Q1: 2.50 KB / 553.7 ms`, `Q2: 112.48 KB / 714.7 ms`, `Q3: 269.61 KB / 674.0 ms`, 100% `SUCCEEDED`.)*

### Chi phí cuối kỳ & Cleanup

| Tài khoản | Ngân sách đã dùng (4 tuần) | Trạng thái Cleanup |
|---|---|---|
| Huỳnh Viết Chung (`24110009` – `0158-0352-7569`) | `$0.30 / $50.00` *(Lab Budget)* | Đã Stop EC2 `i-049ed81c080da0f7e` & kiểm kê tài nguyên còn lại |
| Nguyễn Bảo Huy (`24110020` – `5489-4987-0838`) | `$0.06` *(Console)* / `$0.10 / $50.00` *(Lab Budget)* | Đã xóa sạch Glue Crawler, 2 Glue DBs & 4 S3 Buckets (`Clean: 0 project buckets`) |

Chi tiết bảng theo dõi chi phí 4 tuần và ảnh chụp tại [Cost Management](cost/README.md).

### Minh chứng tuần 4

- [Video Demo hệ thống (≤ 10 phút, Google Drive – 04:54)](https://drive.google.com/file/d/1JGAD6EhzavA1RGrqUDUJPBSQ9SE8Wi-8/view?usp=drivesdk)
- [Minh chứng Nguyễn Bảo Huy – 24110020](evidence/week4/24110020/):
  - [Kết quả `dbt build` trên CloudShell (`PASS=37`, `50.22s`)](evidence/week4/24110020/01_cloudshell_dbt_build.png)
  - [Đo thời gian chạy & dung lượng quét Athena (Q1–Q3)](evidence/week4/24110020/02_athena_query_metrics.png)
  - [Chi phí AWS Console Home (`$0.06`)](evidence/week4/24110020/03_cost_24110020.png)
  - [Ngân sách Vocareum Learner Lab (`$0.10 / $50`)](evidence/week4/24110020/04_lab_budget_24110020.png)
  - [Trạng thái tài nguyên trước Cleanup](evidence/week4/24110020/05_before_cleanup_24110020.png)
  - [Xác nhận sạch tài nguyên S3/Glue sau Cleanup](evidence/week4/24110020/06_after_cleanup_24110020.png)
- [Minh chứng Huỳnh Viết Chung – 24110009](evidence/week4/24110009/):
  - [EC2 Running](evidence/week4/24110009/01-ec2-running.jpg) · [CloudShell `dbt build`](evidence/week4/24110009/02-cloudshell-dbt-build.jpg) · [EC2 `dbt build` (`PASS=37`)](evidence/week4/24110009/03-ec2-dbt-build.jpg)
  - [Athena Query Metrics](evidence/week4/24110009/04-athena-metrics.jpg) · [Cost Explorer](evidence/week4/24110009/07-cost-explorer-estimated.jpg) · [Lab Budget (`$0.30 / $50`)](evidence/week4/24110009/12-lab-budget.jpg)
  - [EC2 Stopped](evidence/week4/24110009/10-ec2-stopped.jpg) · [Tài nguyên còn lại](evidence/week4/24110009/11-remaining-resources.jpg)

## Quản lý tài nguyên và bảo mật

### AWS Academy Learner Lab

| Thuộc tính | Giá trị |
|---|---|
| AWS Region | `us-east-1` |
| Ngân sách | 50 USD/thành viên |
| IAM Role | `LabRole` |
| EC2 Instance Profile | `LabInstanceProfile` |
| Project Tag | `Analytics-Engineering-dbt` |
| Owner Tag | `24110009-24110020` |

### Nguyên tắc bảo mật

- Sử dụng IAM Role có sẵn của Learner Lab.
- Không tạo IAM User hoặc IAM Role mới.
- Không lưu AWS Credentials, Access Keys hoặc GitHub Token lên repository.
- Bật S3 Block Public Access và mã hóa mặc định.
- Sử dụng cấu hình riêng cho từng tài khoản AWS.
- Theo dõi ngân sách và tài nguyên sau mỗi phiên thực hành.

## Kết thúc phiên và dọn tài nguyên

- Lưu hình ảnh minh chứng và kết quả thực thi sau mỗi phiên.
- Kiểm tra Glue Crawler và Athena Queries đã kết thúc.
- Dừng EC2 khi không sử dụng nếu đã triển khai.
- Kiểm tra EBS và các tài nguyên còn phát sinh chi phí.
- Thực hiện End Lab sau mỗi phiên thực hành.
- Khi kết thúc đồ án, sao lưu dữ liệu, mã nguồn và tài liệu cần nộp.
- Tắt lịch chạy, kết thúc EC2, kiểm tra các EBS Volumes còn lại.
- Xóa Glue Crawler, Tables và Database dành riêng cho đồ án.
- Xóa dữ liệu, phiên bản đối tượng và delete markers nếu có trước khi xóa S3 Buckets.
- Không xóa các IAM Roles có sẵn của Learner Lab.
- Lưu minh chứng trước và sau cleanup, báo cáo Cost Explorer theo từng tài khoản.
- Nếu quyền truy cập Cost Explorer bị giới hạn, ghi rõ thời điểm và giới hạn kiểm tra.

## AI hỗ trợ

Nhóm sử dụng AI để hỗ trợ:

- Nghiên cứu kiến trúc và dịch vụ AWS.
- Phân chia công việc theo từng tuần.
- Hướng dẫn xây dựng dbt Models và Data Quality Tests.
- Hỗ trợ xây dựng Infrastructure Scripts.
- Xử lý lỗi Python, dbt và GitHub.
- Tổng hợp tài liệu, báo cáo và hình ảnh minh chứng.

Hai thành viên trực tiếp triển khai, kiểm thử, điều chỉnh mã nguồn và chịu trách nhiệm đối với kết quả thực hiện.

Chi tiết tại [AI Usage Documentation](docs/ai-usage.md).

## Tài liệu và theo dõi tiến độ

| Tài liệu | Liên kết |
|---|---|
| Sơ đồ kiến trúc | [Architecture](architecture/) |
| Mã nguồn dbt | [dbt Documentation](dbt/README.md) |
| Hướng dẫn triển khai | [Infrastructure](infra/README.md) |
| Hướng dẫn IaC (Week 3) | [IaC Documentation](infra/iac/README.md) |
| Rà soát bảo mật (Week 3) | [Security Review](docs/security_review.md) |
| Hình ảnh minh chứng | [Evidence](evidence/) |
| Nhật ký thực hành | [Weekly Worklog](docs/worklog.md) |
| Khai báo sử dụng AI | [AI Usage](docs/ai-usage.md) |
| Checklist nộp bài | [Submission Checklist](docs/submission.md) |
| Báo cáo đồ án | [Reports](report/) |
| Quản lý chi phí | [Cost Management](cost/) |
| Video demo (≤ 10 phút) | [Demo Video (Google Drive – 04:54)](https://drive.google.com/file/d/1JGAD6EhzavA1RGrqUDUJPBSQ9SE8Wi-8/view?usp=drivesdk) |

---

AWS dbt Analytics Engineering

Nguyễn Bảo Huy – 24110020

Huỳnh Viết Chung – 24110009

Điện toán đám mây – HK1 2026–2027
