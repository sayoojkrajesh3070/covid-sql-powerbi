# COVID-19 Data Exploration: SQL Server and Power BI

An end-to-end data analysis project that explores global COVID-19 cases, deaths and vaccinations. The data is explored and shaped in **SQL Server**, then visualised in a 3-page interactive **Power BI** dashboard.

**Period covered:** 1 January 2020 to 30 April 2021

---

## Dashboard preview

| Global overview | Infection by country | Vaccination progress |
|---|---|---|
| ![Global overview](screenshots/page1_global_overview.png) | ![Infection by country](screenshots/page2_country_analysis.png) | ![Vaccination progress](screenshots/page3_vaccination_progress.png) |

---

## Business questions

1. How many people were infected and how many died, and how did daily cases and deaths change over time?
2. Which countries had the highest share of their population infected?
3. Which continents had the highest death counts?
4. How did the global vaccine rollout progress, and which countries administered the most doses?

---

## Tools and skills

| Area | Details |
|---|---|
| Database | SQL Server Express, SQL Server Management Studio |
| SQL | Joins, CTEs, temp tables, window functions (rolling totals), aggregate functions, data type conversion, views |
| Visualisation | Power BI Desktop: KPI cards, line charts, filled map, Top N bar charts, slicers, DAX measures |
| Version control | Git and GitHub |

---

## Project structure

```
covid-sql-powerbi/
├── Covid_Portfolio_Project.sql     # all SQL queries, organised in numbered sections
├── COVID_Portfolio_Project.pbix    # Power BI dashboard
├── data/
│   ├── CovidDeaths.xlsx            # cases, deaths and population by country and date
│   └── CovidVaccinations.xlsx      # tests and vaccinations by country and date
├── screenshots/                    # dashboard images used in this README
│   ├── page1_global_overview.png
│   ├── page2_country_analysis.png
│   └── page3_vaccination_progress.png
└── README.md
```

---

## Data

Two tables from the Our World in Data COVID-19 dataset, provided as Excel files in the `data/` folder and loaded into a SQL Server database called `PortfolioProject`:

- `CovidDeaths`: cases, deaths and population by country and date
- `CovidVaccinations`: tests and vaccinations by country and date

Rows where `continent` is NULL are aggregates (World, continents, income groups), so they are excluded from country-level analysis.

---

## SQL work

The script is in `Covid_Portfolio_Project.sql` and follows this order:

1. Initial data exploration
2. Total cases vs total deaths (death percentage)
3. Total cases vs population (percent infected)
4. Countries with the highest infection rate
5. Countries with the highest death count
6. Breakdown by continent
7. Global numbers
8. Total population vs vaccination (rolling total using a window function)
9. CTE version of the rolling vaccination calculation
10. Temp table version
11. Views for Power BI
12. View check

### Views used by Power BI

| View | Purpose |
|---|---|
| `CovidGlobalNumbers` | Daily global cases, deaths and death percentage |
| `CovidInfectionByCountry` | Highest case count and percent of population infected per country |
| `CovidDeathsByContinent` | Total deaths per continent |
| `PercentPopulationVacinated` | Rolling vaccination totals per country and date |

---

## Power BI dashboard

**Page 1: Global overview.** Total cases, total deaths and death rate cards, daily new cases and deaths over time, deaths by continent, and a date range slicer.

**Page 2: Infection by country.** A filled map shaded by percent of population infected, a top 10 bar chart, summary cards and a country slicer.

**Page 3: Vaccination progress.** Cumulative doses over time, total doses, doses per 100 people, countries vaccinating, a top 10 chart by total doses, and a country slicer.

---

## Key findings

- **Scale:** about 150.6 million cases and 3 million deaths were recorded globally by April 2021, a death rate of about 2.11%.
- **Waves:** daily cases and deaths rose in distinct waves, with the highest daily deaths around January 2021 and another climb in early 2021.
- **Continents:** Europe recorded the most deaths (about 1 million), followed by North America and South America. Oceania recorded very few.
- **Infection rates:** small countries led by share of population infected, with Andorra at about 17.1%, followed by Montenegro, Czechia and San Marino. The US ranks ninth in the top 10.
- **Vaccination:** about 947 million doses had been administered across 142 countries by April 2021, or about 12.2 doses per 100 people. Rollout began around December 2020 and accelerated sharply from February 2021.
- **Top vaccinators by total doses:** the United States, China and India.

---

## Limitations and notes

- The data ends on 30 April 2021, so findings describe the first 16 months of the pandemic only.
- `new_vaccinations` counts **doses**, not people, so someone who received two doses is counted twice. The dashboard therefore reports doses per 100 people, not percent vaccinated.
- Some countries report no vaccination data in this period, so their cards show a blank.
- Case and death counts depend on each country's testing and reporting practices, so comparisons between countries should be made with care.

---

## How to run

1. Create a SQL Server database named `PortfolioProject`, then import `data/CovidDeaths.xlsx` and `data/CovidVaccinations.xlsx` into it as tables named `CovidDeaths` and `CovidVaccinations` (in SSMS: right-click the database, then **Tasks > Import Data**).
2. Run `Covid_Portfolio_Project.sql` in SSMS. The `GO` statements between views are required.
3. Open `COVID_Portfolio_Project.pbix` in Power BI Desktop and update the data source to your server name if it differs.

---

## Author

**Sayooj K Rajesh**
B.Tech in AI and Data Science | Data analyst
[LinkedIn](https://linkedin.com/in/sayooj-rajesh-3aa962254)
