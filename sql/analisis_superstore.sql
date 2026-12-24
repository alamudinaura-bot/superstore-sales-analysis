-- 1 Analisis Rugi Region
SELECT Region, SUM(Profit) AS Total_Keuntungan
FROM `firstlearnofsql.superstore_data.orders`
GROUP BY Region
HAVING Total_Keuntungan < 0;
-- 2 Rata-rata Keuntungan Segment
SELECT Segment, AVG(Profit) AS Rata_Keuntungan_Segment
FROM `firstlearnofsql.superstore_data.orders`
GROUP BY Segment
ORDER BY Rata_Keuntungan_Segment DESC;
-- 3 Jumlah Transasi Wilayah East
SELECT Sub_Category, SUM(Profit) AS Total_Profit_East, COUNT(Profit) AS Jumlah_Transaksi
FROM `firstlearnofsql.superstore_data.orders`
WHERE Region = 'East'
GROUP BY Sub_Category
HAVING Jumlah_Transaksi > 100
ORDER BY Jumlah_Transaksi DESC;
-- 4 Keuntungan Paling Tipis Tiap Country
SELECT Region, SUM(Profit) AS Total_Keuntungan
FROM `firstlearnofsql.superstore_data.orders`
GROUP BY Region
ORDER BY Total_Keuntungan ASC;
-- 5 Rata-rata Dsikon dan Jumlah Kuantitas
SELECT Ship_Mode, Region, AVG(Discount) AS Rata2_Diskon, SUM(Quantity) AS Jumlah_Quantitas
FROM `firstlearnofsql.superstore_data.orders`
GROUP BY Ship_Mode, Region
ORDER BY Rata2_Diskon DESC, Jumlah_Quantitas DESC;
-- 6 Sub-Category Produk yang Paling Merugikan
SELECT Sub_Category, SUM(Profit) AS Total_Profit
FROM `firstlearnofsql.superstore_data.orders` 
GROUP BY Sub_Category
HAVING Total_Profit < 0
ORDER BY Total_Profit ASC
LIMIT 5;
-- 7 region dengan Keuntungan Paling Tinggi
SELECT Region, SUM(Sales) AS Total_Belanja
FROM `firstlearnofsql.superstore_data.orders`
GROUP BY Region
ORDER BY Total_Belanja DESC;
-- 8 Total Unit Terjual
SELECT Category, SUM(Quantity) AS Total_Unit_Terjual
FROM `firstlearnofsql.superstore_data.orders`
GROUP BY Category
ORDER BY Total_Unit_Terjual DESC;
-- 9 Total Penjualan dan Keuntungan Pada Masing-masing region dan Category
SELECT Region, Category, SUM(Sales) AS Total_Penjualan, SUM(Profit) AS Total_Keuntungan
FROM `firstlearnofsql.superstore_data.orders`
GROUP BY Region, Category
ORDER BY Total_Penjualan DESC, Total_Keuntungan DESC;
-- 10 Total Untung Kirim
SELECT Ship_Mode, SUM(Profit) AS Total_Untung_Kirim
FROM `firstlearnofsql.superstore_data.orders`
WHERE State = 'California'
GROUP BY Ship_Mode
ORDER BY Total_Untung_Kirim ASC;
