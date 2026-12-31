### Đề tài: Analytics Engineering with dbt on Athena/Redshift

- **Học phần:** Điện toán đám mây – HK1 2026–2027 (Đợt 2)
- **Tuần báo cáo:** Tuần 3 – Integration, Security & Automation
- **GitHub Repository:** https://github.com/huynhvietchung/aws-dbt-analytics-engineering

---

#### 1. Nội dung thực hiện tuần 3

- **Tái lập & chốt `dbt build` trên nhánh `main`:** Thực hiện kiểm tra tái lập toàn bộ pipeline trên hai tài khoản AWS Academy Learner Lab cá nhân (`us-east-1`), chốt chính thức số lượng models và tests (**9 models = 6 SQL Views + 3 SQL Tables, 28 data tests, tổng `PASS=37, WARN=0, ERROR=0`**).
- **Triển khai dbt Docs tĩnh lên Amazon S3:** Xây dựng script `infra/deploy_docs.sh`, đóng gói toàn bộ tài liệu và Data Lineage Graph thành 1 file HTML duy nhất bằng `dbt docs generate --static`, upload `index.html` (`2.5 MB`) lên S3 Docs Bucket (`dbt-athena-docs-24110020-24110009`) và chia sẻ qua **Presigned URL (24 giờ)** mà không cần mở public bucket.
- **Triển khai Scheduled Runs (EC2 + Cron) & CloudWatch Logs bằng CloudFormation (IaC):**
  - Xây dựng `infra/scheduled_dbt_run.sh` và CloudFormation template `infra/iac/template.yaml` tuân thủ giới hạn AWS Academy Learner Lab (không tạo mới IAM Role, tái sử dụng `LabInstanceProfile`).
  - Triển khai stack `aws-dbt-week3-automation` (`CREATE_COMPLETE`) trên tài khoản `0158-0352-7569`, khởi tạo EC2 `i-049ed81c080da0f7e` (`t3.micro`, Amazon Linux 2023, Security Group chỉ mở outbound / đóng hoàn toàn inbound SSH, quản trị qua AWS Systems Manager – SSM).
  - Cấu hình Cron chạy định kỳ hàng ngày lúc `02:00 UTC` (`0 2 * * * root /usr/local/bin/scheduled_dbt_run.sh >> /var/log/dbt-scheduled.log 2>&1`) và thu thập log về CloudWatch Log Group `/aws-dbt/scheduled-runs` (retention 7 ngày).
- **Thiết lập GitHub Actions CI:** Bổ sung workflow `.github/workflows/dbt_ci.yml` tự động chạy `dbt parse` (không dùng AWS Credentials) và kiểm tra cú pháp shell scripts (`bash -n infra/*.sh`) cho mọi Push/Pull Request vào `main`.
- **Rà soát bảo mật (Security Review):** Kiểm tra toàn diện S3 (Block Public Access, SSE-S3/AES256), IAM (`LabRole` / `LabInstanceProfile`), quét secret trong GitHub repo (`git grep -i "aws_secret_access_key"`), AWS Glue Crawler `olist-raw-crawler` và cấu hình cố định `OutputLocation` cho Athena Workgroup `primary`; tổng hợp tại `docs/security_review.md`.
- **Cập nhật sơ đồ kiến trúc & tài liệu:** Bổ sung các khối Tuần 3 (EC2 Cron Scheduler, CloudWatch Logs `/aws-dbt/scheduled-runs`, S3 Static Docs + Presigned URL) vào `architecture/AWS_architecture_diagram.drawio` và xuất `architecture/01_architecture_diagram.png`; đồng bộ `README.md`, `docs/worklog.md`, `docs/ai-usage.md` và `cost/README.md`.

---

#### 2. Kết quả đạt được

