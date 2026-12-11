# Nhật ký thực hành

## Tuần 1 – Phân công công việc

Theo mục 4.1 của [Báo cáo tiến độ tuần 1](BaoCaoweek1.docx).

| Thành viên (MSSV) | Vai trò | Chi tiết công việc thực hiện | Tổng giờ |
|---|---|---|---:|
| Nguyễn Bảo Huy (24110020) | Trưởng nhóm (Data & Docs) | **2 giờ** – Nghiên cứu kiến trúc dbt-athena, cấu trúc ba tầng dữ liệu (Staging, Intermediate, Marts) và phân tích bộ dữ liệu Olist.<br>**2 giờ** – Thiết kế luồng xử lý và hoàn thiện sơ đồ kiến trúc hệ thống bằng draw.io.<br>**3 giờ** – Trực tiếp triển khai S3, Glue và Athena trên AWS Learner Lab cá nhân, sử dụng IAM LabRole và gắn Resource Tags.<br>**1,5 giờ** – Kiểm thử, thu thập minh chứng, rà soát và nộp báo cáo tuần 1. | **8,5 giờ** |
| Huỳnh Viết Chung (24110009) | Thành viên (Cloud & Infra) | **2 giờ** – Nghiên cứu Amazon S3, AWS Glue Crawler/Data Catalog, Amazon Athena và quyền IAM LabRole.<br>**2 giờ** – Tham gia phân tích, thiết kế và rà soát kiến trúc hệ thống.<br>**3 giờ** – Trực tiếp triển khai S3, Glue và Athena trên AWS Learner Lab cá nhân, sử dụng IAM LabRole và gắn Resource Tags.<br>**1,5 giờ** – Tổng hợp minh chứng, tổ chức repo GitHub và hoàn thiện báo cáo. | **8,5 giờ** |

<details>
<summary>Minh chứng tuần 1, ngày ghi nhận và cách xử lý</summary>

Ngày ghi nhận lấy từ ảnh, báo cáo hoặc lịch sử Git (giờ Việt Nam). Ngày thực hành từng phiên chưa được ghi riêng. Ảnh S3, Glue và Athena là minh chứng chung của nhóm.

| Thành viên | Ngày ghi nhận | Công việc | Giờ | Dịch vụ / tài nguyên | Minh chứng liên quan | Vấn đề và cách xử lý |
|---|---|---|---:|---|---|---|
| Huy | 10/12/2026 (báo cáo) | Phân tích Olist và kiến trúc ba tầng | 2 | dbt, Athena | [Báo cáo §2.1](BaoCaoweek1.docx), [bản ngày 10/12](https://github.com/huynhvietchung/aws-dbt-analytics-engineering/commit/905d29a) | Ngân sách lab giới hạn. Nhóm chọn Athena để truy vấn dữ liệu Olist trực tiếp trên S3 và tránh duy trì cụm Redshift. |
| Huy | 11/12/2026 (sửa sơ đồ) | Thiết kế sơ đồ | 2 | draw.io | [Sơ đồ](01_architecture_diagram.png), [commit](https://github.com/huynhvietchung/aws-dbt-analytics-engineering/commit/1102eeb) | Sơ đồ cần thể hiện cả kiến trúc dự kiến. Bản v1 mô tả EC2 chạy dbt; mục 2.3 ghi rõ EC2 dự kiến triển khai ở tuần 2. |
| Huy | 10/12/2026 (ảnh S3 của nhóm) | Triển khai và gắn tag trên lab cá nhân | 3 | S3, Glue, Athena, LabRole | [Báo cáo §4.1](BaoCaoweek1.docx), [S3](../evidence/week1/02_s3_buckets.png), [tags](../evidence/week1/03_resource_tags.png), [crawler](../evidence/week1/04_glue_crawler.png) | Báo cáo chưa ghi nhận sự cố riêng trong phiên của Huy. Minh chứng chung thể hiện tag Project, Owner và kết quả crawler. |
| Huy | 11/12/2026 (sửa báo cáo) | Kiểm thử, thu thập bằng chứng và rà soát báo cáo | 1,5 | Athena | [Athena](../evidence/week1/06_athena_orders_10_rows.png), [sửa báo cáo](https://github.com/huynhvietchung/aws-dbt-analytics-engineering/commit/1ce8730) | Bảng minh chứng ghi nhầm tên ảnh S3 với đuôi .jpg. Khi rà soát, nhóm đã sửa thành 02_s3_buckets.png để khớp với tệp trên GitHub. |
| Chung | 10/12/2026 (báo cáo) | Nghiên cứu lưu trữ, catalog, truy vấn và quyền | 2 | S3, Glue, Athena, LabRole | [Báo cáo §2.1](BaoCaoweek1.docx), [bản ngày 10/12](https://github.com/huynhvietchung/aws-dbt-analytics-engineering/commit/905d29a) | Glue Crawler cần quyền đọc dữ liệu raw. Nhóm cấu hình crawler dùng LabRole có sẵn trong Learner Lab. |
| Chung | 10/12/2026 (báo cáo) | Phân tích và rà soát kiến trúc | 2 | draw.io | [Sơ đồ](AWS_architecture_diagram.drawio) | Chạy EC2 ngay từ tuần 1 sẽ kéo dài thời gian sử dụng máy. Nhóm dành việc khởi tạo EC2 cho tuần 2, khi bắt đầu chạy dbt. |
| Chung | 10/12/2026 (ảnh S3 của nhóm) | Triển khai và gắn tag trên lab cá nhân | 3 | S3, Glue, Athena, LabRole | [Báo cáo §4.1](BaoCaoweek1.docx), [S3](../evidence/week1/02_s3_buckets.png), [tags](../evidence/week1/03_resource_tags.png), [crawler](../evidence/week1/04_glue_crawler.png) | Báo cáo chưa ghi nhận sự cố riêng trong phiên của Chung. Kết quả kiểm tra chung cho thấy crawler đã tạo bốn bảng trong Data Catalog. |
| Chung | 10/12/2026 (commit) | Tổng hợp minh chứng, tổ chức repo và hoàn thiện báo cáo | 1,5 | GitHub | [Minh chứng](https://github.com/huynhvietchung/aws-dbt-analytics-engineering/commit/d0b28a8), [báo cáo](https://github.com/huynhvietchung/aws-dbt-analytics-engineering/commit/905d29a) | Thư mục minh chứng ban đầu viết nhầm thành `avidence/week1/`. Chung sửa đường dẫn thành `evidence/week1/` và đưa lại đủ năm ảnh. |

</details>

## Tuần 2–4

Thêm một dòng cho mỗi phiên, ghi khoảng ngày bắt đầu/kết thúc của từng tuần và cộng giờ riêng từng người khi khóa sổ.

| Tuần | Thành viên | Ngày | Công việc thực hiện | Giờ | Dịch vụ / tài nguyên | File minh chứng / commit | Vấn đề và cách xử lý |
|---|---|---|---|---:|---|---|---|
| 2 | Huy | | | | | | |
| 2 | Chung | | | | | | |
| 3 | Huy | | | | | | |
| 3 | Chung | | | | | | |
| 4 | Huy | | | | | | |
| 4 | Chung | | | | | | |
