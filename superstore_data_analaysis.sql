-- all data
select * from my_data.retail_sales_dataset;
-- total num transactions 
select count(`Transaction ID`) as total_transactions
from my_data.retail_sales_dataset;
-- total revenue
select sum(`Total Amount`) as total_revenue 
from my_data.retail_sales_dataset;
-- average revenue 
select round(avg(`Total Amount`),2) as average_revenue_per_transac
from my_data.retail_sales_dataset;
-- product with the highest revenue
select `Product Category` as product_highest_revenue, sum(`Total Amount`) as total_revenue
from my_data.retail_sales_dataset
group by `Product Category`
having sum(`Total Amount`) = 
	(select max(total_revenue) 
    from
		(select sum(`Total Amount`) as total_revenue
		from my_data.retail_sales_dataset
		group by `Product Category`) as sub);
-- age with the highest revenue
select `Age` as age_highest_revenue, sum(`Total Amount`) as total_revenue
from my_data.retail_sales_dataset
group by `Age`
having sum(`Total Amount`) = 
	(select max(total_revenue) 
    from
		(select sum(`Total Amount`) as total_revenue
		from my_data.retail_sales_dataset
		group by `Age`) as sub);
-- gender with the highest revenue
select `Gender` as gender_highest_revenue, sum(`Total Amount`) as total_revenue
from my_data.retail_sales_dataset
group by `Gender`
having sum(`Total Amount`) = 
	(select max(total_revenue) 
    from
		(select sum(`Total Amount`) as total_revenue
		from my_data.retail_sales_dataset
		group by `Gender`) as sub);
-- month with the highest revenue
select month(`Date`) as month_highest_revenue, sum(`Total Amount`) as total_revenue
from my_data.retail_sales_dataset
group by month(`Date`)
having sum(`Total Amount`) = 
	(select max(total_revenue) 
    from
		(select sum(`Total Amount`) as total_revenue
		from my_data.retail_sales_dataset
		group by month(`Date`)) as sub);
-- top 10 customers with highest spending
select `Customer ID` as top10_customer_spending, sum(`Total Amount`) as total_spent
from my_data.retail_sales_dataset
group by `Customer ID`
order by total_spent desc
limit 10; 
-- product with highest average revenue
select `Product Category` as product_highest_revenue, avg(`Total Amount`) as total_revenue
from my_data.retail_sales_dataset
group by `Product Category`
order by total_revenue 
limit 1; 







