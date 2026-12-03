USE customer_shopping;

# Q1. Which gender contributes more revenue to the business?

SELECT
    gender,
    SUM(purchase_amount) AS total_revenue
FROM customer_data
GROUP BY gender
ORDER BY total_revenue DESC;

#Q2. Which customers used discounts but still spent more than the average purchase amount?

SELECT
    customer_id,
    purchase_amount
FROM customer_data
WHERE discount_applied = 'Yes'
AND purchase_amount > (
    SELECT AVG(purchase_amount)
    FROM customer_data
);
#Q3. Which are the top 5 products based on average customer ratings?

SELECT
    item_purchased,
    ROUND(AVG(review_rating), 2) AS average_rating
FROM customer_data
GROUP BY item_purchased
ORDER BY average_rating DESC
LIMIT 5;

#Q4. How does shipping type affect the average purchase amount?

SELECT
    shipping_type,
    ROUND(AVG(purchase_amount), 2) AS average_purchase
FROM customer_data
GROUP BY shipping_type
ORDER BY average_purchase DESC;


#Q5. How do subscribers and non-subscribers differ in spending and revenue?

SELECT
    subscription_status,
    COUNT(customer_id) AS total_customers,
    ROUND(AVG(purchase_amount), 2) AS average_spend,
    SUM(purchase_amount) AS total_revenue
FROM customer_data
GROUP BY subscription_status;


#Q6. Which products have the highest percentage of discounted purchases?

SELECT
    item_purchased,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN discount_applied = 'Yes' THEN 1 ELSE 0 END)
        AS discounted_orders,
    ROUND(
        SUM(CASE WHEN discount_applied = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS discount_rate
FROM customer_data
GROUP BY item_purchased
ORDER BY discount_rate DESC
LIMIT 5;


#Q7. How can customers be segmented into New, Returning and Loyal customers?

SELECT
    CASE
        WHEN previous_purchases = 1 THEN 'New'
        WHEN previous_purchases BETWEEN 2 AND 10 THEN 'Returning'
        ELSE 'Loyal'
    END AS customer_segment,
    COUNT(customer_id) AS number_of_customers
FROM customer_data
GROUP BY customer_segment
ORDER BY number_of_customers DESC;


#Q8. What are the top 3 most purchased products in each category?

WITH item_count AS (
    SELECT
        category,
        item_purchased,
        COUNT(*) AS total_orders,
        ROW_NUMBER() OVER (
            PARTITION BY category
            ORDER BY COUNT(*) DESC
        ) AS item_rank
    FROM customer_data
    GROUP BY category, item_purchased
)
SELECT
    item_rank,
    category,
    item_purchased,
    total_orders
FROM item_count
WHERE item_rank <= 3
ORDER BY category, item_rank;


#Q9. Are customers with more than 5 previous purchases more likely to subscribe?

SELECT
    subscription_status,
    COUNT(customer_id) AS repeat_buyers
FROM customer_data
WHERE previous_purchases > 5
GROUP BY subscription_status;


#Q10. Which age group contributes the highest revenue?

SELECT
    age_group,
    SUM(purchase_amount) AS total_revenue
FROM customer_data
GROUP BY age_group
ORDER BY total_revenue DESC;
