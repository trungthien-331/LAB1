CREATE TABLE s_region (
    id   NUMBER(7) PRIMARY KEY,
    name VARCHAR2(50) NOT NULL
);

CREATE TABLE s_warehouse (
    id          NUMBER(7) PRIMARY KEY,
    region_id   NUMBER(7) REFERENCES s_region(id),
    address     VARCHAR2(400),
    city        VARCHAR2(30),
    state       VARCHAR2(20),
    country     VARCHAR2(30),
    zip_code    VARCHAR2(15),
    phone       VARCHAR2(25),
    manager_id  NUMBER(7)
);

CREATE TABLE s_title (
    title VARCHAR2(25) PRIMARY KEY
);

CREATE TABLE s_dept (
    id        NUMBER(7) PRIMARY KEY,
    name      VARCHAR2(50) NOT NULL,
    region_id NUMBER(7) REFERENCES s_region(id)
);

CREATE TABLE s_emp (
    id            NUMBER(7) PRIMARY KEY,
    last_name     VARCHAR2(25) NOT NULL,
    first_name    VARCHAR2(25),
    userid        VARCHAR2(25) UNIQUE,
    start_date    DATE,
    comments      VARCHAR2(255),
    manager_id    NUMBER(7) REFERENCES s_emp(id),
    title         VARCHAR2(25) REFERENCES s_title(title),
    dept_id       NUMBER(7) REFERENCES s_dept(id),
    salary        NUMBER(11, 2),
    commission_pct NUMBER(4, 2)
);

CREATE TABLE s_customer (
    id          NUMBER(7) PRIMARY KEY,
    name        VARCHAR2(50) NOT NULL,
    phone       VARCHAR2(25),
    address     VARCHAR2(400),
    city        VARCHAR2(30),
    state       VARCHAR2(20),
    country     VARCHAR2(30),
    zip_code    VARCHAR2(15),
    credit_rating VARCHAR2(15),
    sales_rep_id NUMBER(7) REFERENCES s_emp(id),
    region_id   NUMBER(7) REFERENCES s_region(id),
    comments    VARCHAR2(255)
);

CREATE TABLE s_image (
    id           NUMBER(7) PRIMARY KEY,
    format       VARCHAR2(25),
    use_filename VARCHAR2(1),
    filename     VARCHAR2(255),
    image        BLOB
);

CREATE TABLE s_longtext (
    id           NUMBER(7) PRIMARY KEY,
    use_filename VARCHAR2(1),
    filename     VARCHAR2(255),
    text         CLOB
);

CREATE TABLE s_product (
    id          NUMBER(7) PRIMARY KEY,
    name        VARCHAR2(50) NOT NULL,
    short_desc  VARCHAR2(255),
    longtext_id NUMBER(7) REFERENCES s_longtext(id),
    image_id    NUMBER(7) REFERENCES s_image(id),
    suggested_whlsl_price NUMBER(11, 2),
    whlsl_units VARCHAR2(25)
);

CREATE TABLE s_ord (
    id            NUMBER(7) PRIMARY KEY,
    customer_id   NUMBER(7) NOT NULL REFERENCES s_customer(id),
    date_ordered  DATE,
    date_shipped  DATE,
    sales_rep_id  NUMBER(7) REFERENCES s_emp(id),
    total         NUMBER(11, 2),
    payment_type  VARCHAR2(15),
    order_filled  VARCHAR2(1)
);

CREATE TABLE s_item (
    ord_id      NUMBER(7) REFERENCES s_ord(id),
    item_id     NUMBER(7),
    product_id  NUMBER(7) REFERENCES s_product(id),
    price       NUMBER(11, 2),
    quantity    NUMBER(9),
    quantity_shipped NUMBER(9),
    PRIMARY KEY (ord_id, item_id)
);

CREATE TABLE s_inventory (
    product_id   NUMBER(7) REFERENCES s_product(id),
    warehouse_id NUMBER(7) REFERENCES s_warehouse(id),
    amount_in_stock NUMBER(9),
    reorder_point NUMBER(9),
    max_in_stock NUMBER(9),
    out_of_stock_explanation VARCHAR2(255),
    restock_date DATE,
    PRIMARY KEY (product_id, warehouse_id)
);

