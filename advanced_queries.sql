USE RealEstateDB;

	
-- 1. Total Revenue Generated


SELECT SUM(final_price) AS total_company_revenue
FROM Transactions;




-- 2. Top Performing Agent (Highest Revenue)


SELECT a.name,
       SUM(t.final_price) AS total_revenue
FROM Agents a
JOIN Properties p ON a.agent_id = p.agent_id
JOIN Transactions t ON p.property_id = t.property_id
GROUP BY a.name
ORDER BY total_revenue DESC
LIMIT 1;




-- 3. Buyers Who Made More Than One Inquiry


SELECT u.name,
       COUNT(i.inquiry_id) AS inquiry_count
FROM Users u
JOIN Inquiries i ON u.user_id = i.buyer_id
GROUP BY u.name
HAVING COUNT(i.inquiry_id) > 1;




-- 4. Properties That Have Not Been Sold


SELECT property_id,
       title,
       location,
       price
FROM Properties
WHERE status = 'Available';




-- 5. Average Property Price by City


SELECT location,
       AVG(price) AS avg_price
FROM Properties
GROUP BY location
ORDER BY avg_price DESC;




-- 6. Most Expensive Property Sold


SELECT p.title,
       p.location,
       MAX(t.final_price) AS highest_sale
FROM Properties p
JOIN Transactions t ON p.property_id = t.property_id;




-- 7. Agent Performance Ranking


SELECT a.name,
       COUNT(t.transaction_id) AS total_sales,
       SUM(t.final_price) AS total_revenue,
       RANK() OVER (ORDER BY SUM(t.final_price) DESC) AS performance_rank
FROM Agents a
JOIN Properties p ON a.agent_id = p.agent_id
JOIN Transactions t ON p.property_id = t.property_id
GROUP BY a.name;

-- 8. Monthly Sales Summary

SELECT DATE_FORMAT(transaction_date, '%Y-%m') AS month,
       COUNT(transaction_id) AS total_transactions,
       SUM(final_price) AS total_revenue
FROM Transactions
GROUP BY month
ORDER BY month;
