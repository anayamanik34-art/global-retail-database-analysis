INSERT INTO retail.regions VALUES
(1, 'Asia Pacific'), (2, 'Europe'), (3, 'North America')
ON CONFLICT DO NOTHING;

INSERT INTO retail.countries VALUES
('AU', 'Australia', 1), ('SG', 'Singapore', 1), ('GB', 'United Kingdom', 2),
('US', 'United States', 3)
ON CONFLICT DO NOTHING;

INSERT INTO retail.stores VALUES
(1, 'Harbour Store', 'AU', '2020-03-01'), (2, 'Orchard Store', 'SG', '2021-06-01'),
(3, 'Market Street', 'GB', '2019-09-15'), (4, 'Lakeside Store', 'US', '2022-02-10')
ON CONFLICT DO NOTHING;

INSERT INTO retail.customers VALUES
(1, 'Avery Chen', 'AU', '2023-01-04'), (2, 'Jordan Smith', 'AU', '2023-02-18'),
(3, 'Sam Taylor', 'SG', '2023-03-03'), (4, 'Morgan Lee', 'SG', '2023-05-21'),
(5, 'Casey Patel', 'GB', '2023-01-28'), (6, 'Riley Jones', 'GB', '2023-06-11'),
(7, 'Quinn Garcia', 'US', '2023-02-06'), (8, 'Cameron Brown', 'US', '2023-04-09')
ON CONFLICT DO NOTHING;

INSERT INTO retail.products VALUES
(1, 'Travel Mug', 'Home', 24.00), (2, 'Desk Lamp', 'Home', 48.00),
(3, 'Notebook Set', 'Stationery', 15.00), (4, 'Gel Pen Pack', 'Stationery', 9.00),
(5, 'Daypack', 'Outdoor', 72.00), (6, 'Water Bottle', 'Outdoor', 28.00)
ON CONFLICT DO NOTHING;

INSERT INTO retail.orders VALUES
(1001, 1, 1, '2024-01-10', 'AUD', 0.670000, 'completed'),
(1002, 2, 1, '2024-01-18', 'AUD', 0.670000, 'completed'),
(1003, 3, 2, '2024-01-22', 'SGD', 0.740000, 'completed'),
(1004, 5, 3, '2024-02-03', 'GBP', 1.270000, 'completed'),
(1005, 7, 4, '2024-02-12', 'USD', 1.000000, 'completed'),
(1006, 1, 1, '2024-02-20', 'AUD', 0.660000, 'completed'),
(1007, 4, 2, '2024-03-04', 'SGD', 0.740000, 'completed'),
(1008, 6, 3, '2024-03-17', 'GBP', 1.280000, 'completed'),
(1009, 8, 4, '2024-04-08', 'USD', 1.000000, 'completed'),
(1010, 2, 1, '2024-04-22', 'AUD', 0.650000, 'completed'),
(1011, 3, 2, '2024-05-02', 'SGD', 0.740000, 'completed'),
(1012, 5, 3, '2024-05-15', 'GBP', 1.270000, 'completed'),
(1013, 7, 4, '2024-06-09', 'USD', 1.000000, 'completed'),
(1014, 1, 1, '2024-06-21', 'AUD', 0.660000, 'completed'),
(1015, 6, 3, '2024-06-28', 'GBP', 1.270000, 'cancelled')
ON CONFLICT DO NOTHING;

INSERT INTO retail.order_items VALUES
(1001, 1, 2, 24.00, 0), (1001, 3, 1, 15.00, 0),
(1002, 5, 1, 72.00, 10), (1002, 6, 2, 28.00, 0),
(1003, 2, 1, 48.00, 0), (1003, 4, 2, 9.00, 0),
(1004, 3, 3, 15.00, 5), (1004, 4, 1, 9.00, 0),
(1005, 5, 1, 72.00, 0), (1005, 6, 1, 28.00, 0),
(1006, 1, 1, 24.00, 0), (1006, 2, 1, 48.00, 15),
(1007, 6, 3, 28.00, 0), (1007, 4, 2, 9.00, 0),
(1008, 5, 1, 72.00, 5), (1008, 3, 2, 15.00, 0),
(1009, 2, 1, 48.00, 0), (1009, 1, 2, 24.00, 0),
(1010, 4, 4, 9.00, 0), (1010, 3, 2, 15.00, 0),
(1011, 6, 2, 28.00, 10), (1011, 5, 1, 72.00, 0),
(1012, 1, 2, 24.00, 0), (1012, 2, 1, 48.00, 0),
(1013, 3, 2, 15.00, 0), (1013, 4, 3, 9.00, 0),
(1014, 5, 1, 72.00, 0), (1014, 6, 1, 28.00, 0),
(1015, 2, 1, 48.00, 0)
ON CONFLICT DO NOTHING;