Nhập dữ liệu

-- 1. Chèn Vùng (S_REGION)
INSERT INTO s_region (id, name) VALUES (1, 'North America');
INSERT INTO s_region (id, name) VALUES (2, 'Europe');

-- 2. Chèn Danh hiệu (S_TITLE)
INSERT INTO s_title (title) VALUES ('President');
INSERT INTO s_title (title) VALUES ('Sales Rep');
INSERT INTO s_title (title) VALUES ('Stock Clerk');

-- 3. Chèn Phòng ban (S_DEPT)
INSERT INTO s_dept (id, name, region_id) VALUES (10, 'Administration', 1);
INSERT INTO s_dept (id, name, region_id) VALUES (31, 'Sales', 1);
INSERT INTO s_dept (id, name, region_id) VALUES (41, 'Operations', 1);
INSERT INTO s_dept (id, name, region_id) VALUES (50, 'Marketing', 2);

-- 4. Chèn Nhân viên (S_EMP) - Carmen là sếp tổng (manager_id null)
INSERT INTO s_emp (id, last_name, first_name, userid, start_date, dept_id, title, salary) 
VALUES (1, 'Velasquez', 'Carmen', 'cvelasqu', TO_DATE('03-03-1990', 'DD-MM-YYYY'), 10, 'President', 2500);

-- Chèn nhân viên Nga Sieu (Mã 2), do Carmen (Mã 1) quản lý
INSERT INTO s_emp (id, last_name, first_name, userid, start_date, dept_id, title, salary, manager_id) 
VALUES (2, 'Nga', 'Sieu', 'snga', TO_DATE('14-05-1991', 'DD-MM-YYYY'), 31, 'Sales Rep', 1500, 1);

-- 5. Chèn Khách hàng (S_CUSTOMER)
INSERT INTO s_customer (id, name, city, region_id, sales_rep_id) 
VALUES (201, 'Unisports', 'New York', 1, 2);

-- 6. Chèn Sản phẩm (S_PRODUCT)
INSERT INTO s_product (id, name, short_desc, suggested_whlsl_price) 
VALUES (1, 'Bicycle Helmet', 'Safety helmet for bicycle', 50);
INSERT INTO s_product (id, name, short_desc, suggested_whlsl_price) 
VALUES (2, 'Mountain Bike', 'Professional bicycle', 1200);

Bài 2 
-- 1. Hiển thị tên, mã khách hàng. Tiêu đề: Tên khách hàng, Mã khách hàng
SELECT name AS "Tên khách hàng", id AS "Mã khách hàng" 
FROM s_customer;

-- 2. Họ, tên, mã phòng của nhân viên phòng 10, 50. Sắp xếp theo tên (First_name) 
SELECT last_name, first_name, dept_id 
FROM s_emp 
WHERE dept_id IN (10, 50) 
ORDER BY first_name;

-- 3. Hiển thị tất cả nhân viên có tên (First_name) chứa chữ "S"
SELECT * FROM s_emp 
WHERE UPPER(first_name) LIKE '%S%';

-- 4. Hiển thị tên truy cập và ngày bắt đầu làm việc (từ 14/5/1990 đến 26/5/1991)
SELECT userid, start_date 
FROM s_emp 
WHERE start_date BETWEEN TO_DATE('14/05/1990', 'DD/MM/YYYY') AND TO_DATE('26/05/1991', 'DD/MM/YYYY');

-- 5. Hiển thị họ tên và lương của các nhân viên có mức lương từ 1000 đến 2000
SELECT last_name, first_name, salary 
FROM s_emp 
WHERE salary BETWEEN 1000 AND 2000;

-- 6. Lập danh sách NV phòng 31, 42, 50 có mức lương trên 1350. 
SELECT last_name || ' ' || first_name AS "Employee Name", salary AS "Monthly Salary"
FROM s_emp 
WHERE dept_id IN (31, 42, 50) AND salary > 1350;

-- 7. Hiển thị tên và ngày bắt đầu làm việc của mỗi nhân viên vào làm trong năm 1991 
SELECT first_name, start_date 
FROM s_emp 
WHERE TO_CHAR(start_date, 'YYYY') = '1991';

