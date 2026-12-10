# AWS dbt Analytics Engineering

Đồ án môn **Điện toán đám mây** – Xây dựng Modern Data Warehouse sử dụng **dbt-athena** trên AWS Academy Learner Lab.

## Thành viên nhóm

- **Nguyễn Bảo Huy** (`24110020`) – Trưởng nhóm
- **Huỳnh Viết Chung** (`24110009`) – Thành viên

## Cấu trúc thư mục

- `docs/` – Sơ đồ kiến trúc hệ thống và báo cáo tiến độ hàng tuần.
- `evidence/week1/` – Lưu trữ hình ảnh minh chứng triển khai AWS trong Tuần 1 (S3, Resource Tags, Glue Crawler, Athena).

## Hạ tầng AWS – Tuần 1

- **AWS Region:** `us-east-1` (N. Virginia).
- **Amazon S3:** Đã khởi tạo 4 buckets (`raw`, `results`, `marts`, `docs`) và gắn đầy đủ Resource Tags (`Project`, `Owner`).
- **AWS Glue:** Đã tạo Database `raw_ecommerce_db` và cấu hình Crawler `olist-raw-crawler` để quét dữ liệu từ S3 Raw Bucket, nhận diện thành công 4 bảng dữ liệu.
- **Amazon Athena:** Đã kết nối với Glue Data Catalog và kiểm thử truy vấn SQL thành công trên dữ liệu Olist E-Commerce.

## Tiến độ thực hiện

**Tuần 1 – Hoàn thành:**
- Nghiên cứu và lựa chọn các dịch vụ AWS phù hợp.
- Thiết kế sơ đồ kiến trúc hệ thống.
- Triển khai S3, Glue Data Catalog và kiểm thử Athena.
- Thiết lập Resource Tags và lưu trữ minh chứng.

**Tuần 2 – Dự kiến:**
- Khởi tạo Amazon EC2 và cấu hình môi trường.
- Cài đặt dbt Core (`dbt-athena-community`).
- Xây dựng các mô hình dữ liệu theo 3 tầng: Staging, Intermediate và Marts.
- Thực hiện kiểm thử chất lượng dữ liệu.
