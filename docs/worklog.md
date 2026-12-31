# WEEK 2 – CORE IMPLEMENTATION & TESTING

## 1. Nội dung thực hiện tuần 2

- Kế thừa cơ sở hạ tầng Amazon S3, AWS Glue và Amazon Athena đã triển khai trong tuần 1.
- Cài đặt dbt Core 1.12.8 và Athena Adapter 1.11.3 trên AWS CloudShell, sử dụng Python Virtual Environment để hạn chế xung đột thư viện.
- Cấu hình dbt Project, profiles.yml và kiểm tra kết nối Amazon Athena bằng dbt debug.
- Xây dựng 9 dbt Models theo kiến trúc ba tầng:
  - Staging: stg_customers, stg_orders, stg_order_items, stg_products.
  - Intermediate: int_order_details, int_customer_orders.
  - Marts: mart_daily_revenue, mart_product_performance, mart_customer_summary.
- Xây dựng Data Quality Tests gồm unique, not_null, relationships và các Singular Tests tùy chỉnh.
- Thực thi dbt build, tạo dbt Docs, Data Lineage Graph và kiểm chứng kết quả trên Amazon Athena.
- Xây dựng các script hỗ trợ thiết lập môi trường, kiểm tra AWS và thực thi dbt trong thư mục infra/.
- Quản lý mã nguồn bằng Feature Branch, Pull Request và Merge trên GitHub.
- Thu thập hình ảnh minh chứng và tổng hợp báo cáo tuần 2.

## 2. Kết quả đạt được

- Kết nối thành công dbt với Amazon Athena.
- Hoàn thiện 9 dbt Models gồm 4 Staging, 2 Intermediate và 3 Marts Models.
- Triển khai thành công 6 SQL Views và 3 SQL Tables.
- Thực thi thành công 24 Data Quality Tests tại thời điểm ghi nhận minh chứng.
- Kết quả dbt build: PASS=33, WARN=0, ERROR=0, SKIP=0, TOTAL=33.
- Thời gian thực thi dbt build: 45,66 giây.
- Tạo thành công dbt Data Lineage Graph.
- Hoàn thiện bộ Infrastructure Scripts và tài liệu hướng dẫn tái lập môi trường.
- Merge thành công Pull Request #1 và Pull Request #2 vào nhánh main.

### Kết quả các bảng Marts

| Bảng dữ liệu | Số dòng ghi nhận | Chức năng |
|---|---:|---|
| mart_daily_revenue | 612 | Phân tích doanh thu theo ngày |
| mart_product_performance | 32.216 | Phân tích hiệu suất sản phẩm |
| mart_customer_summary | 93.358 | Tổng hợp hành vi mua hàng của khách hàng |

Các bảng được kiểm chứng trên Amazon Athena trong schema `olist_analytics`. (Số lượng tests trên phiên bản `main` đã được chạy lại và chốt ở Tuần 3 với kết quả `PASS=37`: 9 models, 28 data tests.)

## 3. Phân công công việc (Weekly Worklog)

| Thành viên (MSSV) | Vai trò | Chi tiết công việc thực hiện | Tổng giờ |
|---|---|---|---:|
| Nguyễn Bảo Huy (24110020) | Trưởng nhóm (Data & Docs) | **1,5 giờ** – Cài đặt dbt Core, Athena Adapter, cấu hình và kiểm tra kết nối Athena.<br>**2 giờ** – Xây dựng 2 Intermediate Models, tích hợp dữ liệu từ Staging Layer.<br>**2 giờ** – Xây dựng 3 Marts Models phục vụ phân tích doanh thu, sản phẩm và khách hàng.<br>**1,5 giờ** – Xây dựng Data Quality Tests, thực thi dbt build và kiểm chứng kết quả trên Athena.<br>**1,5 giờ** – Tạo dbt Docs, Data Lineage Graph, thu thập 8 hình ảnh minh chứng và tổng hợp kết quả. | **8,5 giờ** |
| Huỳnh Viết Chung (24110009) | Thành viên (Cloud & Infra) | **1,5 giờ** – Thiết lập môi trường AWS CloudShell, cấu hình và kiểm tra kết nối dbt với Athena.<br>**2 giờ** – Xây dựng 4 Staging Models, khai báo Sources và chuẩn hóa dữ liệu.<br>**1,5 giờ** – Xây dựng và kiểm tra 16 Data Quality Tests thuộc Staging Layer.<br>**2 giờ** – Xây dựng Infrastructure Scripts, cấu hình mẫu và tài liệu hướng dẫn triển khai.<br>**1,5 giờ** – Quản lý GitHub, tạo và merge Pull Request, đồng bộ mã nguồn và tổng hợp minh chứng. | **8,5 giờ** |

