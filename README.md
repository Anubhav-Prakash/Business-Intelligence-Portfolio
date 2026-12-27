# 🏏 IPL Analysis Dashboard (2008–2025) – Power BI Portfolio Project

<img width="1292" height="728" alt="image" src="https://github.com/user-attachments/assets/5495f73f-7bd0-4221-85e2-cce93cb4b6f4" />

---

**Analyzed 18 seasons** of **IPL match** and **player** data **(2008–2025)**, identifying a **65% surge** in **scoring aggression** **(sixes per match)** and key championship-conversion drivers by combining Excel data preparation with an interactive **Power BI model**.

> 🔗 _All hyperlinks in this README lead to specific, verified webpages or resources for direct access to tutorials, datasets, and downloads._

---

## 📦 Resources & Downloads

- 📁 [Download PBIX File & Assets](https://topmate.io/data_tutorials/1595934)  
- 📂 [Raw IPL Dataset (Google Drive)](https://drive.google.com/drive/folders/1OS0t10CvR_SgLB-DpqoLHCOr66dIIxO7)  
- 📘 [Data Tutorials Portfolio](https://topmate.io/data_tutorials)  
- 🎓 [Odin School Data Science Elite Course](https://www.0din.link/b8VS0PctT)

---

## 📁 Folder Structure

```
IPL_Analysis_2008_2025/
├── data/
│   ├── IPL_Seasons_2008_2025.csv
│   ├── Player_Stats.csv
│   ├── Venue_Info.csv
│   └── Awards.csv
├── visuals/
│   └── screenshots/
├── IPL_2008_2025_Dashboard.pbix
└── README.md
```
---

## 🔍 Key Insights

### 📊 From the Dashboard Data
- 🚀 **Sixes have exploded:** total sixes rose from **623 (2008)** to **1,296 (2025)**, and **sixes per match** went from about **10.7** to **17.5 (+63%)**.
- 📈 **Two big jumps:** 2018 (**706 → 872 **sixes) and 2022 (**687 → 1,062**), the year the league expanded to **10 teams** and **74 matches**.
- 🏏 **Fours stayed steady while sixes surged:** the **fours-to-sixes ratio dropped** from about **2.7 in 2008** to about **1.7 in 2025**.
- 💯 **Record hundreds in 2024:** **14 centuries**, the most in any season, against just **2 in 2009**.
- 🎯 **Fifties at an all-time high:** **143 half-centuries in 2025 (about 1.9 per match)** compared with **70 in 2009 (about 1.2 per match)**.
- 🏟️ **Venue spread:** **2020** was played at just **3 venues**, while **2025** used a record **14 venues**.

### 🏆 Champions & Finals
- 🏆 **Two teams lead on titles:** **Mumbai Indians** and **Chennai Super Kings** have **5 titles each**, followed by **Kolkata Knight Riders** with **3**.
- 🌟 **8 different champions in 18 seasons:** **Rajasthan Royals (2008)**, **Deccan Chargers (2009)**, **Sunrisers Hyderabad (2016)**, **Gujarat Titans (2022)** and **Royal Challengers Bengaluru (2025)** each have one title, which shows how open the league has been.
- 🥇 **MI win finals, CSK reach them:** **MI won 5 of 6 finals**, while **CSK played 10 finals** (**5 wins, 5 losses**).
- 😮 **RCB's long wait:** **runners-up in 2009**, **2011 and 2016** before **finally winning in 2025**.

### 📌 Notable Records (external reference)
- 🏏 **Virat Kohli's 973 runs in 2016** remains the **highest single-season total** and the **Orange Cap benchmark**.
- 💥 **287/3 by SRH in 2024** is the **highest team total** in **IPL history**.

---

## 📊 Dashboard Highlights

| Feature                  | Description                                                  |
|--------------------------|--------------------------------------------------------------|
| Season Overview          | Total matches, runs, wickets, sixes, fours, MVPs             |
| Team Performance         | Win/loss stats, rankings, net run rate                       |
| Player Insights          | Orange/Purple Cap holders, top performers                    |
| Drillthrough Pages       | Deep dive into individual teams and players                  |
| Dynamic UX               | Slicers, bookmarks, tooltips, and responsive visuals         |

---

## 🧮 SQL Queries

The supporting SQL queries cover season summaries, team and player statistics, and championship records.

<p align="center">
  <img src="./SQL%20Queries%20Screenshot.png" alt="SQL queries used for the IPL analysis" width="955">
</p>

- [View the SQL queries](./IPL_Analysis_Queries.sql)

---

## 🏆 Season-wise Winners & Runners-up  Summary (2008–2025)

<details>
<summary>Click to view full Season-wise Summary Table (2008–2025)</summary>

| Year | 6's | 4's | Total Matches | Total Teams | 100's | 50's | Total Venues | Winner | Runner-Up |
|------|-----|-----|---------------|-------------|-------|------|--------------|--------|-----------|
| 2008 | 623 | 1703 | 58 | 8 | 6 | 83 | 9 | RR | CSK |
| 2009 | 508 | 1321 | 57 | 7 | 2 | 70 | 8 | SH | RCB |
| 2010 | 587 | 1709 | 60 | 8 | 4 | 88 | 13 | CSK | MI |
| 2011 | 639 | 1916 | 73 | 10 | 6 | 89 | 12 | CSK | RCB |
| 2012 | 733 | 1911 | 74 | 9 | 6 | 96 | 12 | KKR | CSK |
| 2013 | 681 | 2054 | 76 | 9 | 4 | 99 | 13 | MI | CSK |
| 2014 | 715 | 1563 | 60 | 8 | 3 | 91 | 13 | KKR | PK |
| 2015 | 692 | 1611 | 59 | 8 | 4 | 89 | 13 | MI | CSK |
| 2016 | 639 | 1633 | 60 | 8 | 7 | 110 | 11 | SH | RCB |
| 2017 | 706 | 1612 | 59 | 8 | 5 | 95 | 11 | MI | RPS |
| 2018 | 872 | 1652 | 60 | 8 | 5 | 101 | 10 | CSK | SH |
| 2019 | 786 | 1655 | 60 | 8 | 6 | 106 | 9 | MI | CSK |
| 2020 | 736 | 1589 | 60 | 8 | 5 | 110 | 3 | MI | DC |
| 2021 | 687 | 1551 | 60 | 8 | 4 | 89 | 7 | CSK | KKR |
| 2022 | 1062 | 2020 | 74 | 10 | 8 | 110 | 6 | GT | RR |
| 2023 | 1124 | 2175 | 74 | 10 | 12 | 141 | 12 | CSK | GT |
| 2024 | 1261 | 2175 | 71 | 10 | 14 | 128 | 13 | KKR | SH |
| 2025 | 1296 | 2251 | 74 | 10 | 9 | 143 | 14 | RCB | PK |

</details>


**Team abbreviations:** RR = Rajasthan Royals, CSK = Chennai Super Kings, SH = Sunrisers Hyderabad / Deccan Chargers, RCB = Royal Challengers Bengaluru, MI = Mumbai Indians, KKR = Kolkata Knight Riders, PK = Punjab Kings, RPS = Rising Pune Supergiant, DC = Delhi Capitals, GT = Gujarat Titans

*" Mumbai Indians and Chennai Super Kings lead with 5 titles each."*

---


```
IPL_Analysis_2008_2025/
├── data/
│   ├── IPL_Seasons_2008_2025.csv
│   ├── Player_Stats.csv
│   ├── Venue_Info.csv
│   └── Awards.csv
├── visuals/
│   └── screenshots/
├── IPL_2008_2025_Dashboard.pbix
└── README.md
```

## 🧠 Skills Demonstrated

- ✅ Microsoft Excel
- ✅ Power Query for data cleaning and transformation  
- ✅ SQL for data querying, joins, filtering, and aggregation
- ✅ Advanced DAX (e.g., `CALCULATE`, `RANKX`, `SWITCH`)  
- ✅ Data modeling with multiple related tables  
- ✅ UX design with bookmarks, tooltips, and drillthroughs  
- ✅ KPI cards, matrix tables, and dynamic charts  
- ✅ Portfolio-ready dashboard polish and layout

---

## 📥 How to Use

1. Clone or download this repository.  
2. Open `.pbix` file in Power BI Desktop.  
3. Use slicers to filter by season, team, or player.  
4. Explore drillthrough pages and bookmark navigation.  
5. Customize visuals or extend analysis as needed.

---

## 🙏 Credits & Attribution

- 📡 Data Source: IPL datasets (public/simulated)  
- 🎨 Visual Inspiration: Power BI Community & YouTube Creators  
- 📢 Tutorial by: [Data Tutorials – YouTube](https://www.youtube.com/@DataTutorials)

---

## ⚠️ Disclaimer

All logos, images, and datasets belong to their respective owners. This project is for educational and portfolio purposes only. Redistribution or commercial use is prohibited.

---
