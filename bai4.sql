SELECT 
    hotel_id,
    COUNT(*) AS total_completed_orders,
    AVG(total_price) AS avg_revenue_per_order
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY hotel_id
HAVING 
    COUNT(*) >= 50
    AND AVG(total_price) > 3000000;