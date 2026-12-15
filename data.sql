-- SQL Emissions Analytics: sample data

INSERT INTO companies VALUES
(1, 'GreenSteel',      'Manufacturing', 'India'),
(2, 'SunPower Retail', 'Retail',        'India'),
(3, 'CloudNine IT',    'Technology',    'India');

INSERT INTO facilities VALUES
(1, 1, 'Pune'),
(2, 1, 'Nagpur'),
(3, 2, 'Mumbai'),
(4, 3, 'Bengaluru');

INSERT INTO emissions VALUES
(1,  1, 2025, 1, 1, 420.5),
(2,  1, 2025, 2, 1, 435.0),
(3,  1, 2025, 3, 1, 410.2),
(4,  2, 2025, 1, 1, 380.0),
(5,  2, 2025, 2, 1, 395.5),
(6,  2, 2025, 3, 1, 402.8),
(7,  3, 2025, 1, 2, 120.0),
(8,  3, 2025, 2, 2, 118.5),
(9,  3, 2025, 3, 2, 125.3),
(10, 4, 2025, 1, 2, 85.0),
(11, 4, 2025, 2, 2, 88.2),
(12, 4, 2025, 3, 2, 90.1);