| Hạng mục | Kết quả ghi nhận | Minh chứng trên GitHub |
|---|---|---|
| **Tái lập `dbt build` trên `main`** | 9 models (6 views, 3 tables) + 28 data tests → **`PASS=37, WARN=0, ERROR=0`** (`45.49s` trên CloudShell `24110020`; xác nhận `PASS=37` trên EC2 `24110009`) | `evidence/week3/24110020/01_repro_dbt_build.png`, `evidence/week3/24110009/02-aws-ec2-cloudwatch-pass37.jpg` |
| **S3 Static dbt Docs** | Upload `index.html` (`2.5 MB`) lên `dbt-athena-docs-24110020-24110009`, mở thành công UI & Data Lineage Graph qua Presigned URL 24h | `infra/deploy_docs.sh`, `evidence/week3/24110020/02_s3_docs_bucket.png`, `evidence/week3/24110020/03_s3_dbt_docs_ui.png` |
| **EC2 + Cron + CloudWatch + IaC** | Stack `aws-dbt-week3-automation` (`CREATE_COMPLETE`), EC2 `i-049ed81c080da0f7e` (`t3.micro`, `running`), `crond active`, CloudWatch `/aws-dbt/scheduled-runs` ghi nhận `PASS=37` | `infra/iac/template.yaml`, `infra/iac/README.md`, `infra/scheduled_dbt_run.sh`, `evidence/week3/24110009/01-cron-schedule-and-ssm.jpg`, `02-aws-ec2-cloudwatch-pass37.jpg` |
| **Rà soát bảo mật** | 4/4 S3 buckets bật Block Public Access (`On`) & `AES256`; chỉ dùng `LabRole`/`LabInstanceProfile`; repo sạch secret; Athena Workgroup `primary` cố định `OutputLocation` | `docs/security_review.md`, `evidence/week3/24110020/04_security_s3.png`, `05_security_iam_repo.png`, `06_security_glue_athena.png` |
| **GitHub Actions CI & Git workflow** | Workflow `.github/workflows/dbt_ci.yml` hoạt động; merge thành công **PR #5** (`feat/week3-docs-security`) và **PR #6** (`feat/week3-automation-iac`) vào `main` | `.github/workflows/dbt_ci.yml`, `README.md` |

---

#### 3. Phân công công việc (Weekly Worklog)

> Chi tiết ngày thực hiện, dịch vụ, minh chứng và vấn đề xử lý được lưu tại `docs/worklog.md`.

**Nguyễn Bảo Huy - 24110020 (Trưởng nhóm - Data & Docs)**

- **1,5 giờ:** Kiểm tra tái lập hệ thống từ `main` trên CloudShell và chốt `dbt build` (9 models, 28 tests, `PASS=37`).
- **2,5 giờ:** Viết `infra/deploy_docs.sh`, triển khai dbt Docs (`--static`) lên S3 Docs Bucket và kiểm tra Presigned URL 24h.
- **2,5 giờ:** Rà soát bảo mật S3, IAM (`LabRole`), GitHub repo, Glue Crawler và cố định `OutputLocation` trên Athena Workgroup `primary`; viết `docs/security_review.md`.
- **2 giờ:** Cập nhật sơ đồ kiến trúc Draw.io (`architecture/`), `README.md`, `docs/worklog.md`, thu thập 6 ảnh minh chứng (`evidence/week3/24110020/`) và mở PR #5.

**Tổng thời gian: 8,5 giờ.**

**Huỳnh Viết Chung - 24110009 (Thành viên - Cloud & Infra)**

- **1,5 giờ:** Kiểm tra tái lập hệ thống từ `main` trên tài khoản cá nhân (`0158-0352-7569`, ghi nhận baseline `PASS=20` và bản EC2 `PASS=37`).
- **2,5 giờ:** Viết `infra/scheduled_dbt_run.sh`, triển khai EC2 (`t3.micro`, `LabInstanceProfile`, quản trị qua SSM) và cấu hình Cron chạy định kỳ `dbt build`.
- **2 giờ:** Tích hợp CloudWatch Logs (`/aws-dbt/scheduled-runs`, retention 7 ngày) và thiết lập GitHub Actions CI (`.github/workflows/dbt_ci.yml`).
- **2,5 giờ:** Xây dựng và triển khai CloudFormation template (`infra/iac/template.yaml`, `aws-dbt-week3-automation`), viết `infra/iac/README.md`, thu thập minh chứng (`evidence/week3/24110009/`) và mở PR #6.

**Tổng thời gian: 8,5 giờ.**

**Tổng thời gian thực hiện của nhóm tuần 3: 17 giờ** (tổng lũy kế 3 tuần: **51 giờ**, mỗi thành viên **25,5 giờ**).

---

#### 4. Vấn đề phát sinh & cách xử lý

