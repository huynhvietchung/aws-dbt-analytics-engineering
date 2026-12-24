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
├── cost/
│   ├── README.md
│   ├── week1_budget_24110009.png
│   ├── week1_budget_24110020.png
│   ├── week2_budget_24110009.png
│   └── week2_budget_24110020.png
├── report/
│   └── BaoCaoweek1.docx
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
| Week 4 | Kiểm thử tổng thể, phân tích chi phí, cleanup, báo cáo và demo | Chưa thực hiện |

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

### Kế hoạch & Kết quả thực hiện

- Tích hợp và kiểm thử tái lập toàn bộ dbt Pipeline từ `main` (`PASS=37`: 9 models, 28 data tests).
- Kiểm tra khả năng tái lập hệ thống trên hai tài khoản Learner Lab.
- Triển khai Scheduled Runs cho dbt trên Amazon EC2 (`t3.micro`, `LabInstanceProfile`) với cron.
- Tích hợp Amazon CloudWatch Logs (`/aws-dbt/scheduled-runs`) để giám sát và lưu trữ log.
- Triển khai dbt Docs tĩnh (`--static`) lên Amazon S3 Docs Bucket qua `infra/deploy_docs.sh` và chia sẻ bằng Presigned URL (24h).
- Rà soát bảo mật S3 (Block Public Access, SSE-S3/AES256), IAM (`LabRole` / `LabInstanceProfile`), GitHub repo, Glue và Athena Workgroup `primary`.
- Hoàn thiện Infrastructure Scripts và IaC trong giới hạn Learner Lab.
- Cập nhật sơ đồ kiến trúc, tài liệu và hình ảnh minh chứng.

### Tài liệu & Minh chứng tuần 3

- [Security Review](docs/security_review.md)
- [Minh chứng 24110020](evidence/week3/24110020/)
- [Minh chứng 24110009](evidence/week3/24110009/)

## Week 4 – Final Testing, Cost & Demo

### Kế hoạch thực hiện

- Kiểm thử toàn bộ hệ thống.
- Đánh giá chất lượng dữ liệu và khả năng tái lập.
- Tổng hợp chi phí AWS của từng thành viên.
- Dọn dẹp tài nguyên và lưu minh chứng cleanup.
- Hoàn thiện báo cáo cuối kỳ.
- Chuẩn bị kịch bản và video demo không quá 10 phút.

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
| Kịch bản demo | *Kế hoạch tuần 4* |

---

AWS dbt Analytics Engineering

Nguyễn Bảo Huy – 24110020

Huỳnh Viết Chung – 24110009

Điện toán đám mây – HK1 2026–2027
