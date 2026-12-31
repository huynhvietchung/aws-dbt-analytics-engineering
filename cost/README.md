# Cost Management & Cleanup (`cost/`)

Thư mục lưu trữ minh chứng kiểm soát ngân sách, phân tích chi phí và nhật ký dọn dẹp tài nguyên trên **AWS Academy Learner Lab** (hạn mức $50/tài khoản) cho cả hai thành viên (`24110009` và `24110020`).

## 1. Bảng theo dõi ngân sách theo tuần

| Tuần | Tài khoản `24110009` (Account: `0158-0352-7569`) | Tài khoản `24110020` (Account: `5489-4987-0838`) | Dịch vụ sử dụng | Trạng thái Cleanup |
| :--- | :--- | :--- | :--- | :--- |
| **Tuần 1** | `$0.00 / $50.00` | `$0.00 / $50.00` | S3, AWS Glue Crawler, Athena | Đã kiểm tra crawler/query hoàn tất và thực hiện **End Lab** |
| **Tuần 2** | `$0.02 / $50.00` | `$0.05 / $50.00` | CloudShell, S3, Glue, Athena, dbt | Kiểm tra truy vấn/crawler hoàn tất và thực hiện **End Lab** |
| **Tuần 3** | `$0.06 / $50.00` | `$0.06 / $50.00` | EC2 (`t3.micro`), CloudWatch Logs, CloudFormation, S3, Glue, Athena, dbt | Kiểm tra stack `aws-dbt-week3-automation` / Stop EC2 và thực hiện **End Lab** |
| **Tuần 4** | `$0.30 / $50.00` *(Lab Budget)* | `$0.06` *(Console)* / `$0.10 / $50.00` *(Lab Budget)* | EC2, CloudShell, S3, Glue, Athena, dbt, Cost Explorer | **24110009:** Stop EC2 `i-049ed81c080da0f7e` & kiểm tra tài nguyên còn lại.<br>**24110020:** Xóa sạch Glue Crawler `olist-raw-crawler`, 2 Glue DBs & 4 S3 Buckets, bấm **End Lab**. |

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

## 5. Minh chứng ngân sách Tuần 3

### Thành viên 1: Huỳnh Viết Chung (`24110009`)
![Ngân sách Tuần 3 - 24110009](./week3_budget_24110009.png)

### Thành viên 2: Nguyễn Bảo Huy (`24110020`)
![Ngân sách Tuần 3 - 24110020](./week3_budget_24110020.png)

## 6. Minh chứng ngân sách & Cleanup Tuần 4

### Thành viên 1: Huỳnh Viết Chung (`24110009`)
- Ngân sách Learner Lab (`$0.30 / $50.00`):
![Ngân sách Tuần 4 - 24110009](./week4_budget_24110009.jpg)
- Chi tiết Cost Explorer & Cleanup EC2: [Cost Explorer](../evidence/week4/24110009/07-cost-explorer-estimated.jpg) · [EC2 Stopped](../evidence/week4/24110009/10-ec2-stopped.jpg) · [Tài nguyên còn lại](../evidence/week4/24110009/11-remaining-resources.jpg)

### Thành viên 2: Nguyễn Bảo Huy (`24110020`)
- Chi phí AWS Console (`$0.06`, Learner Lab `$0.10 / $50.00`):
![Ngân sách Tuần 4 - 24110020](./week4_budget_24110020.png)
- Chi tiết Lab Budget & Cleanup S3/Glue/Athena: [Lab Budget](../evidence/week4/24110020/04_lab_budget_24110020.png) · [Trước Cleanup](../evidence/week4/24110020/05_before_cleanup_24110020.png) · [Sau Cleanup](../evidence/week4/24110020/06_after_cleanup_24110020.png)
