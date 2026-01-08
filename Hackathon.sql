
create database Hackathon;
use Hackathon;


create table Customers
(
    customer_id VARCHAR(10) primary key,
    full_name   varchar(100) not null,
    phone       varchar(15)  not null unique,
    address     varchar(200) not null
);

create table InsuranceAgents
(
    agent_id            varchar(10) primary key,
    full_name           varchar(100) not null,
    region              varchar(50)  not null,
    years_of_experience int check (years_of_experience >= 0),
    commission_rate     decimal(5, 2) check (commission_rate >= 0)
);

create table Policies
(
    policy_id   int primary key auto_increment,
    customer_id varchar(10),
    agent_id    varchar(10),
    start_date  TIMESTAMP not null,
    end_date    TIMESTAMP not null,
    status      Enum ('Active', 'Expired','Cancelled'),
    foreign key (customer_id) references Customers (customer_id),
    foreign key (agent_id) references InsuranceAgents (agent_id)
);

create table ClaimPayments
(
    payment_id     int auto_increment primary key,
    policy_id      int,
    payment_method varchar(50) not null,
    payment_date   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    amount         DECIMAL(15, 2) check (amount > 0),
    foreign key (policy_id) references Policies (policy_id)
);

insert into Customers(customer_id, full_name, phone, address)
values ('C001', 'Nguyen Van An', '0912345678', 'Hanoi, Vietnam'),
       ('C002', 'Tran Thi Binh', '0923456789', 'Ho Chi Minh, Vietnam'),
       ('C003', 'Le Minh Chau', '0934567890', 'Da Nang,, Vietnam'),
       ('C004', 'Pham HoangDuc', '0945678901', 'Can Tho, Vietnam'),
       ('C005', 'Vu Thi Hoa', '0956789012', 'Hai Phong,Vietnam');

insert into InsuranceAgents(agent_id, full_name, region, years_of_experience, commission_rate)
values ('A001', 'Nguyen Van Minh', 'Mien Bac', 10, 5.50),
       ('A002', 'Tran Thi Lan', 'Mien Nam ', 15, 7.00),
       ('A003', 'Le Hoang Nam', 'Mien Trung', 8, 4.50),
       ('A004', 'Pham Quang Huy', 'Mien Tay', 20, 8.00),
       ('A005', 'Vu Thi Mai', 'Mien Bac ', 5, 3.50);

insert into Policies(policy_id, customer_id, agent_id, start_date, end_date, status)
values (1, 'C001', 'A001', '2024-01-01 08:00:00 ', '2025-01-01 08:00:00', 'Active'),
       (2, 'C002', 'A002', '2024-02-01 09:30:00', '2025-02-01 09:30:00', 'Active'),
       (3, 'C003', 'A003', '2023-03-02 10:00:00', '2024-03-02 10:00:00', 'Active'),
       (4, 'C004', 'A004', '2024-05-02 14:00:00', '2025-05-02 14:00:00', 'Active'),
       (5, 'C005', 'A005', '2024-06-03 15:30:00', '2025-06-03 15:30:00', 'Active');

insert into ClaimPayments(payment_id, policy_id, payment_method, payment_date, amount)
VALUES (1, 1, 'Bank Transfer', '2024-05-01 08:45:00', 5000000.00),
       (2, 2, 'Bank Transfer', '2024-06-01 10:00:00', 7500000.00),
       (3, 4, 'Cash', '2024-08-02 15:00:00', 2000000.00),
       (4, 1, 'Bank Transfer', '2024-09-04 11:00:00', 3000000.00),
       (5, 3, 'Credit Card', '2023-10-05 14:00:00 ', 1500000.00);


# 3. Viết câu lệnh thay đổi địa chỉ của khách hàng có customer_id = 'C002' thành "District
# 1, Ho Chi Minh City".

UPDATE Customers
SET address = 'District 1, Ho Chi Minh City'
WHERE customer_id = 'C002';

# 4. Thay đổi trạng thái nhân viên:. Nhân viên có mã A001 đạt thành tích tốt, hãy tăng
# years_of_experience thêm 2 năm và tăng commission_rate thêm 1.5%.

UPDATE InsuranceAgents
SET years_of_experience = years_of_experience + 2,
    commission_rate     = commission_rate + 1.50
WHERE agent_id = 'A001';


# 5. Xóa dữ liệu có điều kiện. Viết câu lệnh xóa tất cả các hợp đồng trong bảng Policies
# có trạng thái là "Cancelled" và ngày bắt đầu trước ngày "2024-06-15".

DELETE
FROM Policies
WHERE status = 'Cancelled'
  AND start_date < '2024-06-15';

