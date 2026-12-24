# Superstore Sales & Profitability Analysis

Analisis performa penjualan, profitabilitas, strategi diskon, dan efisiensi pengiriman pada dataset transaksi Superstore untuk menemukan sumber keuntungan utama sekaligus area yang menyebabkan kerugian.

![Dashboard Interaktif Tableau](images/DASHBOARD_TABLEAU.PNG)

> **Live Dashboard:** [Superstore Sales & Profitability Analysis (Tableau Public)](https://public.tableau.com/app/profile/naura.3685/viz/SuperstoreSalesProfitabilityAnalysis_17980903381870/Dashboard1)

---

## Ringkasan KPI Utama
| Metrik | Nilai |
| :--- | :--- |
| **Total Penjualan (Sales)** | $2.30M |
| **Total Keuntungan (Profit)** | $286.40K |
| **Total Kuantitas (Quantity)** | 38K unit |

## Tools & Alur Kerja (Workflow)
1. **SQL (Google BigQuery):** Eksplorasi, pembersihan, dan agregasi data per wilayah, kategori, segmen, dan metode pengiriman (`sql/analisis_superstore.sql`).
2. **Microsoft Excel:** Validasi awal dan pengecekan tabel transaksi.
3. **Python (Google Colab):** Visualisasi eksploratif tambahan.
4. **Tableau & Power BI:** Pembuatan *dashboard* interaktif lengkap dengan *filter* dinamis.

## Temuan Utama (Key Insights)
* **Over-Discounting Menggerus Profit di Wilayah Central:** Wilayah **West** mencetak penjualan (`>$700K`) dan keuntungan (`>$100K`) tertinggi dengan rata-rata diskon paling rendah (sekitar `10%`). Sebaliknya, **Central** memiliki rata-rata diskon tertinggi (`>20%–25%`, memuncak pada *First Class*) tetapi justru menghasilkan profit paling rendah (`$40K`).
* **Volume Penjualan vs. Profitabilitas Kategori:** **Office Supplies** mendominasi volume unit terjual sebesar `60,5%` dibandingkan **Furniture** (`21,2%`) dan **Technology** (`18,3%`)—selisih `42,2%` antara Office Supplies dan Technology. Namun dari sisi nilai keuntungan, **Technology** justru penyumbang terbesar (`$145.45K` atau `50,79%`), disusul **Office Supplies** (`$122.49K` atau `42,77%`), sementara **Furniture** hanya menyumbang `$18.45K` (`6,44%`).
* **Sumber Kerugian Terbesar:** Dari tiga sub-kategori yang merugi (**Tables**, **Bookcases**, dan **Supplies**), **Tables** menyumbang `79%` porsi kerugian (mendekati `-$20K`), diikuti Bookcases (`16%`) dan Supplies (`5%`). Sebaliknya, **Copiers** menjadi sub-kategori penyumbang profit tertinggi.
* **Dominasi Pengiriman Standar:** **Standard Class** konsisten menjadi tulang punggung keuntungan di seluruh segmen (*Consumer*, *Corporate*, dan *Home Office*), sementara *Same Day* menghasilkan profit paling rendah.

## Rekomendasi Bisnis
1. **Evaluasi & Batasi Diskon di Wilayah Central:** Terapkan batas atas (*cap*) diskon khusus di wilayah Central agar pertumbuhan transaksi tidak mengorbankan margin profit, sementara wilayah West tetap dijaga tanpa diskon berlebihan.
2. **Perbaiki Margin Sub-Kategori Tables:** Tinjau ulang skema harga dan biaya pengiriman *Tables*, pertimbangkan opsi *bundling* dengan produk bermargin tinggi (seperti *Chairs* atau *Accessories*), atau terapkan sistem *made-by-order*.
3. **Dorong Pertumbuhan Pasar South:** Karena volume penjualan di wilayah **South** paling rendah (`~$400K`), lakukan riset produk yang paling diminati dan promosi terarah dibandingkan sekadar memangkas harga.
4. **Pertahankan Kinerja Produk & Logistik Utama:** Jaga ketersediaan stok kategori **Technology** (khususnya *Copiers*) dan pertahankan layanan **Standard Class**.

## Preview Dashboard Power BI
![Dashboard Power BI](images/Dashboard_Power_BI.jpg)

## Struktur File
* [`sql/analisis_superstore.sql`](./sql/analisis_superstore.sql) — Kumpulan 10 *query* SQL dari BigQuery (pengganti tautan konsol BigQuery pribadi)
* [`dashboards/`](./dashboards/) — File kerja Tableau (`Book1 (3).twbx`)
* [`data/`](./data/) — Dataset olahan Excel
* [`images/`](./images/) — Tangkapan layar *dashboard* Tableau & Power BI
* [`reports/`](./reports/) — Dokumen laporan analisis lengkap (PDF)
* [Notebook Google Colab](https://colab.research.google.com/drive/1kRUSgYAGxZftIUTC5qTw2F2FsNE9aB2x) *(pastikan akses berbagi diatur ke "Anyone with the link can view")*
