# Analytics Engineering with dbt on Athena/Redshift

## 1. Nội dung thực hiện tuần 1

- Nghiên cứu Amazon S3, AWS Glue, Amazon Athena, Amazon Redshift, Amazon EC2, IAM và dbt Core. Sau khi so sánh Athena với Redshift, nhóm em chọn Athena vì phù hợp với ngân sách và giới hạn của AWS Academy Learner Lab.
- Phân tích bộ dữ liệu Olist E-Commerce và thiết kế luồng biến đổi dữ liệu qua ba tầng Staging, Intermediate và Marts. Nhóm thể hiện luồng xử lý trên [sơ đồ kiến trúc v1](../architecture/01_architecture_diagram.png) bằng draw.io.
- Cả hai thành viên trực tiếp thực hành trên tài khoản Learner Lab cá nhân tại `us-east-1`. Nhóm tạo bốn bucket S3 theo chức năng (`raw`, `results`, `marts`, `docs`) và tải dữ liệu Olist dạng CSV lên bucket `raw`.
- Cấu hình Glue Crawler sử dụng `LabRole` có sẵn để đọc dữ liệu từ S3 và đăng ký bảng vào Glue Data Catalog. Sau đó, chạy truy vấn kiểm thử trên Athena.
- Gắn hai thẻ `Project=Analytics-Engineering-dbt` và `Owner=24110009-24110020` cho các bucket. Tổng hợp ảnh minh chứng, cập nhật GitHub và hoàn thiện báo cáo tuần 1.

## 2. Kết quả đạt được

- Hoàn thiện sơ đồ kiến trúc và thiết lập luồng lưu trữ, lập danh mục và truy vấn dữ liệu từ S3 qua Glue đến Athena.
- Glue Crawler nhận diện bốn bảng trong database `raw_ecommerce_db`: `customers`, `orders`, `order_items` và `products`.
- Truy vấn `SELECT * FROM raw_ecommerce_db.orders LIMIT 10;` hoàn tất trên Athena và trả về 10 dòng. [Kết quả truy vấn](../evidence/week1/24110009/06_athena_orders_10_rows.png)
- Lưu ảnh cấu hình tag, trạng thái crawler và kết quả kiểm thử trong [thư mục minh chứng tuần 1](../evidence/week1/).

## 3. Phân công công việc (Weekly Worklog)

| Thành viên (MSSV) | Vai trò | Chi tiết công việc thực hiện | Tổng giờ |
|---|---|---|---:|
| Nguyễn Bảo Huy (24110020) | Trưởng nhóm (Data & Docs) | **2 giờ** – Nghiên cứu kiến trúc dbt-athena, cấu trúc ba tầng dữ liệu (Staging, Intermediate, Marts) và phân tích bộ dữ liệu Olist.<br>**2 giờ** – Thiết kế luồng xử lý và hoàn thiện sơ đồ kiến trúc hệ thống bằng draw.io.<br>**3 giờ** – Trực tiếp triển khai S3, Glue và Athena trên AWS Learner Lab cá nhân, sử dụng IAM LabRole và gắn Resource Tags.<br>**1,5 giờ** – Kiểm thử, thu thập minh chứng, rà soát và nộp báo cáo tuần 1. | **8,5 giờ** |
| Huỳnh Viết Chung (24110009) | Thành viên (Cloud & Infra) | **2 giờ** – Nghiên cứu Amazon S3, AWS Glue Crawler/Data Catalog, Amazon Athena và quyền IAM LabRole.<br>**2 giờ** – Tham gia phân tích, thiết kế và rà soát kiến trúc hệ thống.<br>**3 giờ** – Trực tiếp triển khai S3, Glue và Athena trên AWS Learner Lab cá nhân, sử dụng IAM LabRole và gắn Resource Tags.<br>**1,5 giờ** – Tổng hợp minh chứng, tổ chức repo GitHub và hoàn thiện báo cáo. | **8,5 giờ** |

**Tổng thời gian của nhóm: 17 giờ công** (Huy 8,5 giờ và Chung 8,5 giờ).

<details>
<summary>Minh chứng tuần 1, ngày ghi nhận và cách xử lý</summary>

Ngày ghi nhận tổng hợp từ ảnh minh chứng, báo cáo và lịch sử Git (giờ Việt Nam). Các bước triển khai chính được cả hai thành viên thực hiện song song trên hai tài khoản AWS Academy Learner Lab cá nhân; bộ ảnh minh chứng đại diện được lưu và đối chiếu tại `evidence/week1/`.