#
# PHẦN 2: Truy vấn dữ liệu cơ bản
# 6. Liệt kê danh sách các nhân viên bảo hiểm gồm: agent_id, full_name, region có số
# năm kinh nghiệm (years_of_experience) trên 8 năm.
select *
from InsuranceAgents
where years_of_experience > 8;


# 7. Lấy thông tin customer_id, full_name, phone của những khách hàng có tên chứa từ
# khóa "Nguyen".

SELECT customer_id, full_name, phone
FROM Customers
WHERE full_name LIKE '%Nguyen%';

# 8. Hiển thị danh sách tất cả các hợp đồng gồm: policy_id, start_date, status, sắp xếp
# theo ngày bắt đầu (start_date) giảm dần.
select *
from Policies
order by Policies.start_date Desc;


# 9. Lấy thông tin 3 bản ghi đầu tiên trong bảng ClaimPayments có phương thức thanh
# toán là 'Bank Transfer'.
select *
from ClaimPayments
where payment_method = 'Bank Transfer'
limit 3;

# 10. Hiển thị thông tin gồm mã nhân viên (agent_id) và tên nhân viên (full_name) từ bảng
# InsuranceAgents, bỏ qua 2 bản ghi đầu tiên và lấy 3 bản ghi tiếp theo (LIMIT và OFFSET).
select *
from InsuranceAgents
limit 3 offset 2;

# PHẦN 3: Truy vấn dữ liệu nâng cao
# 11. Hiển thị danh sách hợp đồng gồm: policy_id, customer_name (từ bảng Customers),
# agent_name (từ bảng InsuranceAgents) và status. Chỉ lấy những hợp đồng có trạng thái là
# 'Active'.

select Policies.policy_id,
       (select Customers.full_name
        from Customers
        where Policies.customer_id = Customers.customer_id) as 'customer_name',
       (select InsuranceAgents.full_name
        from InsuranceAgents
        where InsuranceAgents.agent_id = Policies.agent_id) as 'agent_name',
       Policies.start_date,
       Policies.end_date,
       Policies.status
from Policies
where status = 'Active';

# 12. Liệt kê tất cả các nhân viên trong hệ thống gồm: agent_id, full_name và policy_id
# tương ứng. Kết quả phải bao gồm cả những nhân viên chưa từng ký hợp đồng nào (Sử
# dụng LEFT JOIN).

SELECT i.agent_id,
       i.full_name,
       p.policy_id
FROM InsuranceAgents i
         LEFT JOIN Policies p
                   ON i.agent_id = p.agent_id;

# 13. Tính tổng tiền bồi thường (SUM(amount)) theo từng phương thức thanh toán
# (payment_method). Kết quả hiển thị 2 cột: payment_method và Total_Payout.

SELECT payment_method,
       SUM(amount) AS Total_Payout
FROM ClaimPayments
GROUP BY payment_method;

# 14. Thống kê số lượng hợp đồng mà mỗi nhân viên đã ký. Hiển thị agent_id, full_name
# và Total_Policies. Chỉ hiện những nhân viên có từ 1 hợp đồng trở lên.

SELECT i.agent_id,
       i.full_name,
       COUNT(p.policy_id) AS Total_Policies
FROM InsuranceAgents i
         JOIN Policies p
              ON i.agent_id = p.agent_id
GROUP BY i.agent_id, i.full_name
HAVING COUNT(p.policy_id) >= 1;

# 15. Lấy thông tin chi tiết các nhân viên (agent_id, full_name, commission_rate) có mức
# hoa hồng cao hơn mức hoa hồng trung bình của tất cả các nhân viên.
select *
from InsuranceAgents
where commission_rate > (select AVG(commission_rate) from InsuranceAgents);


# 16. Hiển thị customer_id và full_name của những khách hàng đã từng có yêu cầu bồi
# thường (Claim) với số tiền lớn hơn 5.000.000 (Gợi ý: Dùng JOIN giữa Customers, Policies
# và ClaimPayments).

SELECT DISTINCT c.customer_id,
                c.full_name
FROM Customers c
         JOIN Policies p
              ON c.customer_id = p.customer_id
         JOIN ClaimPayments cp
              ON p.policy_id = cp.policy_id
WHERE cp.amount > 5000000;

# 17. Hiển thị thông tin tổng hợp gồm: policy_id, customer_name, agent_name,
# payment_method và amount của tất cả các đợt chi trả bồi thường.

SELECT p.policy_id,
       c.full_name AS customer_name,
       i.full_name AS agent_name,
       cp.payment_method,
       cp.amount
FROM Policies p
         JOIN Customers c
              ON p.customer_id = c.customer_id
         JOIN InsuranceAgents i
              ON p.agent_id = i.agent_id
         JOIN ClaimPayments cp
              ON cp.policy_id = p.policy_id;