-- 8. Hiển thị họ tên của tất cả nhân viên không có người quản lý
SELECT last_name, first_name 
FROM s_emp 
WHERE manager_id IS NULL;

-- 9. Hiển thị danh sách nhân viên có tên (First_name) bắt đầu với ký tự từ A đến P. Sắp xếp theo tên.
SELECT * FROM s_emp 
WHERE SUBSTR(first_name, 1, 1) BETWEEN 'A' AND 'P' 
ORDER BY first_name;

-- 10. Hiển thị tên sản phẩm và mô tả ngắn gọn (short_desc) có từ "bicycle"
SELECT name, short_desc 
FROM s_product 
WHERE LOWER(short_desc) LIKE '%bicycle%';

-- 11. Hiển thị tên sản phẩm của những sản phẩm có SHORT_DESC là NULL
SELECT name FROM s_product 
WHERE short_desc IS NULL;

-- 12. Hiển thị tên nhân viên và chức vụ nằm trong dấu ngoặc đơn "()"
-- Ví dụ: Nguyen Van Tam (Quản lý)
SELECT first_name || ' ' || last_name || ' (' || title || ')' AS "Thông tin nhân viên" 
FROM s_emp;

Bài 3
-- 1. Hiển thị tên nhân viên, tiền lương và mức lương được tăng thêm 15%
SELECT first_name, salary, salary * 1.15 AS "New Salary" 
FROM s_emp;

-- 2. Hiển thị tên của mỗi nhân viên, ngày tuyển dụng và ngày xem xét tăng lương (6 tháng sau).
-- Định dạng ngày: "Eighth of May 1992"
SELECT last_name, 
       TO_CHAR(start_date, 'Ddspth "of" Month YYYY') AS "Start Date",
       TO_CHAR(ADD_MONTHS(start_date, 6), 'Ddspth "of" Month YYYY') AS "Review Date"
FROM s_emp;

-- 3. Hiển thị tên sản phẩm của tất cả các sản phẩm có chữ "S" trong tên
SELECT name 
FROM s_product 
WHERE name LIKE '%S%';

-- 4. Với mỗi nhân viên, hãy tính số tháng thâm niên của nhân viên đó. 
-- Làm tròn đến tháng gần nhất.
SELECT last_name, first_name, 
       ROUND(MONTHS_BETWEEN(SYSDATE, start_date)) AS "Tenure Months"
FROM s_emp;

-- 5. Hiển thị những quản lý (manager_id) không có người quản lý (manager_id IS NULL)
SELECT id, last_name, first_name 
FROM s_emp 
WHERE manager_id IS NULL;

-- 6. Hiển thị mức cao nhất và mức thấp nhất của đơn hàng trong bảng S_ORD. 
-- Đặt tên các cột tương ứng là Highest và Lowest.
SELECT MAX(total) AS "Highest", MIN(total) AS "Lowest" 
FROM s_ord;

-- 7. Hiển thị các chức vụ (title) khác nhau của nhân viên (Không trùng lặp)
SELECT DISTINCT title 
FROM s_emp;

-- 8. Hiển thị giá trung bình của tất cả các sản phẩm
SELECT AVG(suggested_whlsl_price) AS "Average Product Price" 
FROM s_product;

Bài 4:
-- 1. Hiển thị tên sản phẩm, mã sản phẩm và số lượng từng sản phẩm trong đơn hàng số 101.
-- Cột số lượng đặt tên là ORDERED.
SELECT p.name, p.id, i.quantity AS "ORDERED"
FROM s_product p
JOIN s_item i ON p.id = i.product_id
WHERE i.ord_id = 101;

-- 2. Hiển thị mã khách hàng và mã đơn hàng của tất cả khách hàng (kể cả khách chưa đặt hàng).
-- Sắp xếp theo mã khách hàng.
SELECT c.id AS "Customer_ID", o.id AS "Order_ID"
FROM s_customer c
LEFT JOIN s_ord o ON c.id = o.customer_id
ORDER BY c.id;

