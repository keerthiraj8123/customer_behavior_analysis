select customerid,purchase_amount
from customer
where Discount_Applied = 'yes' and purchase_amount >= (select avg(purchase_amount) from customer);

SELECT customerid, purchase_amount
FROM customer
WHERE Discount_Applied = 'yes'
  AND purchase_amount >= (
      SELECT AVG(purchase_amount)
      FROM customer
  )
LIMIT 0, 10000;


SELECT * FROM customber_behavior.customer;

Q3. Which are the top 5 products with the highest average review rating?
select Item_Purchased, avg(Review_Rating) 
from customer
group by item_purchased
order by avg (Review_Rating) desc
limit 5;

select item_purchased, round(avg(review_rating::numeric),2) as "Average Product Rating"
from customer
group by item_purchased
order by avg(review_rating) desc
limit 5


--Q4. Compare the average Purchase Amounts between Standard and Express Shipping. 
SELECT * FROM customber_behavior.customer;

select `Shipping Type`, avg(purchase_amount) as avgofshipping
from customer
where `Shipping Type`in ('Standard' ,'Express')
group by `Shipping Type`;

--Q5. Do subscribed customers spend more? Compare average spend and total revenue 
--between subscribers and non-subscribers.
SELECT * FROM customber_behavior.customer;
select `Subscription Status`,
count(customerid) as totalcustomer,
avg(purchase_amount) as avg_spend,
sum(purchase_amount)as total_revenue
from customer
group by `Subscription Status`
order by total_revenue, avg_spend desc;

--Q6. Which 5 products have the highest percentage of purchases with discounts applied?
SELECT * FROM customber_behavior.customer;
SELECT 
    Item_Purchased,
    COUNT(*) AS total_purchases,
    SUM(CASE 
        WHEN Discount_Applied = 'yes' THEN 1
        ELSE 0
    END) AS discount_purchase,
    (SUM(CASE 
        WHEN Discount_Applied = 'yes' THEN 1
        ELSE 0
    END) * 100.0 / COUNT(*)) AS discount_percentage
FROM customer
GROUP BY Item_Purchased
ORDER BY discount_percentage DESC
LIMIT 5;


-Q7. Segment customers into New, Returning, and Loyal based on their total 
-- number of previous purchases, and show the count of each segment.
 
 
 SELECT customer_segment,
       COUNT(*) AS customer_count
FROM (
    SELECT customerid,
           COUNT(*) AS total_purchases,
           CASE
               WHEN COUNT(*) = 1 THEN 'New'
               WHEN COUNT(*) BETWEEN 2 AND 4 THEN 'Returning'
               ELSE 'Loyal'
           END AS customer_segment
    FROM customer
    GROUP BY customerid
) AS purchase_summary
GROUP BY customer_segment;
SELECT * FROM customber_behavior.customer;
WITH customer_type AS (
    SELECT customerid,
           `previous purchases`,
           CASE 
               WHEN `Previous Purchases` = 1 THEN 'New'
               WHEN `previous purchases` BETWEEN 2 AND 10 THEN 'Returning'
               ELSE 'Loyal'
           END AS customer_segment
    FROM customer
)
SELECT customer_segment,
       COUNT(customerid) AS customer_count
FROM customer_type
GROUP BY customer_segment;

--Q8. What are the top 3 most purchased products within each category? 

SELECT * FROM customber_behavior.customer;
SELECT category,
       Item_Purchased,
       total_purchases
FROM (
    SELECT category,
           Item_Purchased,
           COUNT(*) AS total_purchases,
           ROW_NUMBER() OVER (
               PARTITION BY category
               ORDER BY COUNT(*) DESC
           ) AS rn
    FROM customer
    GROUP BY category, Item_Purchased
) ranked_products
WHERE rn <= 3;

--Q9. Are customers who are repeat buyers (more than 5 previous purchases) also likely to subscribe?
SELECT 
    subscription_status,
    COUNT(customerid) AS customer_count
FROM customer
WHERE previous_purchases > 5
GROUP BY subscription_status;


--Q9. Are customers who are repeat buyers (more than 5 previous purchases) also likely to subscribe?
SELECT 
   `subscription status`,
    COUNT(customerid) AS customer_count
FROM customer
WHERE `previous purchases` > 5
GROUP BY `subscription status`;
 
 --Q10. What is the revenue contribution of each age group? 
 
 SELECT * FROM customber_behavior.customer;
 select age,sum(purchase_amount) as total_revenue
 from customer
 group by age
 order by total_revenue desc;
 
 SELECT age_group,
       SUM(purchase_amount) AS total_revenue
FROM (
    SELECT age,
           purchase_amount,
           CASE
               WHEN age BETWEEN 18 AND 35 THEN 'young'
               WHEN age BETWEEN 36 AND 45 THEN 'middle'
               WHEN age BETWEEN 46 AND 55 THEN 'senior'
               ELSE 'super_senior'
           END AS age_group
    FROM customer
) age_segments
GROUP BY age_group
ORDER BY total_revenue DESC;


