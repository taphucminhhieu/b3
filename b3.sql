create database b3;
use b3;
drop database b3;


-- Tính tổng số tiền thu được từ siêu thị (Chỉ tính các đơn có trạng thái 'completed').
select sum(od.price * od.quantity) as total_revenue
from orders orr
join order_details odd on orr.id_order = odd.order_id
where orr.status = 'completed';

-- Thống kê xem mỗi danh mục sản phẩm đang có bao nhiêu mặt hàng và giá trung bình của danh mục đó. (Hiển thị: Tên Danh Mục, Số lượng SP, Giá trung bình).
select  c.name_category,
        count(p.id_product) as total_products,
        avg(p.price) as avg_price
from category c
join product p on p.category_id = c.category_id
group by c.name_category;

-- Tìm những Khách hàng đã chi tổng cộng trên 500.000đ (Chỉ tính đơn có trạng thái 'completed'). In ra Tên khách và Tổng tiền đã chi.
select c.name_cus,
       sum(r.price) as total_spent
from receipt r
join customer c on r.customer_id = c.id_cus
where r.status = 'completed'
group by c.name_cus
having sum(r.price) > 500000;

-- Tìm những sản phẩm có giá bán cao hơn mức giá bán trung bình của toàn bộ siêu thị.
select product_name, price
from products
where price > (
    select avg(price)
    from products
);