-- 3. Hiển thị mã khách hàng, mã sản phẩm và số lượng đặt hàng của các đơn hàng giá trị > 100.000.
SELECT o.customer_id, i.product_id, i.quantity
FROM s_ord o
JOIN s_item i ON o.id = i.ord_id
WHERE o.total > 100000;

Bài 5
-- 1. Mã người quản lý và số nhân viên họ đang quản lý.
SELECT manager_id, COUNT(id) AS "Total_Employees"
FROM s_emp
WHERE manager_id IS NOT NULL
GROUP BY manager_id;

-- 2. Những người quản lý từ 2 nhân viên trở lên (Sửa lại từ 20 thành 2 cho phù hợp dữ liệu mẫu).
SELECT manager_id, COUNT(id)
FROM s_emp
GROUP BY manager_id
HAVING COUNT(id) >= 2;

-- 3. Mã vùng, tên vùng và số phòng ban trực thuộc mỗi vùng.
SELECT r.id, r.name, COUNT(d.id)
FROM s_region r
LEFT JOIN s_dept d ON r.id = d.region_id
GROUP BY r.id, r.name;

-- 4. Tên khách hàng và số lượng đơn hàng của mỗi khách hàng.
SELECT c.name, COUNT(o.id) AS "Order_Count"
FROM s_customer c
LEFT JOIN s_ord o ON c.id = o.customer_id
GROUP BY c.name;

-- 5. Khách hàng có số đơn hàng nhiều nhất.
SELECT name FROM (
    SELECT c.name, COUNT(o.id)
    FROM s_customer c
    JOIN s_ord o ON c.id = o.customer_id
    GROUP BY c.name
    ORDER BY COUNT(o.id) DESC
) WHERE ROWNUM = 1;

-- 6. Khách hàng có tổng tiền mua hàng lớn nhất.
SELECT name FROM (
    SELECT c.name, SUM(o.total)
    FROM s_customer c
    JOIN s_ord o ON c.id = o.customer_id
    GROUP BY c.name
    ORDER BY SUM(o.total) DESC
) WHERE ROWNUM = 1;Đỗ Trung Thiện
12_ĐH_CNTT4
MSSV:1250080182
BT_TH_BUOI_1
Tạo Các bảng 
CREATE TABLE s_region (
    id   NUMBER(7) PRIMARY KEY,
    name VARCHAR2(50) NOT NULL
);

CREATE TABLE s_warehouse (
    id          NUMBER(7) PRIMARY KEY,
    region_id   NUMBER(7) REFERENCES s_region(id),
    address     VARCHAR2(400),
    city        VARCHAR2(30),
    state       VARCHAR2(20),
    country     VARCHAR2(30),
    zip_code    VARCHAR2(15),
    phone       VARCHAR2(25),
    manager_id  NUMBER(7)
);

CREATE TABLE s_title (
    title VARCHAR2(25) PRIMARY KEY
);

CREATE TABLE s_dept (
    id        NUMBER(7) PRIMARY KEY,
    name      VARCHAR2(50) NOT NULL,
    region_id NUMBER(7) REFERENCES s_region(id)
);

CREATE TABLE s_emp (
    id            NUMBER(7) PRIMARY KEY,
    last_name     VARCHAR2(25) NOT NULL,
    first_name    VARCHAR2(25),
    userid        VARCHAR2(25) UNIQUE,
    start_date    DATE,
    comments      VARCHAR2(255),
    manager_id    NUMBER(7) REFERENCES s_emp(id),
    title         VARCHAR2(25) REFERENCES s_title(title),
    dept_id       NUMBER(7) REFERENCES s_dept(id),
    salary        NUMBER(11, 2),
    commission_pct NUMBER(4, 2)
);

CREATE TABLE s_customer (
    id          NUMBER(7) PRIMARY KEY,
    name        VARCHAR2(50) NOT NULL,
    phone       VARCHAR2(25),
    address     VARCHAR2(400),
    city        VARCHAR2(30),
    state       VARCHAR2(20),
    country     VARCHAR2(30),
    zip_code    VARCHAR2(15),
    credit_rating VARCHAR2(15),
    sales_rep_id NUMBER(7) REFERENCES s_emp(id),
    region_id   NUMBER(7) REFERENCES s_region(id),
    comments    VARCHAR2(255)
);