- **Giới hạn IAM trên Learner Lab khi viết IaC:** Learner Lab không cho phép tạo mới `AWS::IAM::Role`/`Policy`, do đó `infra/iac/template.yaml` tái sử dụng `LabInstanceProfile` có sẵn, cấu hình Security Group chỉ mở outbound (đóng hoàn toàn inbound SSH) và quản trị EC2 qua SSM.
- **Bảo mật truy cập dbt Docs trên S3:** Thay vì tắt Block Public Access để bật Static Website Hosting, nhóm dùng `dbt docs generate --static` kết hợp `aws s3 presign` (hiệu lực 24h) để giữ toàn bộ 4 S3 buckets ở trạng thái private.
- **Đồng bộ tên Resource Tags trong IaC:** Đã rà soát và chuẩn hóa lại tag của `DbtWorker` và `DbtSecurityGroup` trong `infra/iac/template.yaml` về đúng quy ước `Project=Analytics-Engineering-dbt` và `Owner=24110009-24110020`.

---

#### 5. Kế hoạch triển khai tuần 4

- Kiểm thử tổng thể pipeline và đánh giá chất lượng dữ liệu, thời gian chạy, dung lượng quét Athena.
- Tổng hợp báo cáo chi phí (Cost Explorer / Lab Budget theo từng tài khoản `24110009` và `24110020`) và thực hiện cleanup tài nguyên (lưu ảnh trước/sau cleanup vào `cost/`).
- Hoàn thiện báo cáo cuối kỳ (15–30 trang PDF/DOCX trong `report/`), hoàn tất Worklog 4 tuần và bảng đóng góp/AI Declaration có xác nhận.
- Xây dựng kịch bản và quay video demo trực tiếp trên AWS (≤ 10 phút, cả hai thành viên cùng trình bày).

---

#### 6. Quản lý tài nguyên & bảo mật

- Cả hai thành viên duy trì triển khai tại `us-east-1` trên tài khoản Learner Lab cá nhân (`0158-0352-7569` và `5489-4987-0838`), tuân thủ nguyên tắc không tạo IAM User/Role mới và không lưu credentials/token trong GitHub repository.
- Ghi nhận chi phí tích lũy cuối tuần 2 ở mức rất thấp (`$0.02 / $50.00` cho `24110009` và `$0.05 / $50.00` cho `24110020`, xem `cost/README.md`).
- Cuối phiên thực hành tuần 3: xóa stack CloudFormation thử nghiệm `aws-dbt-week3-automation` (hoặc Stop EC2 `i-049ed81c080da0f7e`), kiểm tra Glue Crawler/Athena đã dừng và thực hiện **End Lab**.

---

#### 7. Khai báo sử dụng công cụ AI (Tuần 3)

- **Công cụ sử dụng:** Gemini / ChatGPT và Antigravity (AI Coding Assistant).
- **Mục đích sử dụng:**
  - Lập lộ trình và phân công chi tiết Tuần 3 bám sát giới hạn AWS Academy Learner Lab.
  - Hỗ trợ viết script `infra/deploy_docs.sh` (dbt docs `--static` + Presigned URL), `infra/scheduled_dbt_run.sh` (cron + CloudWatch Logs), mẫu CloudFormation `infra/iac/template.yaml` và workflow GitHub Actions `.github/workflows/dbt_ci.yml`.
  - Hỗ trợ đối chiếu toàn bộ repo với Evaluation Rubric, tạo `docs/security_review.md`, cập nhật sơ đồ kiến trúc và đồng bộ `README.md`, `docs/worklog.md`, `cost/README.md`, `docs/ai-usage.md`.
- **Phần sinh viên tự kiểm tra và điều chỉnh:**
  - Huy trực tiếp chạy tái lập `dbt build` (`PASS=37`) trên CloudShell, chạy `infra/deploy_docs.sh` tải `index.html` lên S3, mở kiểm tra Lineage Graph qua Presigned URL và chạy lệnh AWS CLI xác minh S3/IAM/Glue/Athena trên tài khoản `5489-4987-0838`.
  - Chung trực tiếp điều chỉnh `infra/iac/template.yaml` dùng `LabInstanceProfile` và SSM, triển khai thành công stack `aws-dbt-week3-automation` (`CREATE_COMPLETE`), kiểm chứng Cron + CloudWatch Logs (`/aws-dbt/scheduled-runs`, `PASS=37`) trên EC2 `i-049ed81c080da0f7e` (`0158-0352-7569`) và kiểm tra CI qua Pull Request #6.
- Chi tiết đầy đủ được lưu tại `docs/ai-usage.md`.
