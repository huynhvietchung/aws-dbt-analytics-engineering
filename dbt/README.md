# dbt Core Project (`dbt/`)

Thư mục chứa mã nguồn dbt (`dbt-athena-community`) phục vụ triển khai từ Tuần 2–3 theo tiêu chí **Implementation on AWS (25đ)** và **Testing, Monitoring & Results (10đ)**.

## Cấu trúc dự kiến
- `models/staging/` (`stg_*`): Làm sạch dữ liệu nguồn Olist, bỏ dòng tiêu đề CSV và ép kiểu.
- `models/intermediate/` (`int_*`): Kết hợp các bảng nghiệp vụ trung gian.
- `models/marts/` (`fct_*`, `dim_*`): Bảng Fact/Dimension lưu định dạng Parquet tại S3 Marts Bucket.
- `tests/`: Bài kiểm thử dữ liệu bổ sung (`unique`, `not_null`, `relationships`, `accepted_values`).
- `dbt_project.yml` và `schema.yml`: Cấu hình dự án, mô tả mô hình và bộ test (không commit `profiles.yml`).