CREATE TABLE s_image (
    id           NUMBER(7) PRIMARY KEY,
    format       VARCHAR2(25),
    use_filename VARCHAR2(1),
    filename     VARCHAR2(255),
    image        BLOB
);

CREATE TABLE s_longtext (
    id           NUMBER(7) PRIMARY KEY,
    use_filename VARCHAR2(1),
    filename     VARCHAR2(255),
    text         CLOB
);

CREATE TABLE s_product (
    id          NUMBER(7) PRIMARY KEY,
    name        VARCHAR2(50) NOT NULL,
    short_desc  VARCHAR2(255),
    longtext_id NUMBER(7) REFERENCES s_longtext(id),
    image_id    NUMBER(7) REFERENCES s_image(id),
    suggested_whlsl_price NUMBER(11, 2),
    whlsl_units VARCHAR2(25)
);

CREATE TABLE s_ord (
    id            NUMBER(7) PRIMARY KEY,
    customer_id   NUMBER(7) NOT NULL REFERENCES s_customer(id),
    date_ordered  DATE,
    date_shipped  DATE,
    sales_rep_id  NUMBER(7) REFERENCES s_emp(id),
    total         NUMBER(11, 2),
    payment_type  VARCHAR2(15),
    order_filled  VARCHAR2(1)
);

CREATE TABLE s_item (
    ord_id      NUMBER(7) REFERENCES s_ord(id),
    item_id     NUMBER(7),
    product_id  NUMBER(7) REFERENCES s_product(id),
    price       NUMBER(11, 2),
    quantity    NUMBER(9),
    quantity_shipped NUMBER(9),
    PRIMARY KEY (ord_id, item_id)
);

CREATE TABLE s_inventory (
    product_id   NUMBER(7) REFERENCES s_product(id),
    warehouse_id NUMBER(7) REFERENCES s_warehouse(id),
    amount_in_stock NUMBER(9),
    reorder_point NUMBER(9),
    max_in_stock NUMBER(9),
    out_of_stock_explanation VARCHAR2(255),
    restock_date DATE,
    PRIMARY KEY (product_id, warehouse_id)
);

Nhập dữ liệu

-- 1. Chèn Vùng (S_REGION)
INSERT INTO s_region (id, name) VALUES (1, 'North America');
INSERT INTO s_region (id, name) VALUES (2, 'Europe');

-- 2. Chèn Danh hiệu (S_TITLE)
INSERT INTO s_title (title) VALUES ('President');
INSERT INTO s_title (title) VALUES ('Sales Rep');
INSERT INTO s_title (title) VALUES ('Stock Clerk');

-- 3. Chèn Phòng ban (S_DEPT)
INSERT INTO s_dept (id, name, region_id) VALUES (10, 'Administration', 1);
INSERT INTO s_dept (id, name, region_id) VALUES (31, 'Sales', 1);
INSERT INTO s_dept (id, name, region_id) VALUES (41, 'Operations', 1);
INSERT INTO s_dept (id, name, region_id) VALUES (50, 'Marketing', 2);

-- 4. Chèn Nhân viên (S_EMP) - Carmen là sếp tổng (manager_id null)
INSERT INTO s_emp (id, last_name, first_name, userid, start_date, dept_id, title, salary) 
VALUES (1, 'Velasquez', 'Carmen', 'cvelasqu', TO_DATE('03-03-1990', 'DD-MM-YYYY'), 10, 'President', 2500);

-- Chèn nhân viên Nga Sieu (Mã 2), do Carmen (Mã 1) quản lý
INSERT INTO s_emp (id, last_name, first_name, userid, start_date, dept_id, title, salary, manager_id) 
VALUES (2, 'Nga', 'Sieu', 'snga', TO_DATE('14-05-1991', 'DD-MM-YYYY'), 31, 'Sales Rep', 1500, 1);

-- 5. Chèn Khách hàng (S_CUSTOMER)
INSERT INTO s_customer (id, name, city, region_id, sales_rep_id) 
VALUES (201, 'Unisports', 'New York', 1, 2);

