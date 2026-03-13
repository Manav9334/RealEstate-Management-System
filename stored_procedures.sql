use RealEstateDB;



DELIMITER //
CREATE PROCEDURE GetAvailablePropertiesByLocation(IN loc VARCHAR(100))
BEGIN
    SELECT * FROM Properties
    WHERE location = loc AND status = 'Available';
END //

DELIMITER ;

DELIMITER //

CREATE PROCEDURE GetAgentSalesSummary()
BEGIN
    SELECT a.name,
           COUNT(t.transaction_id) AS total_sales,
           SUM(t.final_price) AS total_revenue
    FROM Agents a
    JOIN Properties p ON a.agent_id = p.agent_id
    JOIN Transactions t ON p.property_id = t.property_id
    GROUP BY a.name;
END //

DELIMITER ;

DELIMITER //

CREATE PROCEDURE GetBuyerTransactions(IN buyer INT)
BEGIN
    SELECT p.title, t.transaction_date, t.final_price
    FROM Transactions t
    JOIN Properties p ON t.property_id = p.property_id
    WHERE t.buyer_id = buyer;
END //

DELIMITER ;

DELIMITER //

CREATE PROCEDURE GetPropertyCountByCity()
BEGIN
    SELECT location,
           COUNT(property_id) AS total_properties
    FROM Properties
    GROUP BY location
    ORDER BY total_properties DESC;
END //

DELIMITER ;

DELIMITER //

CREATE PROCEDURE GetTopExpensiveProperties(IN limit_count INT)
BEGIN
    SELECT property_id,
           title,
           location,
           price
    FROM Properties
    ORDER BY price DESC
    LIMIT limit_count;
END //

DELIMITER ;