| Thành viên | Ngày ghi nhận | Công việc | Giờ | Dịch vụ / tài nguyên | Minh chứng liên quan | Vấn đề và cách xử lý |
|---|---|---|---:|---|---|---|
| Huy | 10/12/2026 (báo cáo) | Phân tích Olist và kiến trúc ba tầng | 2 | dbt, Athena | [Báo cáo §2.1](../report/BaoCaoweek1.docx), [bản ngày 10/12](https://github.com/huynhvietchung/aws-dbt-analytics-engineering/commit/905d29a) | Ngân sách lab giới hạn. Nhóm chọn Athena để truy vấn dữ liệu Olist trực tiếp trên S3 và tránh duy trì cụm Redshift. |
| Huy | 11/12/2026 (sửa sơ đồ) | Thiết kế sơ đồ | 2 | draw.io | [Sơ đồ](../architecture/01_architecture_diagram.png), [commit](https://github.com/huynhvietchung/aws-dbt-analytics-engineering/commit/1102eeb) | Sơ đồ cần thể hiện cả kiến trúc dự kiến. Bản v1 mô tả EC2 chạy dbt; mục 2.3 ghi rõ EC2 dự kiến triển khai ở tuần 2. |
| Huy | 10/12/2026 (ảnh S3 của nhóm) | Triển khai và gắn tag trên lab cá nhân | 3 | S3, Glue, Athena, LabRole | [Báo cáo §4.1](../report/BaoCaoweek1.docx), [S3](../evidence/week1/24110009/02_s3_buckets.png), [tags](../evidence/week1/24110009/03_resource_tags.png), [crawler](../evidence/week1/24110020/04_glue_crawler.png) | Cấu hình Glue Crawler `olist-raw-crawler` với IAM `LabRole` trên tài khoản `5489-4987-0838` để quét tự động schema 4 tệp CSV từ S3 Raw Bucket vào `raw_ecommerce_db`. |
| Huy | 11/12/2026 (sửa báo cáo) | Kiểm thử, thu thập bằng chứng và rà soát báo cáo | 1,5 | Athena | [Athena](../evidence/week1/24110009/06_athena_orders_10_rows.png), [sửa báo cáo](https://github.com/huynhvietchung/aws-dbt-analytics-engineering/commit/1ce8730) | Bảng minh chứng ban đầu ghi nhầm đuôi ảnh S3 thành `.jpg`. Nhóm đã rà soát và đồng bộ lại tên tệp `.png` cho khớp thực tế. |
| Chung | 10/12/2026 (báo cáo) | Nghiên cứu lưu trữ, catalog, truy vấn và quyền | 2 | S3, Glue, Athena, LabRole | [Báo cáo §2.1](../report/BaoCaoweek1.docx), [bản ngày 10/12](https://github.com/huynhvietchung/aws-dbt-analytics-engineering/commit/905d29a) | Glue Crawler cần quyền đọc dữ liệu raw. Nhóm cấu hình crawler dùng `LabRole` có sẵn trong Learner Lab. |
| Chung | 10/12/2026 (báo cáo) | Phân tích và rà soát kiến trúc | 2 | draw.io | [Sơ đồ](../architecture/AWS_architecture_diagram.drawio) | Chạy EC2 ngay từ tuần 1 sẽ kéo dài thời gian sử dụng máy. Nhóm dành việc khởi tạo EC2 cho tuần 2, khi bắt đầu chạy dbt. |
| Chung | 10/12/2026 (ảnh S3 của nhóm) | Triển khai và gắn tag trên lab cá nhân | 3 | S3, Glue, Athena, LabRole | [Báo cáo §4.1](../report/BaoCaoweek1.docx), [S3](../evidence/week1/24110009/02_s3_buckets.png), [tags](../evidence/week1/24110009/03_resource_tags.png), [crawler](../evidence/week1/24110020/04_glue_crawler.png) | Khởi tạo 4 bucket S3 với Block Public Access, gắn tags `Project`/`Owner` và kiểm thử truy vấn Athena trên tài khoản `0158-0352-7569`; ghi nhận lưu ý bỏ qua dòng tiêu đề CSV khi xử lý ở bước dbt Tuần 2. |
| Chung | 10/12/2026 (commit) | Tổng hợp minh chứng, tổ chức repo và hoàn thiện báo cáo | 1,5 | GitHub | [Minh chứng](https://github.com/huynhvietchung/aws-dbt-analytics-engineering/commit/d0b28a8), [báo cáo](https://github.com/huynhvietchung/aws-dbt-analytics-engineering/commit/905d29a) | Thư mục minh chứng ban đầu đặt tên nhầm thành `avidence/week1/`. Chung đã chuẩn hóa lại đường dẫn thành `evidence/week1/` và cập nhật đủ bộ ảnh minh chứng. |

</details>

## 4. Kế hoạch triển khai tuần 2

- Khởi tạo EC2 trong VPC, chọn subnet, cấu hình security group và gắn `LabInstanceProfile`.
- Cài dbt Core cùng adapter `dbt-athena-community`, khởi tạo dự án và cấu hình kết nối với Athena.
- Xây dựng các mô hình SQL theo ba tầng Staging, Intermediate và Marts. Kiểm thử chất lượng dữ liệu bằng `unique`, `not_null`, `relationships` và `accepted_values`.
- Chuẩn bị tài liệu dbt và sơ đồ quan hệ phụ thuộc giữa các mô hình (data lineage).
- Cấu hình cron để chạy dbt theo lịch khi EC2 hoạt động và nghiên cứu cách theo dõi các lần chạy bằng CloudWatch.

## 5. Quản lý tài nguyên

Nhóm em sử dụng hai tài khoản AWS Academy Learner Lab có Account ID khác nhau. Mỗi thành viên theo dõi tài nguyên và chi phí trên tài khoản của mình, kiểm tra các tài nguyên còn hoạt động và thực hiện **End Lab** sau mỗi phiên làm việc.

Chi tiết triển khai, sơ đồ kiến trúc và hình ảnh minh chứng có trong [báo cáo tuần 1](../report/BaoCaoweek1.docx).

## Nhật ký các tuần tiếp theo

Cập nhật chi tiết theo từng phiên làm việc và tổng hợp số giờ thực hiện của từng thành viên trong các tuần tiếp theo.

| Tuần | Thành viên | Ngày | Công việc thực hiện | Giờ | Dịch vụ / tài nguyên | File minh chứng / commit | Vấn đề và cách xử lý |
|---|---|---|---|---:|---|---|---|
| 2 | Huy | | | | | | |
| 2 | Chung | | | | | | |
| 3 | Huy | | | | | | |
| 3 | Chung | | | | | | |
| 4 | Huy | | | | | | |
| 4 | Chung | | | | | | |
