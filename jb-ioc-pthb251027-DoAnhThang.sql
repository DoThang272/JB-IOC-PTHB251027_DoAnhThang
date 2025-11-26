create database JB_IOC_PTHB251027_DoAnhThang;
-- Phan 1 bai 1
create table customer(
    customer_id varchar(5) primary key not null ,
    customer_full_name varchar(100) not null ,
    customer_email varchar(100) not null unique ,
    customer_phone varchar(15) not null,
    customer_address varchar(255)
);
create table room(
    room_id varchar(5) primary key not null ,
    room_type varchar(50) not null ,
    room_price decimal(10,2) not null ,
    room_status varchar(20) not null ,
    room_area int
);

create table booking(
    booking_id serial primary key not null,
    customer_id varchar(5) not null references customer(customer_id) ,
    room_id varchar(5) not null references room(room_id),
    check_in_date date not null ,
    check_out_date date not null ,
    total_amount decimal(10,2)
);

create table payment (
    payment_id serial primary key not null ,
    booking_id int not null references booking(booking_id),
    payment_method varchar(50) not null ,
    payment_date date not null ,
    payment_amount decimal(10,2) not null
);
-- Phan 1 bai 2
insert into customer(customer_id, customer_full_name, customer_email, customer_phone, customer_address) values
('C001', 'Nguyen Anh Tu', 'tu.nguyen@example.com', '0912345678','Hanoi, Viet Nam' ),
('C002', 'Tran Thi Mai', 'mai.tran@example.com', '0923456789','Ho Chi Minh, Vietnam' ),
('C003', 'Le Minh Hoang', 'hoang.le@example.com', '0934567890','Danang, Vietnam' ),
('C004', 'Pham Hoang Nam', 'nam.pham@example.com', '0945678901','Hue, Viet Nam' ),
('C005', 'Vu Minh Thu', 'thu.vu@example.com', '0956789012','Hai Phong, Viet Nam' );

insert into room (room_id, room_type, room_price, room_status, room_area)
values ('R001', 'Single', 100, 'Available', 25),
       ('R002', 'Double', 150, 'Booked', 40),
       ('R003', 'Suite', 250, 'Available', 60),
       ('R004', 'Single', 120, 'Booked', 30),
       ('R005', 'Double', 160, 'Available', 35);

insert into booking (customer_id, room_id, check_in_date, check_out_date, total_amount)
values ('C001', 'R001', '2025-03-01', '2025-03-05', 400),
       ('C002', 'R002', '2025-03-02', '2025-03-06', 600),
       ('C003', 'R003', '2025-03-03', '2025-03-07', 1000),
       ('C004', 'R004', '2025-03-04', '2025-03-08', 480),
       ('C005', 'R005', '2025-03-05', '2025-03-09', 800);

insert into payment (booking_id, payment_method, payment_date, payment_amount)
values (1, 'Cash', '20025-03-05', 400),
       (2, 'Credit Card', '20025-03-06', 600),
       (3, 'Bank Transfer', '20025-03-07', 1000),
       (4, 'Cash', '20025-03-08', 480),
       (5, 'Credit Cash', '20025-03-09', 800);


-- Phan 1 bai 3 3. Cập nhật dữ liệu (6 điểm) Viết câu lệnh UPDATE để cập nhật lại total_amount trong bảng Booking theo công thức: total_amount = room_price * (số ngày lưu trú).

-- select customer_id, check_out_date - check_in_date
-- from booking b join room r
-- update booking
-- set total_amount = room
-- where booking.;

-- Phan 1 bai 4 Xóa dữ liệu
delete from payment
where payment_method ilike 'Cash' and payment_amount < 500;

-- Phan 2 bai 5: Lấy thông tin khách hàng gồm mã khách hàng, họ tên, email, số điện thoại và địa chỉ được sắp xếp theo họ tên khách hàng tăng dần.

select customer_id, customer_full_name, customer_email, customer_phone, customer_address
from customer
order by customer_full_name ;

-- Phan2 bai 6: Lấy thông tin các phòng khách sạn gồm mã phòng, loại phòng, giá phòng và diện tích phòng, sắp xếp theo giá phòng giảm dần.

select room_id, room_type, room_price, room_area
from room
order by room_price desc;

-- Phan 2 bai 7:Lấy thông tin khách hàng và phòng khách sạn đã đặt, gồm mã khách hàng, họ tên khách hàng, mã phòng, ngày nhận phòng và ngày trả phòng.

select c.customer_id, c.customer_full_name, r.room_id, b.check_in_date, b.check_out_date
from customer c join booking b on c.customer_id = b.customer_id
                join room r on b.room_id = r.room_id;

-- Phan 2 bai 8: Lấy danh sách khách hàng và tổng tiền đã thanh toán khi đặt phòng, gồm mã khách hàng, họ tên khách hàng, phương thức thanh toán và số tiền thanh toán, sắp xếp theo số tiền thanh toán giảm dần.

select c.customer_id, c.customer_full_name, p.payment_method, p.payment_amount
from customer c join booking b on c.customer_id = b.customer_id
                join payment p on b.booking_id = p.booking_id
order by p.payment_amount desc;

-- Phan 2 bai 9: Lấy thông tin khách hàng từ vị trí thứ 2 đến thứ 4 trong bảng Customer được sắp xếp theo tên khách hàng.

select customer_id, customer_full_name, customer_email, customer_phone, customer_address
from customer
order by customer_full_name
limit 3 offset 1;