-- 6. Chèn Sản phẩm (S_PRODUCT)
INSERT INTO s_product (id, name, short_desc, suggested_whlsl_price) 
VALUES (1, 'Bicycle Helmet', 'Safety helmet for bicycle', 50);
INSERT INTO s_product (id, name, short_desc, suggested_whlsl_price) 
VALUES (2, 'Mountain Bike', 'Professional bicycle', 1200);

Bài 2 
-- 1. Hiển thị tên, mã khách hàng. Tiêu đề: Tên khách hàng, Mã khách hàng
SELECT name AS "Tên khách hàng", id AS "Mã khách hàng" 
FROM s_customer;

-- 2. Họ, tên, mã phòng của nhân viên phòng 10, 50. Sắp xếp theo tên (First_name) 
SELECT last_name, first_name, dept_id 
FROM s_emp 
WHERE dept_id IN (10, 50) 
ORDER BY first_name;

-- 3. Hiển thị tất cả nhân viên có tên (First_name) chứa chữ "S"
SELECT * FROM s_emp 
WHERE UPPER(first_name) LIKE '%S%';

-- 4. Hiển thị tên truy cập và ngày bắt đầu làm việc (từ 14/5/1990 đến 26/5/1991)
SELECT userid, start_date 
FROM s_emp 
WHERE start_date BETWEEN TO_DATE('14/05/1990', 'DD/MM/YYYY') AND TO_DATE('26/05/1991', 'DD/MM/YYYY');

-- 5. Hiển thị họ tên và lương của các nhân viên có mức lương từ 1000 đến 2000
SELECT last_name, first_name, salary 
FROM s_emp 
WHERE salary BETWEEN 1000 AND 2000;

-- 6. Lập danh sách NV phòng 31, 42, 50 có mức lương trên 1350. 
SELECT last_name || ' ' || first_name AS "Employee Name", salary AS "Monthly Salary"
FROM s_emp 
WHERE dept_id IN (31, 42, 50) AND salary > 1350;

-- 7. Hiển thị tên và ngày bắt đầu làm việc của mỗi nhân viên vào làm trong năm 1991 
SELECT first_name, start_date 
FROM s_emp 
WHERE TO_CHAR(start_date, 'YYYY') = '1991';

-- 8. Hiển thị họ tên của tất cả nhân viên không có người quản lý
SELECT last_name, first_name 
FROM s_emp 
WHERE manager_id IS NULL;

-- 9. Hiển thị danh sách nhân viên có tên (First_name) bắt đầu với ký tự từ A đến P. Sắp xếp theo tên.
SELECT * FROM s_emp 
WHERE SUBSTR(first_name, 1, 1) BETWEEN 'A' AND 'P' 
ORDER BY first_name;

-- 10. Hiển thị tên sản phẩm và mô tả ngắn gọn (short_desc) có từ "bicycle"
SELECT name, short_desc 
FROM s_product 
WHERE LOWER(short_desc) LIKE '%bicycle%';

-- 11. Hiển thị tên sản phẩm của những sản phẩm có SHORT_DESC là NULL
SELECT name FROM s_product 
WHERE short_desc IS NULL;

-- 12. Hiển thị tên nhân viên và chức vụ nằm trong dấu ngoặc đơn "()"
-- Ví dụ: Nguyen Van Tam (Quản lý)
SELECT first_name || ' ' || last_name || ' (' || title || ')' AS "Thông tin nhân viên" 
FROM s_emp;

Bài 3
-- 1. Hiển thị tên nhân viên, tiền lương và mức lương được tăng thêm 15%
SELECT first_name, salary, salary * 1.15 AS "New Salary" 
FROM s_emp;

-- 2. Hiển thị tên của mỗi nhân viên, ngày tuyển dụng và ngày xem xét tăng lương (6 tháng sau).
-- Định dạng ngày: "Eighth of May 1992"
SELECT last_name, 
       TO_CHAR(start_date, 'Ddspth "of" Month YYYY') AS "Start Date",
       TO_CHAR(ADD_MONTHS(start_date, 6), 'Ddspth "of" Month YYYY') AS "Review Date"
FROM s_emp;

