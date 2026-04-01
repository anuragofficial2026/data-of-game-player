create database c1;
use c1;
create table bb1(
User_Id int unique,
games_played int,
date_time datetime
);
create table deposite_data1(
User_Id int unique,
amount int,
date_times datetime
);
create table withdrawl(
User_Id int unique,
amount int,
date_times datetime
);

LOAD DATA INFILE 'C:\Users\Anurag Pandey\OneDrive\Documents\bb1.csv'
INTO TABLE bb1
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA INFILE 'C:\Users\Anurag Pandey\OneDrive\Documents\deposite_data'
INTO TABLE deposite_data1
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA INFILE 'C:\Users\Anurag Pandey\OneDrive\Documents\withdrawal'
INTO TABLE withdrawl
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- question 1: If user win they withdrawal amount and platform fees cut 0.001
SELECT 
    d.User_Id,
    SUM(d.Amount) AS total_deposit,
    IFNULL(SUM(w.Amount),0) AS total_withdrawal,
    IFNULL(SUM(w.Amount),0) * 0.001 AS platform_fee
FROM deposite_data1 d
LEFT JOIN withdrawl w
ON d.User_Id = w.`User Id`
GROUP BY d.User_Id;

# question 2: Loyalty points are calculated on the basis of the number of games played, deposits and withdrawal made on the platform by a particular player.
SELECT 
    u.User_ID,
    (0.01 * IFNULL(d.total_deposit,0)) +
    (0.005 * IFNULL(w.total_withdrawal,0)) +
    (0.001 * GREATEST(IFNULL(d.deposit_count,0) - IFNULL(w.withdrawal_count,0), 0)) +
    (0.2 * IFNULL(b.total_games,0)) AS loyalty_points
FROM 
    (SELECT DISTINCT User_ID FROM bb1) u
LEFT JOIN 
    (SELECT User_Id, SUM(Amount) AS total_deposit, COUNT(*) AS deposit_count
     FROM deposite_data1
     GROUP BY User_Id) d
ON u.User_ID = d.User_Id
LEFT JOIN 
    (SELECT `User Id`, SUM(Amount) AS total_withdrawal, COUNT(*) AS withdrawal_count
     FROM withdrawl
     GROUP BY `User Id`) w
ON u.User_ID = w.`User Id`
LEFT JOIN 
    (SELECT User_ID, SUM(Games_Played) AS total_games
     FROM bb1
     GROUP BY User_ID) b
ON u.User_ID = b.User_ID;


# Part A:
-- 1(a) 2nd October Slot S1 (00:00–12:00)
SELECT 
    u.User_ID,
    (0.01 * IFNULL(d.total_deposit,0)) +
    (0.005 * IFNULL(w.total_withdrawal,0)) +
    (0.001 * GREATEST(IFNULL(d.deposit_count,0) - IFNULL(w.withdrawal_count,0), 0)) +
    (0.2 * IFNULL(b.total_games,0)) AS loyalty_points
FROM (SELECT DISTINCT User_ID FROM bb1) u
LEFT JOIN (
    SELECT User_Id, SUM(Amount) total_deposit, COUNT(*) deposit_count
    FROM deposite_data1
    WHERE DATE(date_times)='2022-10-02' AND TIME(date_times) < '12:00:00'
    GROUP BY User_Id
) d ON u.User_ID=d.User_Id
LEFT JOIN (
    SELECT `User Id`, SUM(Amount) total_withdrawal, COUNT(*) withdrawal_count
    FROM withdrawl
    WHERE DATE(date_time)='2022-10-02' AND TIME(date_time) < '12:00:00'
    GROUP BY `User Id`
) w ON u.User_ID=w.`User Id`
LEFT JOIN (
    SELECT User_ID, SUM(Games_Played) total_games
    FROM bb1
    WHERE DATE(date_time)='2022-10-02' AND TIME(date_time) < '12:00:00'
    GROUP BY User_ID
) b ON u.User_ID=b.User_ID;

-- 1(b) 16th October Slot S2 (12:00–24:00)
SELECT 
    u.User_ID,
    (0.01 * IFNULL(d.total_deposit,0)) +
    (0.005 * IFNULL(w.total_withdrawal,0)) +
    (0.001 * GREATEST(IFNULL(d.deposit_count,0) - IFNULL(w.withdrawal_count,0), 0)) +
    (0.2 * IFNULL(b.total_games,0)) AS loyalty_points
