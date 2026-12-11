# AWS dbt Analytics Engineering

Đồ án Điện toán đám mây – HK1 2026–2027 (Đợt 2). Nhóm dùng Athena để truy vấn dữ liệu thương mại điện tử Olist trên S3 và dự kiến dùng dbt để xây dựng các bảng phân tích đơn hàng.

| Thành viên | Vai trò | Môi trường thực hành |
|---|---|---|
| Nguyễn Bảo Huy (24110020) | Trưởng nhóm, thiết kế mô hình và tài liệu | Learner Lab cá nhân |
| Huỳnh Viết Chung (24110009) | Thành viên, hạ tầng và dữ liệu | Learner Lab cá nhân |

Hai bạn đều thực hành trên AWS. Mỗi tài khoản có tài nguyên, minh chứng và ngân sách riêng. Đây là thông tin hiệu chỉnh cho câu mô tả một tài khoản tại mục 2.3 của [báo cáo tuần 1](report/BaoCaoweek1.docx).

## Cấu trúc thư mục (theo Rubric)

```text
aws-dbt-analytics-engineering/
├── .gitignore                        # Chặn tệp tạm Word, credentials (.aws/, .env, *.pem, *.ppk, profiles.yml) và build dbt
├── README.md                         # Tổng quan đề tài, cấu trúc repo, hướng dẫn triển khai và dọn tài nguyên
├── architecture/                     # [Rubric #2] Sơ đồ kiến trúc hệ thống (PNG/PDF/Draw.io dùng icon AWS)
│   ├── 01_architecture_diagram.png
│   └── AWS_architecture_diagram.drawio
├── dbt/                              # [Rubric #3] Mã nguồn dbt Core (Tuần 2–3)
│   ├── README.md
│   ├── models/
│   │   ├── staging/                  # Tầng Staging (stg_*)
│   │   ├── intermediate/             # Tầng Intermediate (int_*)
│   │   └── marts/                    # Tầng Marts (fct_*, dim_*)
│   └── tests/                        # Kiểm thử dữ liệu bổ sung
├── infra/                            # [Rubric #3, #4, #5] IaC (CloudFormation/Terraform) & scripts dựng/giám sát/cleanup
│   └── README.md
├── evidence/                         # [Rubric #4] Ảnh chụp màn hình & CLI outputs nguyên bản theo tuần và MSSV
│   ├── README.md
│   ├── week1/
│   │   ├── 24110009/                 # Tài khoản Learner Lab 0158-0352-7569 (Huỳnh Viết Chung)
│   │   │   ├── 02_s3_buckets.png
│   │   │   ├── 03_resource_tags.png
│   │   │   ├── 05_athena_completed.png
│   │   │   └── 06_athena_orders_10_rows.png
│   │   └── 24110020/                 # Tài khoản Learner Lab 5489-4987-0838 (Nguyễn Bảo Huy)
│   │       └── 04_glue_crawler.png
│   ├── week2/ (24110009/, 24110020/)
│   ├── week3/ (24110009/, 24110020/)
│   └── week4/ (24110009/, 24110020/)
├── cost/                             # [Rubric #8] Cost Explorer theo service/tag, phân tích chi phí & bằng chứng cleanup
│   └── README.md
├── demo/                             # [Rubric #5] Video demo trực tiếp trên AWS (≤ 10 phút) & kịch bản trình bày
│   └── README.md
├── report/                           # [Rubric #1] Báo cáo tiến độ & báo cáo cuối kỳ (PDF/DOCX, 15–30 trang)
│   └── BaoCaoweek1.docx
└── docs/                             # [Rubric #6, #7] Worklogs 4 tuần, khai báo AI & checklist nộp bài
    ├── worklog.md                    # Phụ lục A – Nhật ký thực hành hàng tuần
    ├── ai-usage.md                   # Phụ lục B – Khai báo sử dụng AI & bảng đóng góp
    └── submission.md                 # Bảng đối chiếu checkpoint, rubric 100 điểm & hồ sơ cuối kỳ
```

## Kiến trúc và tiến độ

[Sơ đồ kiến trúc v1](architecture/01_architecture_diagram.png) · [Bản chỉnh sửa draw.io](architecture/AWS_architecture_diagram.drawio)

