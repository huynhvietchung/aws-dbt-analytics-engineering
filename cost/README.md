# Cost Management & Cleanup (`cost/`)

Thư mục lưu trữ minh chứng kiểm soát ngân sách, phân tích chi phí và nhật ký dọn dẹp tài nguyên trên **AWS Academy Learner Lab** (hạn mức $50/tài khoản) cho cả hai thành viên (`24110009` và `24110020`).

## 1. Bảng theo dõi ngân sách theo tuần

| Tuần | Tài khoản `24110009` (Account: `0158-0352-7569`) | Tài khoản `24110020` (Account: `5489-4987-0838`) | Dịch vụ sử dụng | Trạng thái Cleanup |
| :--- | :--- | :--- | :--- | :--- |
| **Tuần 1** | `$0.00 / $50.00` | `$0.00 / $50.00` | S3, AWS Glue Crawler, Athena | Đã kiểm tra crawler/query hoàn tất và thực hiện **End Lab** |
| **Tuần 2** | `$0.02 / $50.00` | `$0.05 / $50.00` | CloudShell, S3, Glue, Athena, dbt | Kiểm tra truy vấn/crawler hoàn tất và thực hiện **End Lab** |
| **Tuần 3** | *Đang cập nhật* | *Đang cập nhật* | EC2 (`t3.micro`), CloudWatch Logs, CloudFormation, S3, Glue, Athena, dbt | Xóa stack `aws-dbt-week3-automation` / Stop EC2 sau phiên làm việc và **End Lab** |

## 2. Các biện pháp tối ưu chi phí áp dụng
- **Query Engine:** Chọn **Amazon Athena** (serverless, trả phí theo dung lượng dữ liệu quét ~$5/TB) thay vì Amazon Redshift để tránh phát sinh chi phí duy trì cluster theo giờ.
- **Định dạng lưu trữ (Tuần 2+):** Chuyển đổi dữ liệu ở tầng Marts sang định dạng **Parquet** (nén cột) để giảm tối đa dung lượng quét của Athena.
- **Quản lý vòng đời tài nguyên:** Tắt (Stop) EC2 instance ngay sau khi kết thúc phiên thực hành, kiểm tra trạng thái Glue Crawler và nhấn **End Lab** trên Vocareum sau mỗi buổi làm việc.

## 3. Minh chứng ngân sách Tuần 1

### Thành viên 1: Huỳnh Viết Chung (`24110009`)
![Ngân sách Tuần 1 - 24110009](./week1_budget_24110009.png)

### Thành viên 2: Nguyễn Bảo Huy (`24110020`)
![Ngân sách Tuần 1 - 24110020](./week1_budget_24110020.png)

## 4. Minh chứng ngân sách Tuần 2

### Thành viên 1: Huỳnh Viết Chung (`24110009`)
![Ngân sách Tuần 2 - 24110009](./week2_budget_24110009.png)

### Thành viên 2: Nguyễn Bảo Huy (`24110020`)
![Ngân sách Tuần 2 - 24110020](./week2_budget_24110020.png)

## 5. Kế hoạch lưu trữ cuối kỳ
- `final_cost_analysis.md` & ảnh chụp **Lab Budget** cuối kỳ.
- `cleanup_<MSSV>.png`: Ảnh chụp xác nhận đã dừng/xóa tài nguyên (EC2, EBS, Glue Crawler/Database, S3 buckets) khi kết thúc đồ án.