FROM (SELECT DISTINCT User_ID FROM bb1) u
LEFT JOIN (
    SELECT User_Id, SUM(Amount) total_deposit, COUNT(*) deposit_count
    FROM deposite_data1
    WHERE DATE(date_times)='2022-10-16' AND TIME(date_times) >= '12:00:00'
    GROUP BY User_Id
) d ON u.User_ID=d.User_Id
LEFT JOIN (
    SELECT `User Id`, SUM(Amount) total_withdrawal, COUNT(*) withdrawal_count
    FROM withdrawl
    WHERE DATE(date_time)='2022-10-16' AND TIME(date_time) >= '12:00:00'
    GROUP BY `User Id`
) w ON u.User_ID=w.`User Id`
LEFT JOIN (
    SELECT User_ID, SUM(Games_Played) total_games
    FROM bb1
    WHERE DATE(date_time)='2022-10-16' AND TIME(date_time) >= '12:00:00'
    GROUP BY User_ID
) b ON u.User_ID=b.User_ID;

-- 1(c) 18th October Slot S1
SELECT 
    u.User_ID,
    (0.01 * IFNULL(d.total_deposit,0)) +
    (0.005 * IFNULL(w.total_withdrawal,0)) +
    (0.001 * GREATEST(IFNULL(d.deposit_count,0) - IFNULL(w.withdrawal_count,0), 0)) +
    (0.2 * IFNULL(b.total_games,0)) AS loyalty_points
FROM (SELECT DISTINCT User_ID FROM bb1) u
LEFT JOIN (
    SELECT User_Id, SUM(Amount) total_deposit, COUNT(*) deposit_count
    FROM deposite_data1
    WHERE DATE(date_times)='2022-10-18' AND TIME(date_times) < '12:00:00'
    GROUP BY User_Id
) d ON u.User_ID=d.User_Id
LEFT JOIN (
    SELECT `User Id`, SUM(Amount) total_withdrawal, COUNT(*) withdrawal_count
    FROM withdrawl
    WHERE DATE(date_time)='2022-10-18' AND TIME(date_time) < '12:00:00'
    GROUP BY `User Id`
) w ON u.User_ID=w.`User Id`
LEFT JOIN (
    SELECT User_ID, SUM(Games_Played) total_games
    FROM bb1
    WHERE DATE(date_time)='2022-10-18' AND TIME(date_time) < '12:00:00'
    GROUP BY User_ID
) b ON u.User_ID=b.User_ID;


-- 1(d) 26th October Slot S2
SELECT 
    u.User_ID,
    (0.01 * IFNULL(d.total_deposit,0)) +
    (0.005 * IFNULL(w.total_withdrawal,0)) +
    (0.001 * GREATEST(IFNULL(d.deposit_count,0) - IFNULL(w.withdrawal_count,0), 0)) +
    (0.2 * IFNULL(b.total_games,0)) AS loyalty_points
FROM (SELECT DISTINCT User_ID FROM bb1) u
LEFT JOIN (
    SELECT User_Id, SUM(Amount) total_deposit, COUNT(*) deposit_count
    FROM deposite_data1
    WHERE DATE(date_times)='2022-10-26' AND TIME(date_times) >= '12:00:00'
    GROUP BY User_Id
) d ON u.User_ID=d.User_Id
LEFT JOIN (
    SELECT `User Id`, SUM(Amount) total_withdrawal, COUNT(*) withdrawal_count
    FROM withdrawl
    WHERE DATE(date_time)='2022-10-26' AND TIME(date_time) >= '12:00:00'
    GROUP BY `User Id`
) w ON u.User_ID=w.`User Id`
LEFT JOIN (
    SELECT User_ID, SUM(Games_Played) total_games
    FROM bb1
    WHERE DATE(date_time)='2022-10-26' AND TIME(date_time) >= '12:00:00'
    GROUP BY User_ID
) b ON u.User_ID=b.User_ID;

-- 2. October ranking
SELECT 
    u.User_ID,
    total_games,
    loyalty_points,
    RANK() OVER (ORDER BY loyalty_points DESC, total_games DESC) AS rnk
