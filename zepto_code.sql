drop table if exists zepto;
create table zepto(
sku_id serial primary key,
category varchar(100),
name varchar(100) not null,
mrp	int,
discountPercent smallint,
availableQuantity smallint,
discountedSellingPrice int,
weightInGms	int,
outOfStock boolean,
quantity int
);


COPY zepto(Category,name,mrp,discountPercent,availableQuantity,discountedSellingPrice,weightInGms,outOfStock,quantity
)
FROM 'C:\Users\Public\zepto_v1.csv'
DELIMITER ','
CSV HEADER;

-- data exploration

--count of rows
select count(*) from zepto;

--sample data 
select * from zepto limit 10;

select * from zepto;


select distinct name,mrp,discountpercent,discountedsellingprice from zepto
order by discountpercent desc
limit 10;

select distinct name,category,mrp,outofstock
from zepto
where outofstock = false
order by mrp desc;

select category,sum(mrp) from zepto
group by category;

select name,category,mrp,discountpercent from zepto
where mrp > 500
and discountpercent < 10
order by mrp desc;

select category,round(avg(discountpercent),2) as avg_discount_percent
from zepto
group by category
order by avg_discount_percent desc
limit 5;
select * from zepto;

select (mrp/weightingms) as ak from zepto
where weightingms > 100
order by ak desc