**Tổng thời gian của nhóm: 17 giờ công** (Huy 8,5 giờ và Chung 8,5 giờ).

Thời gian phân bổ theo từng công việc là số liệu tổng hợp dự kiến, cần đối chiếu với thời gian thực hành thực tế của từng thành viên.

<details>
<summary>Minh chứng tuần 2, công việc và cách xử lý</summary>

Các thành viên thực hiện công việc trên hai tài khoản AWS Academy Learner Lab cá nhân. Minh chứng được tổ chức theo MSSV tại thư mục evidence/week2/.

| Thành viên | Công việc | Giờ | Dịch vụ / tài nguyên | Minh chứng liên quan | Vấn đề và cách xử lý |
|---|---|---:|---|---|---|
| Huy | Cài đặt dbt và kiểm tra kết nối | 1,5 | CloudShell, Python, Athena | [Minh chứng Huy](../evidence/week2/24110020/) | Xung đột thư viện click với AWS SAM CLI. Sử dụng Python Virtual Environment để cô lập môi trường dbt. |
| Huy | Xây dựng Intermediate Models | 2 | dbt, Athena, SQL | [Intermediate Models](../dbt/models/intermediate/) | Kiểm tra khóa liên kết giữa đơn hàng, khách hàng và sản phẩm để hạn chế sai lệch dữ liệu. |
| Huy | Xây dựng Marts Models | 2 | dbt, Athena, S3 | [Marts Models](../dbt/models/marts/) | Tổng hợp dữ liệu theo ngày, sản phẩm và khách hàng; kiểm tra kết quả tính toán. |
| Huy | Kiểm thử và thực thi dbt build | 1,5 | dbt, Athena | [Data Quality Tests](../dbt/tests/), [Minh chứng](../evidence/week2/24110020/) | Kiểm tra tính toàn vẹn dữ liệu, giá trị NULL, trùng lặp và tính nhất quán doanh thu. Kết quả build PASS=33, ERROR=0. |
| Huy | Tạo tài liệu và tổng hợp minh chứng | 1,5 | dbt Docs, GitHub | [Minh chứng Huy](../evidence/week2/24110020/) | Tạo Data Lineage Graph, đối chiếu kết quả truy vấn và tổng hợp 8 hình ảnh minh chứng. |
| Chung | Thiết lập môi trường dbt | 1,5 | CloudShell, Athena, IAM LabRole | [Minh chứng Chung](../evidence/week2/24110009/) | Điều chỉnh cấu hình kết nối và tên S3 Buckets phù hợp với tài khoản Learner Lab cá nhân. |
| Chung | Xây dựng Staging Models | 2 | dbt, Athena, Glue, SQL | [Staging Models](../dbt/models/staging/) | Chuẩn hóa kiểu dữ liệu, tên cột và xử lý dữ liệu CSV nguồn. |
| Chung | Xây dựng Staging Tests | 1,5 | dbt, Athena | [Pull Request #1](https://github.com/huynhvietchung/aws-dbt-analytics-engineering/pull/1) | Kiểm tra tính duy nhất, dữ liệu NULL và quan hệ giữa các bảng nguồn. |
| Chung | Xây dựng Infrastructure Scripts | 2 | Bash, CloudShell, Python | [Infrastructure](../infra/), [Pull Request #2](https://github.com/huynhvietchung/aws-dbt-analytics-engineering/pull/2) | Tạo script và cấu hình mẫu để hỗ trợ tái lập hệ thống trên hai tài khoản AWS khác nhau. |
| Chung | Quản lý GitHub và tổng hợp minh chứng | 1,5 | Git, GitHub, CloudShell | [PR #1](https://github.com/huynhvietchung/aws-dbt-analytics-engineering/pull/1), [PR #2](https://github.com/huynhvietchung/aws-dbt-analytics-engineering/pull/2) | Xử lý lỗi EOFError trong quá trình xác nhận merge, sau đó merge thành công và đồng bộ nhánh main trên CloudShell. |

### Infrastructure Scripts đã hoàn thiện

| Tệp | Chức năng |
|---|---|
| setup_environment.sh | Thiết lập môi trường Python và dbt |
| check_aws.sh | Kiểm tra môi trường và tài nguyên AWS |
| run_dbt.sh | Kiểm tra kết nối và thực thi dbt |
| profiles.yml.example | Cấu hình kết nối Athena mẫu |
| README.md | Tài liệu hướng dẫn thiết lập và triển khai |

Chi tiết tại [Infrastructure Documentation](../infra/README.md).

### Thư mục minh chứng

- [Nguyễn Bảo Huy – 24110020](../evidence/week2/24110020/)
- [Huỳnh Viết Chung – 24110009](../evidence/week2/24110009/)

</details>

## 4. Vấn đề phát sinh và điều chỉnh kế hoạch

- Sử dụng AWS CloudShell thay cho Amazon EC2 trong tuần 2 để đơn giản hóa quá trình triển khai và hạn chế chi phí.
- Sử dụng Python Virtual Environment để xử lý xung đột thư viện trong quá trình cài đặt dbt.
- Điều chỉnh cấu hình dbt và tên tài nguyên AWS phù hợp với từng tài khoản Learner Lab.
- Kiểm tra sự tương thích giữa các bảng nguồn trong Glue Data Catalog và khai báo Sources của dbt.
- Xử lý lỗi trong quá trình merge Pull Request và đồng bộ mã nguồn GitHub.
- Chuyển nội dung Scheduled Runs, EC2 và CloudWatch sang kế hoạch triển khai tuần 3.
- Đã kiểm tra lại số lượng Data Quality Tests trên phiên bản `main` ở Tuần 3 (`PASS=37`: 9 models, 28 tests).

## 5. Kế hoạch triển khai tuần 3

- Tích hợp và kiểm thử toàn bộ dbt Pipeline.
- Kiểm tra khả năng tái lập hệ thống trên hai tài khoản AWS Learner Lab.
- Triển khai Scheduled Runs để tự động thực thi dbt.
- Nghiên cứu sử dụng Amazon EC2 và cron phù hợp với giới hạn Learner Lab.
- Tích hợp Amazon CloudWatch để giám sát trạng thái thực thi và lưu trữ log.
- Triển khai dbt Docs lên Amazon S3.
- Rà soát bảo mật S3, IAM LabRole và quyền truy cập Athena, Glue.
- Hoàn thiện Infrastructure Scripts và IaC nếu môi trường hỗ trợ.
- Cập nhật sơ đồ kiến trúc, tài liệu và hình ảnh minh chứng.

## 6. Quản lý tài nguyên

- Hai thành viên tiếp tục sử dụng tài khoản AWS Academy Learner Lab cá nhân tại Region us-east-1.
- Sử dụng quyền IAM LabRole có sẵn, không tạo IAM User hoặc IAM Role mới.
- Duy trì Resource Tags:
  - Project=Analytics-Engineering-dbt
  - Owner=24110009-24110020
- Không lưu AWS Credentials, Access Keys hoặc GitHub Token trên repository.
- Theo dõi tài nguyên và ngân sách 50 USD của từng thành viên.
- Kiểm tra các tài nguyên còn hoạt động và thực hiện End Lab sau mỗi phiên làm việc.

## 7. AI hỗ trợ

Nhóm sử dụng ChatGPT để hỗ trợ phân chia công việc, xây dựng dbt Models, Data Quality Tests, Infrastructure Scripts, xử lý lỗi và tổng hợp báo cáo tuần 2.

Hai thành viên trực tiếp điều chỉnh mã nguồn, triển khai, kiểm thử và xác minh kết quả trên AWS Academy Learner Lab.

Chi tiết tại [Khai báo sử dụng AI](ai-usage.md).

---

## Tổng hợp thời gian thực hiện đồ án

| Tuần | Nguyễn Bảo Huy (24110020) | Huỳnh Viết Chung (24110009) | Tổng giờ công | Trạng thái |
|---|---:|---:|---:|---|
| Week 1 | 8,5 giờ | 8,5 giờ | 17 giờ | Hoàn thành |
| Week 2 | 8,5 giờ | 8,5 giờ | 17 giờ | Hoàn thành chức năng cốt lõi |
| Week 3 | 8,5 giờ | 8,5 giờ | 17 giờ | Hoàn thành |
| Week 4 | 8,5 giờ | 8,5 giờ | 17 giờ | Hoàn thành |
| **Tổng cộng 4 tuần** | **34 giờ** | **34 giờ** | **68 giờ** | **Đạt yêu cầu (≥ 32 giờ/người)** |

## Week 3 – Integration, Security & Automation

| Thành viên (MSSV) | Công việc thực hiện | Tổng giờ | Sản phẩm / Minh chứng |
|---|---|---:|---|
| Nguyễn Bảo Huy (24110020) | - **1,5 giờ** – Kiểm tra tái lập hệ thống từ `main` và chốt `dbt build` (9 models, 28 tests, `PASS=37`).<br>- **2,5 giờ** – Viết script `infra/deploy_docs.sh`, triển khai dbt Docs (`--static`) lên S3 Docs Bucket và tạo Presigned URL (24h).<br>- **2,5 giờ** – Rà soát bảo mật S3 (Block Public Access, SSE-S3/AES256), IAM (`LabRole`), GitHub repo, Glue và cấu hình Athena Workgroup `primary`.<br>- **2 giờ** – Cập nhật sơ đồ kiến trúc Draw.io, `README.md`, `docs/security_review.md`, `docs/worklog.md` và mở PR #5. | **8,5 giờ** | `infra/deploy_docs.sh`, `docs/security_review.md`, [Minh chứng 24110020](../evidence/week3/24110020/), [PR #5](https://github.com/huynhvietchung/aws-dbt-analytics-engineering/pull/5) |
| Huỳnh Viết Chung (24110009) | - **1,5 giờ** – Kiểm tra tái lập hệ thống từ `main` trên tài khoản cá nhân (`0158-0352-7569`).<br>- **2,5 giờ** – Viết `infra/scheduled_dbt_run.sh`, triển khai EC2 (`t3.micro`, `LabInstanceProfile`) + Cron chạy định kỳ `dbt build` (`PASS=37`).<br>- **2 giờ** – Tích hợp CloudWatch Logs (`/aws-dbt/scheduled-runs`, retention 7 ngày) và thiết lập GitHub Actions CI (`.github/workflows/dbt_ci.yml`).<br>- **2,5 giờ** – Viết và triển khai CloudFormation template (`infra/iac/template.yaml`, `aws-dbt-week3-automation`), cập nhật `infra/iac/README.md` và mở PR #6. | **8,5 giờ** | `infra/scheduled_dbt_run.sh`, `infra/iac/`, `.github/workflows/dbt_ci.yml`, [Minh chứng 24110009](../evidence/week3/24110009/), [PR #6](https://github.com/huynhvietchung/aws-dbt-analytics-engineering/pull/6) |

## Week 4 – Final Testing, Cost Optimization, Cleanup & Demo

| Thành viên (MSSV) | Công việc thực hiện | Tổng giờ | Sản phẩm / Minh chứng |
|---|---|---:|---|
| Nguyễn Bảo Huy (24110020) | - **2 giờ** – Chạy kiểm thử tổng thể `dbt build` trên CloudShell (`PASS=37`, `50.22s`) và đo thời gian chạy, dung lượng quét Athena cho 3 bảng Marts (`Q1: 4.98 KB / 546.3 ms`, `Q2: 748.84 KB / 789.3 ms`, `Q3: 269.51 KB / 790.3 ms`).<br>- **2 giờ** – Chụp chi phí tài khoản `5489-4987-0838` (`$0.06` / Lab Budget `$0.10`), cập nhật đầy đủ `cost/README.md` (Tuần 3–4).<br>- **2 giờ** – Quay video demo phần hệ thống AWS cá nhân, thực hiện cleanup S3 (4 buckets), Glue Crawler & 2 Glue Databases, chụp bằng chứng trước/sau cleanup.<br>- **2,5 giờ** – Tổng hợp Worklog 4 tuần (`docs/worklog.md`), cập nhật `docs/ai-usage.md`, `README.md` và tạo PR nhánh `feat/week4-huy-validation-docs`. | **8,5 giờ** | [Minh chứng 24110020](../evidence/week4/24110020/), [Cost Management](../cost/README.md), `docs/worklog.md`, `docs/ai-usage.md` |
| Huỳnh Viết Chung (24110009) | - **2,5 giờ** – Chạy kiểm thử tổng thể `dbt build` trên CloudShell và EC2 `i-049ed81c080da0f7e` (`PASS=37`, `50.94s`), đo 3 truy vấn Athena từ EC2.<br>- **2 giờ** – Kiểm tra chi phí tài khoản `0158-0352-7569` qua Cost Explorer & Lab Budget (`$0.30 / $50.00`).<br>- **2 giờ** – Stop EC2 `i-049ed81c080da0f7e`, kiểm kê tài nguyên còn lại, thu thập 8 ảnh minh chứng Tuần 4 và mở PR #7.<br>- **2 giờ** – Phối hợp tổng hợp bảng chất lượng dữ liệu, rà soát sơ đồ kiến trúc, kịch bản demo và báo cáo cuối kỳ. | **8,5 giờ** | [Minh chứng 24110009](../evidence/week4/24110009/), [PR #7](https://github.com/huynhvietchung/aws-dbt-analytics-engineering/pull/7) |

## Nhật ký chi tiết Tuần 3–4

| Tuần | Thành viên | Ngày | Công việc thực hiện | Giờ | Dịch vụ / tài nguyên | File minh chứng / commit | Vấn đề và cách xử lý |
|---|---|---|---|---:|---|---|---|
| 3 | Huy | 23/12/2026 | Tái lập `dbt build` (`PASS=37`), triển khai S3 Static Docs (`deploy_docs.sh`), rà soát bảo mật S3/IAM/Glue/Athena, cập nhật sơ đồ và tài liệu | 8,5 | CloudShell, S3, IAM, Glue, Athena, GitHub | [PR #5](https://github.com/huynhvietchung/aws-dbt-analytics-engineering/pull/5), [evidence/week3/24110020/](../evidence/week3/24110020/), `docs/security_review.md` | Không mở public S3 Docs Bucket; sử dụng `dbt docs generate --static` + Presigned URL 24h và cấu hình cố định `OutputLocation` cho Athena Workgroup `primary`. |
| 3 | Chung | 24/12/2026 | Xây dựng `scheduled_dbt_run.sh`, CloudFormation `template.yaml` (`aws-dbt-week3-automation`), EC2 `t3.micro` + Cron + CloudWatch Logs (`/aws-dbt/scheduled-runs`) và GitHub Actions CI | 8,5 | EC2, CloudWatch, CloudFormation, SSM, GitHub Actions | [PR #6](https://github.com/huynhvietchung/aws-dbt-analytics-engineering/pull/6), `infra/iac/README.md`, [evidence/week3/24110009/](../evidence/week3/24110009/) | Learner Lab chặn tạo IAM Role mới nên template tái sử dụng `LabInstanceProfile` và cấu hình Security Group chỉ mở outbound (không mở inbound SSH), quản lý qua SSM. |
| 4 | Huy | 31/12/2026 | Kiểm thử tổng thể `dbt build` (`PASS=37`, `50.22s`), đo metrics Athena 3 bảng Marts, chụp chi phí (`$0.06` / `$0.10`), quay video demo, cleanup sạch S3/Glue/Athena và cập nhật toàn bộ tài liệu | 8,5 | CloudShell, Athena, S3, Glue, Cost/Budget, GitHub | [evidence/week4/24110020/](../evidence/week4/24110020/), [cost/README.md](../cost/README.md) | Xử lý lỗi dính dòng khi dán lệnh nhiều dòng vào CloudShell bằng cách gom lệnh 1 dòng; quay xong demo trước khi xóa sạch 4 S3 buckets, Glue crawler và 2 Glue DBs. |
| 4 | Chung | 31/12/2026 | Kiểm thử tổng thể `dbt build` trên CloudShell & EC2 (`PASS=37`, `50.94s`), đo metrics Athena, chụp Cost Explorer & Lab Budget (`$0.30 / $50.00`), Stop EC2 & kiểm kê tài nguyên | 8,5 | EC2, SSM, CloudShell, Athena, Cost Explorer, GitHub | [PR #7](https://github.com/huynhvietchung/aws-dbt-analytics-engineering/pull/7), [evidence/week4/24110009/](../evidence/week4/24110009/) | Dừng EC2 `i-049ed81c080da0f7e` ngay sau khi kiểm thử và chụp bằng chứng kiểm kê tài nguyên còn lại; sẵn sàng xóa hẳn stack CloudFormation sau khi hoàn tất ghép video demo. |

### Xác nhận Worklog 4 tuần

- **Nguyễn Bảo Huy (24110020):** Xác nhận hoàn thành **34 giờ** (Tuần 1: 8,5h · Tuần 2: 8,5h · Tuần 3: 8,5h · Tuần 4: 8,5h).
- **Huỳnh Viết Chung (24110009):** Xác nhận hoàn thành **34 giờ** (Tuần 1: 8,5h · Tuần 2: 8,5h · Tuần 3: 8,5h · Tuần 4: 8,5h).