-- Phan 2 bai 10: Lấy danh sách khách hàng đã đặt ít nhất 2 phòng và có tổng số tiền thanh toán trên 1000, gồm mã khách hàng, họ tên khách hàng và số lượng phòng đã đặt.
select c1.customer_id , c1.customer_full_name , a."Quantities booking"
from customer c1 join
(select b.customer_id ,count(b.customer_id) as "Quantities booking"
from customer c join booking b on c.customer_id = b.customer_id
group by b.customer_id
having sum(b.total_amount) >1000 and count(b.customer_id) >=2 ) a on c1.customer_id = a.customer_id;

-- Phan 2 bai 11: Lấy danh sách các phòng có tổng số tiền thanh toán dưới 1000 và có ít nhất 3 khách hàng đặt, gồm mã phòng, loại phòng, giá phòng và tổng số tiền thanh toán.

select r1.room_id, r1.room_type, r1.room_price ,a."booking amount"
from room r1 join
(select r.room_id, sum(b.total_amount) as "booking amount"
from room r join booking b on r.room_id = b.room_id
group by r.room_id
having sum(b.total_amount) < 1000 and count(b.room_id) >= 3) a on  r1.room_id = a.room_id;

-- Phan 2 bai 12: Lấy danh sách các khách hàng có tổng số tiền thanh toán lớn hơn 1000,
-- gồm mã khách hàng, họ tên khách hàng, mã phòng, tổng số tiền thanh toán.

select c.customer_id, c.customer_full_name, a.room_id, a."Total Payment"
from customer c join
(select b.customer_id, b.room_id , sum(payment_amount) as "Total Payment"
from booking b join payment p on b.booking_id = p.booking_id
group by b.customer_id , b.room_id
having sum(payment_amount) > 1000) a  on c.customer_id = a.customer_id;

-- Phan 2 bai 13: Lấy danh sách các khách hàng Mmã KH, Họ tên, Email, SĐT) có họ tên chứa
-- chữ "Minh" hoặc địa chỉ (address) ở "Hanoi". Sắp xếp kết quả theo họ tên tăng dần.

select c.customer_id, c.customer_full_name, c.customer_email, c.customer_phone
from customer c
where c.customer_full_name ilike '%Minh%' or c.customer_address ilike '%Hanoi%'
order by customer_full_name ;

-- Phan 2 bai 14: Lấy danh sách tất cả các phòng (Mã phòng, Loại phòng, Giá), sắp xếp theo
-- giá phòng giảm dần. Hiển thị 5 phòng tiếp theo sau 5 phòng đầu tiên (tức là lấy kết quả
-- của trang thứ 2, biết mỗi trang có 5 phòng).

select r.room_id, r.room_type, r.room_price
from room r
order by r.room_price desc
limit 5 offset 5;

-- Phan 3 bai 15:Hãy tạo một view để lấy thông tin các phòng và khách hàng đã đặt, với điều kiện
-- ngày nhận phòng nhỏ hơn ngày 2025-03-10. Cần hiển thị các
-- thông tin sau: Mã phòng, Loại phòng, Mã khách hàng, họ tên khách hàng

create view vw_booked_room as
select r.room_id, r.room_type, c.customer_id,c.customer_full_name
from customer c join booking b on c.customer_id = b.customer_id
                join room r on b.room_id = r.room_id
where b.check_in_date < '2025-03-10' ;

-- Phan 3 bai 16: Hãy tạo một view để lấy thông tin khách hàng và phòng đã đặt, với điều kiện
-- diện tích phòng lớn hơn 30 m². Cần hiển thị các thông tin sau: Mã khách hàng,
-- Họ tên khách hàng, Mã phòng, Diện tích phòng

create view vw_customer_booking_room as
select  c.customer_id,c.customer_full_name, r.room_id, r.room_area
from customer c join booking b on c.customer_id = b.customer_id
                join room r on b.room_id = r.room_id
where r.room_area > 30;

-- Phan 4 bai 17: Hãy tạo một trigger check_insert_booking để kiểm tra dữ liệu mối khi chèn
-- vào bảng Booking. Kiểm tra nếu ngày đặt phòng mà sau ngày trả phòng thì thông báo lỗi với
-- nội dung “Ngày đặt phòng không thể sau ngày trả phòng được !” và hủy thao tác chèn dữ liệu vào bảng.

create or replace function check_insert_booking


-- Phan 4 bai 18: Hãy tạo một trigger có tên là update_room_status_on_booking để tự động cập nhật trạng thái phòng thành "Booked" khi một phòng được đặt (khi có bản ghi được INSERT vào bảng Booking).

-- Phan 5 bai 19: Viết store procedure có tên add_customer để thêm mới một khách hàng với đầy đủ các thông tin cần thiết.

create or replace procedure add_customer(cus_id varchar(5),cus_name varchar(100), cus_email varchar(100), cus_phone varchar(15), cus_add varchar(255))
language plpgsql
as

$$
    begin
    insert into customer(customer_id, customer_full_name, customer_email, customer_phone, customer_address) values
    (cus_id,cus_name, cus_email, cus_phone, cus_add);
end;
$$ ;

call add_customer('C006','Do Anh Thang', 'Doanhthang16@gmail.com', '0397269518', '40 Be Van Dan , Viet Nam');


-- Phan 5 bai 20: Hãy tạo một Stored Procedure  có tên là add_payment để thực hiện việc thêm một thanh toán mới cho một lần đặt phòng.

create or replace procedure add_payment(
    p_booking_id int,
    p_payment_method varchar(50),
    p_payment_amount numeric(10,2),
    p_payment_date date
) language plpgsql
as
    $$
    begin
        insert into payment(booking_id, payment_method, payment_date, payment_amount) values
        (p_booking_id, p_payment_method, p_payment_date, p_payment_amount);
    end;
    $$;

call add_payment(5, 'Bank Transfer' , 999, '2025-11-29');