# dbt Core Project (`dbt/`)

Thư mục chứa mã nguồn **dbt Core** (`dbt-athena-community`) phục vụ biến đổi dữ liệu Olist E-Commerce theo kiến trúc 3 tầng trên **Amazon Athena** và **Amazon S3** (triển khai từ Tuần 2).

## Cấu trúc dự kiến

- `models/staging/` (`stg_*`): Làm sạch dữ liệu nguồn Olist từ Glue Data Catalog (`raw_ecommerce_db`), loại bỏ dòng tiêu đề CSV và chuẩn hóa kiểu dữ liệu.
- `models/intermediate/` (`int_*`): Kết hợp và xử lý logic nghiệp vụ trung gian giữa các bảng.
- `models/marts/` (`fct_*`, `dim_*`): Các bảng Fact và Dimension hoàn chỉnh, lưu dưới định dạng **Parquet** tại S3 Marts Bucket.
- `tests/`: Các bài kiểm thử dữ liệu tùy chỉnh (Singular tests) bên cạnh các Generic tests (`unique`, `not_null`, `relationships`, `accepted_values`) khai báo trong các file `schema.yml` từng tầng.
- `dbt_project.yml`: Cấu hình dự án dbt, đường dẫn models và định dạng materialization mặc định 
