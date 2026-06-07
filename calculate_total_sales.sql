
--  TẠO BẢNG SALES

CREATE TABLE sales
(
    sale_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    amount NUMERIC(12,2) NOT NULL,
    sale_date DATE NOT NULL
);

-- DỮ LIỆU MẪU


INSERT INTO sales(customer_id, amount, sale_date)
VALUES
    (1, 500, '2025-01-05'),
    (2, 700, '2025-01-10'),
    (1, 1000, '2025-01-15'),
    (3, 1200, '2025-02-01'),
    (2, 900, '2025-02-10'),
    (1, 600, '2025-03-05');

-- PROCEDURE TÍNH TỔNG DOANH THU

CREATE OR REPLACE PROCEDURE calculate_total_sales(
    IN p_start_date DATE,
    IN p_end_date DATE,
    INOUT total NUMERIC
)
LANGUAGE plpgsql
AS
$$
BEGIN

SELECT COALESCE(SUM(amount), 0)
INTO total
FROM sales
WHERE sale_date BETWEEN p_start_date AND p_end_date;

END;
$$;


-- KIỂM TRA DỮ LIỆU

SELECT
    sale_id,
    customer_id,
    amount,
    sale_date
FROM sales
ORDER BY sale_date;


-- TEST PROCEDURE

CALL calculate_total_sales(
    '2025-01-01',
    '2025-01-31',
    NULL
);

CALL calculate_total_sales(
    '2025-01-01',
    '2025-03-31',
    NULL
);