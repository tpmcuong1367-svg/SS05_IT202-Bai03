SELECT driver_id, driver_name, status, trust_score, distance_km
FROM Drivers
WHERE status = 'AVAILABLE' 
  AND trust_score >= 80
ORDER BY 
    distance_km ASC,     -- Tiêu chí 1: Ưu tiên khoảng cách gần nhất (tăng dần)
    trust_score DESC;    -- Tiêu chí 2: Nếu cùng khoảng cách, ưu tiên điểm tín nhiệm cao hơn (giảm dần)