-- 3. Hiển thị tên sản phẩm của tất cả các sản phẩm có chữ "S" trong tên
SELECT name 
FROM s_product 
WHERE name LIKE '%S%';

-- 4. Với mỗi nhân viên, hãy tính số tháng thâm niên của nhân viên đó. 
-- Làm tròn đến tháng gần nhất.
SELECT last_name, first_name, 
       ROUND(MONTHS_BETWEEN(SYSDATE, start_date)) AS "Tenure Months"
FROM s_emp;

-- 5. Hiển thị những quản lý (manager_id) không có người quản lý (manager_id IS NULL)
SELECT id, last_name, first_name 
FROM s_emp 
WHERE manager_id IS NULL;

-- 6. Hiển thị mức cao nhất và mức thấp nhất của đơn hàng trong bảng S_ORD. 
-- Đặt tên các cột tương ứng là Highest và Lowest.
SELECT MAX(total) AS "Highest", MIN(total) AS "Lowest" 
FROM s_ord;

-- 7. Hiển thị các chức vụ (title) khác nhau của nhân viên (Không trùng lặp)
SELECT DISTINCT title 
FROM s_emp;

-- 8. Hiển thị giá trung bình của tất cả các sản phẩm
SELECT AVG(suggested_whlsl_price) AS "Average Product Price" 
FROM s_product;

Bài 4:
-- 1. Hiển thị tên sản phẩm, mã sản phẩm và số lượng từng sản phẩm trong đơn hàng số 101.
-- Cột số lượng đặt tên là ORDERED.
SELECT p.name, p.id, i.quantity AS "ORDERED"
FROM s_product p
JOIN s_item i ON p.id = i.product_id
WHERE i.ord_id = 101;

-- 2. Hiển thị mã khách hàng và mã đơn hàng của tất cả khách hàng (kể cả khách chưa đặt hàng).
-- Sắp xếp theo mã khách hàng.
SELECT c.id AS "Customer_ID", o.id AS "Order_ID"
FROM s_customer c
LEFT JOIN s_ord o ON c.id = o.customer_id
ORDER BY c.id;

-- 3. Hiển thị mã khách hàng, mã sản phẩm và số lượng đặt hàng của các đơn hàng giá trị > 100.000.
SELECT o.customer_id, i.product_id, i.quantity
FROM s_ord o
JOIN s_item i ON o.id = i.ord_id
WHERE o.total > 100000;

Bài 5
-- 1. Mã người quản lý và số nhân viên họ đang quản lý.
SELECT manager_id, COUNT(id) AS "Total_Employees"
FROM s_emp
WHERE manager_id IS NOT NULL
GROUP BY manager_id;

-- 2. Những người quản lý từ 2 nhân viên trở lên (Sửa lại từ 20 thành 2 cho phù hợp dữ liệu mẫu).
SELECT manager_id, COUNT(id)
FROM s_emp
GROUP BY manager_id
HAVING COUNT(id) >= 2;

-- 3. Mã vùng, tên vùng và số phòng ban trực thuộc mỗi vùng.
SELECT r.id, r.name, COUNT(d.id)
FROM s_region r
LEFT JOIN s_dept d ON r.id = d.region_id
GROUP BY r.id, r.name;

-- 4. Tên khách hàng và số lượng đơn hàng của mỗi khách hàng.
SELECT c.name, COUNT(o.id) AS "Order_Count"
FROM s_customer c
LEFT JOIN s_ord o ON c.id = o.customer_id
GROUP BY c.name;

-- 5. Khách hàng có số đơn hàng nhiều nhất.
SELECT name FROM (
    SELECT c.name, COUNT(o.id)
    FROM s_customer c
    JOIN s_ord o ON c.id = o.customer_id
    GROUP BY c.name
    ORDER BY COUNT(o.id) DESC
) WHERE ROWNUM = 1;

-- 6. Khách hàng có tổng tiền mua hàng lớn nhất.
SELECT name FROM (
    SELECT c.name, SUM(o.total)
    FROM s_customer c
    JOIN s_ord o ON c.id = o.customer_id
    GROUP BY c.name
    ORDER BY SUM(o.total) DESC
) WHERE ROWNUM = 1;