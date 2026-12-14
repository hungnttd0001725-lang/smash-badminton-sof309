# SQL Schema & DDL Rules

## Cac quy tac thiet ke CSDL bat buoc:
1. **Khoa chinh (Primary Key)**: Moi bang phai co it nhat mot khoa chinh (`PRIMARY KEY` hoac `IDENTITY`).
2. **Cam lenh nguy hiem**: Khong duoc chua cac lenh huy diet vo dieu kien (`DROP DATABASE`, `TRUNCATE TABLE` tren du lieu san xuat).
3. **Chi muc (Indexing)**: Cac cot thuong xuyen dung trong menh de `WHERE` hoac `JOIN` (khoa ngoai `FOREIGN KEY`) phai duoc tao INDEX.
4. **Kieu du lieu**: Su dung kieu du lieu phu hop: `NVARCHAR` cho van ban co dau tieng Viet, `DECIMAL(18,2)` cho tien te, `DATETIME` cho thoi gian.