FROM (
    SELECT 
        u.User_ID,
        IFNULL(b.total_games,0) AS total_games,
        (0.01 * IFNULL(d.total_deposit,0)) +
        (0.005 * IFNULL(w.total_withdrawal,0)) +
        (0.001 * GREATEST(IFNULL(d.deposit_count,0) - IFNULL(w.withdrawal_count,0), 0)) +
        (0.2 * IFNULL(b.total_games,0)) AS loyalty_points
    FROM (SELECT DISTINCT User_ID FROM bb1) u
    LEFT JOIN (
        SELECT User_Id, SUM(Amount) total_deposit, COUNT(*) deposit_count
        FROM deposite_data1
        WHERE MONTH(date_times)=10
        GROUP BY User_Id
    ) d ON u.User_ID=d.User_Id
    LEFT JOIN (
        SELECT `User Id`, SUM(Amount) total_withdrawal, COUNT(*) withdrawal_count
        FROM withdrawl
        WHERE MONTH(date_time)=10
        GROUP BY `User Id`
    ) w ON u.User_ID=w.`User Id`
    LEFT JOIN (
        SELECT User_ID, SUM(Games_Played) total_games
        FROM bb1
        WHERE MONTH(date_time)=10
        GROUP BY User_ID
    ) b ON u.User_ID=b.User_ID
) t;
-- 3. Average deposit amount
SELECT AVG(Amount) AS avg_deposit
FROM deposite_data1;

-- 4. Average deposit per user per month
SELECT AVG(total_deposit) AS avg_deposit_per_user
FROM (
    SELECT User_Id, SUM(Amount) AS total_deposit
    FROM deposite_data1
    WHERE MONTH(date_times)=10
    GROUP BY User_Id
) t;

-- 5. Average games per user
SELECT AVG(total_games) AS avg_games_per_user
FROM (
    SELECT User_ID, SUM(Games_Played) AS total_games
    FROM bb1
    GROUP BY User_ID
) t;

# Part 

WITH leaderboard AS (
    SELECT 
        u.User_ID,
        IFNULL(b.total_games,0) AS total_games,
        (0.01 * IFNULL(d.total_deposit,0)) +
        (0.005 * IFNULL(w.total_withdrawal,0)) +
        (0.001 * GREATEST(IFNULL(d.deposit_count,0) - IFNULL(w.withdrawal_count,0), 0)) +
        (0.2 * IFNULL(b.total_games,0)) AS loyalty_points
    FROM (SELECT DISTINCT User_ID FROM bb1) u
    LEFT JOIN (
        SELECT User_Id, SUM(Amount) total_deposit, COUNT(*) deposit_count
        FROM deposite_data1
        WHERE MONTH(date_times)=10
        GROUP BY User_Id
    ) d ON u.User_ID=d.User_Id
    LEFT JOIN (
        SELECT `User Id`, SUM(Amount) total_withdrawal, COUNT(*) withdrawal_count
        FROM withdrawl
        WHERE MONTH(date_time)=10
        GROUP BY `User Id`
    ) w ON u.User_ID=w.`User Id`
    LEFT JOIN (
        SELECT User_ID, SUM(Games_Played) total_games
        FROM bb1
        WHERE MONTH(date_time)=10
        GROUP BY User_ID
    ) b ON u.User_ID=b.User_ID
),
top50 AS (
    SELECT *,
           RANK() OVER (ORDER BY loyalty_points DESC, total_games DESC) AS rnk
    FROM leaderboard
),
selected AS (
    SELECT * FROM top50 WHERE rnk <= 50
),
total_points AS (
    SELECT SUM(loyalty_points) AS sum_lp FROM selected
)
SELECT 
    s.User_ID,
    s.loyalty_points,
    s.total_games,
    (s.loyalty_points / t.sum_lp) * 50000 AS bonus_amount
FROM selected s
CROSS JOIN total_points t
ORDER BY bonus_amount DESC;

# Part c:

--  Issues : Unfair parts
/* 		Deposit amount (0.01) has high weight → favors rich users 
		Withdrawal also gives points → can be exploited (deposit–withdraw loop)
		No penalty for losses or inactive behavior
		Game count weight (0.2) may reward low-value repetitive play
 Suggested Improved Formula:
SQL
	Loyalty Points =(0.005 * deposit) +(0.002 * withdrawal) +(0.5 * games_played) +(0.01 * net_spend) +(5 * win_rate)
 Improvements:
		Add net_spend = deposit - withdrawal → real value contribution
		Reduce deposit weight → less bias toward rich players
		Increase game weight → reward engagement
		Add win_rate → reward skill 
		Lower withdrawal weight → avoid exploitation
Even Better (Advanced):
		Add daily activity bonus
		Add streak bonus
		Cap max points from deposits
		Normalize points (avoid outliers)
        */
