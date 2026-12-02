# 📊 Online Professional Courses Dashboard

### Power BI | Data Analytics | Business Intelligence

An interactive **Power BI Dashboard** designed to analyze student enrollments, course popularity, quiz performance, and financial metrics in an online professional learning platform.

The project focuses on transforming educational data into meaningful insights through data modeling, DAX calculations, and interactive visualizations.

## 📸 Dashboard Preview

**Dashboard screenshot:** Not uploaded yet. The preview will be displayed here once an actual Power BI screenshot is added to `images/dashboard.png`.

[View project repository](https://github.com/Anvarbek05/Online-Professional-Courses-Dashboard)

## 🎯 Project Objectives

- Analyze student enrollment trends over time.
- Identify the most popular professional courses.
- Evaluate student quiz performance and pass rates.
- Monitor revenue and payment statistics.
- Enable interactive analysis using multiple filters.
- Present key educational and financial metrics in a clear, accessible format.

## 📌 Key Performance Indicators

The following metrics were displayed in the dashboard:

| KPI | Value |
|---|---:|
| Total Students | 200 |
| Total Enrollments | 13 |
| Total Courses | 6 |
| Total Revenue | $16.98K |
| Average Quiz Score | 50.23 |
| Quiz Pass Rate | 38.46% |
| Average Payment Amount | $1.42K |

**Note:** These figures represent the dashboard's selected filter context and should not all be interpreted as dataset-wide totals.

## 🔍 Key Insights

### 1. Enrollment Trends

Monthly enrollments fluctuate across the displayed periods. December recorded the highest number of enrollments in the selected view.

### 2. Course Popularity

Among the displayed courses:

- Advanced Skills Design — 5 enrollments
- Creative — 3 enrollments
- Management Creative Beginner — 2 enrollments
- Writing Creative Design — 2 enrollments
- Creative Training — 1 enrollment

This analysis helps identify courses attracting the most interest within the selected segment.

### 3. Quiz Performance

- Average Quiz Score: **50.23**
- Pass Rate: **38.46%**
- Passed Quiz Results: **15**
- Failed Quiz Results: **24**

The relatively low pass rate suggests that further investigation into student performance and learning support could be valuable.

### 4. Financial Performance

The dashboard provides visibility into total revenue and average payment amounts, helping users monitor financial activity.

### 5. Interactive Filtering

Users can explore data using:

- Year
- Month
- Course Difficulty Level
- Course Category

These filters allow more detailed comparisons across time periods and course segments.

## 🛠️ Tools & Technologies

| Technology | Purpose |
|---|---|
| Power BI Desktop | Dashboard development |
| Power Query | Data cleaning and transformation |
| DAX | Calculated measures and KPIs |
| Data Modeling | Table relationships |
| Data Visualization | Interactive charts and reports |

## 🗂️ Data Model

The project uses educational platform data organized into related tables:

- `students` — Student information
- `courses` — Course details and categories
- `enrollments` — Course registrations
- `quizzes` — Quiz information
- `quiz_results` — Student quiz results
- `payments` — Financial transactions
- `calendar` — Date dimension for time-based analysis

The Calendar table supports year- and month-based filtering across enrollment and payment visualizations.

## 📐 DAX Measures

**Total Enrollments**

```dax
Total Enrollments =
COUNTROWS('public enrollments')
```

**Total Revenue**

```dax
Total Revenue =
SUM('public payments'[amount])
```

**Average Quiz Score**

```dax
Average Quiz Score =
AVERAGE('public quiz_results'[score])
```

**Pass Rate**

```dax
Pass Rate =
DIVIDE(
    CALCULATE(
        COUNTROWS('public quiz_results'),
        'public quiz_results'[Pass Status] = "Pass"
    ),
    COUNTROWS('public quiz_results'),
    0
)
```

The Pass Rate measure assumes that a `Pass Status` calculated column has already been created.

*Column names and formulas should be checked against the final Power BI model.*

## 📈 Dashboard Visualizations

| Visualization | Description |
|---|---|
| KPI Cards | Key educational and financial indicators |
| Horizontal Bar Chart | Course enrollment ranking |
| Line Chart | Monthly enrollment trends |
| Pie Chart | Passed vs. failed quiz results |
| Time-Series Chart | Date-based performance trends |
| Slicers | Interactive filtering |

## 🚀 How to Use

1. Download or clone this repository.
2. Open the `.pbix` project file in Microsoft Power BI Desktop.
3. Update data source paths or database credentials if necessary.
4. Refresh the dataset.
5. Use the dashboard slicers to explore different segments.
6. Review KPIs, enrollment trends, quiz results, and financial metrics.

## 📚 Dataset

**Dataset:** Online Skill Building and Professional Development Courses

**Source:** [DatabaseSample](https://databasesample.com/datasets/online-skill-building-and-professional-development-courses)

The dataset is used for educational data analysis and dashboard development.

## 💡 Conclusion

This project demonstrates how Power BI can transform educational platform data into actionable business insights.

It highlights the importance of combining data cleaning, relationship modeling, DAX measures, and effective visualization design.

The dashboard can support analysis of course popularity, student performance, enrollment activity, and financial trends.

## 🔮 Future Improvements

- Student retention analysis
- Course completion tracking, if completion data becomes available
- Advanced student performance analysis
- Revenue trend comparisons
- Additional drill-through pages
- Improved dashboard responsiveness and user experience

## 👨‍💻 Author

**Xolboyev Anvarbek**

Data Analytics & Power BI Enthusiast

GitHub: [Anvarbek05](https://github.com/Anvarbek05)

---

⭐ If you find this project useful, consider giving the repository a star!
