-- Câu 7: Lấy ra danh sách các bài viết kèm tên danh mục, 
-- nhưng chỉ lọc ra những bài viết thuộc về các danh mục có tên "chứa" chữ "Công nghệ".

select *
from posts p
inner join post_categories pc
on p.cat_id = pc.category_id
where pc.category_name like "Công nghệ%";

-- Câu 8: Hiển thị danh sách gồm: Tên danh mục và Tiêu đề bài viết. 
-- Kết quả phải bao gồm cả những bài viết chưa có danh mục và những danh mục chưa có bài viết
-- Những bài viết chưa có danh mục 
select pc.category_name, p.title
from posts p
left join post_categories pc
on p.cat_id = pc.category_id
where p.cat_id is null
union
-- Những danh mục chưa có bài viết
select pc.category_name, p.title
from posts p
right join post_categories pc
on p.cat_id = pc.category_id
where post_id is null;


create database cntt6_session07;

use cntt6_session07;

create table categories(
	category_id int primary key auto_increment,
    category_name varchar(100) not null unique
);

create table products(
	product_id int primary key auto_increment,
    product_name varchar(255) not null unique,
    price decimal(10, 2),
    category_id int not null,
    foreign key(category_id) references categories(category_id)
);

-- Lấy ra danh sách sản phẩm có giá bán cao hơn giá trung bình 
-- của các sản phẩm trong kho

-- Câu lệnh lấy ra giá trung bình của tất cả sản phẩm
select avg(price) from products;

select *
from products
where price > (select avg(price) from products);

-- Lấy ra danh sách các sản phẩm có danh mục là "Điện thoại di động"
-- Bước 1: Lấy ra id của danh mục có tên là "Điện thoại di động" trong bảng categories
select category_id
from categories
where category_name = "Điện thoại di động";

-- Bước 2: Loc ra danh sách sản phẩm có danh mục là Điện thoại di động
select * 
from products
where category_id = (
	select category_id
	from categories
	where category_name = "Điện thoại di động"
);


-- Hiển thị danh sách các sản phẩm có danh là "Điện thoại di động" hoặc "Đồ gốm"
-- Lấy ra id của các danh mục có tên là "Điện thoại di động" hoặc "Đồ gốm"
-- Lấy ra id của danh mục có tên là "Điện thoại di động" và "Đồ gốm"
select category_id
from categories
where category_name in("Điện thoại di động", "Đồ gốm");

-- Lọc dữ liệu theo category_id với nhiều giá trị
select *
from products
where category_id in (
	select category_id
	from categories
	where category_name in("Điện thoại di động", "Đồ gốm")
)