| Thành phần | Vai trò và lý do chọn | Trạng thái theo báo cáo |
|---|---|---|
| S3 | Tách CSV nguồn, kết quả truy vấn, bảng Parquet và tài liệu dbt vào bốn bucket để quản lý vòng đời riêng | Đã tạo bốn bucket. Parquet và tài liệu là đầu ra dự kiến |
| Glue Crawler và Data Catalog | Dùng LabRole đọc cấu trúc CSV và đăng ký bảng để Athena truy vấn | Đã nhận diện customers, order_items, orders, products |
| Athena | Truy vấn trực tiếp trên S3, phù hợp với các phiên lab ngắn và tập dữ liệu nhỏ | Đã truy vấn orders |
| EC2, dbt và cron | Dùng LabInstanceProfile chạy staging → intermediate → marts và lập lịch trong lúc máy hoạt động | Kế hoạch tuần 2–3 |
| CloudWatch | Theo dõi vận hành và phát hiện lần chạy lỗi | Kế hoạch tuần 3 |

## Tái lập phần đã triển khai (tuần 1)

1. Mở Learner Lab cá nhân tại `us-east-1`. Tạo bốn bucket S3 đa dụng cho `raw`, `results`, `marts`, `docs`. Chọn tên duy nhất cho từng tài khoản. Bật Block Public Access, dùng mã hóa mặc định. Gắn tag `Project=Analytics-Engineering-dbt`, `Owner=24110009-24110020` theo báo cáo.
2. Trong bucket raw, tạo bốn tiền tố `orders/`, `order_items/`, `customers/`, `products/`. Tải CSV Olist tương ứng vào từng tiền tố. Mỗi tiền tố chỉ chứa dữ liệu cùng schema.
3. Trong Glue, tạo database `raw_ecommerce_db`. Tạo crawler `olist-raw-crawler` trỏ vào bucket raw, chọn role có sẵn `LabRole`, chọn database vừa tạo rồi chạy theo yêu cầu. Khi crawler hoàn tất, kiểm tra tên, cột và kiểu dữ liệu của cả bốn bảng. Nếu header CSV xuất hiện như một hàng dữ liệu, kiểm tra thuộc tính bỏ qua dòng tiêu đề trước khi tính số liệu.
4. Trong Athena Query Editor, chọn `AwsDataCatalog` và database trên. Đặt Query result location vào bucket results của chính tài khoản. Chạy truy vấn bên dưới, đối chiếu tên cột, số dòng trả về và lưu Query execution ID.

```sql
SELECT * FROM raw_ecommerce_db.orders LIMIT 10;
```

Minh chứng hiện có gồm [bốn bucket (`24110009`)](evidence/week1/24110009/02_s3_buckets.png), [resource tags (`24110009`)](evidence/week1/24110009/03_resource_tags.png), [crawler (`24110020`)](evidence/week1/24110020/04_glue_crawler.png), [trạng thái truy vấn (`24110009`)](evidence/week1/24110009/05_athena_completed.png) và [kết quả 10 dòng (`24110009`)](evidence/week1/24110009/06_athena_orders_10_rows.png).

## Kết thúc phiên và dọn tài nguyên

- Cuối mỗi phiên, từng bạn lưu bằng chứng, kiểm tra crawler và truy vấn đã kết thúc. Khi có EC2, dừng máy sau khi lưu log. Kiểm tra EBS và các tài nguyên còn tính phí trong tài khoản của mình trước khi End Lab.
- Khi kết thúc đồ án, sao lưu dữ liệu và tài liệu cần nộp. Tắt lịch chạy, kết thúc EC2 của dự án, kiểm tra volume còn lại, xóa crawler, các bảng và database dành riêng cho đồ án. Xóa đối tượng trong từng bucket của dự án (kể cả phiên bản và delete marker nếu bật versioning), rồi xóa bucket rỗng. Giữ các role có sẵn của Learner Lab.
- Mỗi bạn lưu ảnh trước/sau dọn dẹp và báo cáo Cost Explorer theo dịch vụ và tag của tài khoản mình. Nếu quyền xem hoặc dữ liệu tag chưa sẵn có, ghi rõ giới hạn và thời điểm kiểm tra.

## Theo dõi và nộp bài

- [Worklog 4 tuần của hai thành viên](docs/worklog.md)
- [Khai báo sử dụng AI và bảng đóng góp](docs/ai-usage.md)
- [Checkpoint, tiêu chí chấm và danh sách hồ sơ nộp](docs/submission.md)
