/* ============================================================
   COVID-19 DATA EXPLORATION - PORTFOLIO PROJECT
   Database : PortfolioProject
   Tables   : CovidDeaths, CovidVaccinations
   Skills   : Joins, CTEs, Temp Tables, Window Functions,
              Aggregate Functions, Views, Converting Data Types
   ============================================================

   CONTENTS
   0. Setup
   1. Initial Data Exploration
   2. Total Cases vs Total Deaths
   3. Total Cases vs Population
   4. Countries with Highest Infection Rate
   5. Countries with Highest Death Count
   6. Break Down by Continent
   7. Global Numbers
   8. Total Population vs Vaccination
   9. CTE
   10. Temp Table
   11. Views for Power BI / Visualizations
   12. Verify Views
   ============================================================ */


-- ============================================================
-- 0. SETUP
-- ============================================================

USE PortfolioProject
GO


-- ============================================================
-- 1. INITIAL DATA EXPLORATION
-- ============================================================

select *
from 
	PortfolioProject..CovidDeaths
where
	continent is not null
order by
	3,4

select *
from PortfolioProject..CovidVaccinations
order by 3,4

select location, date,total_cases,new_cases,total_deaths,population
from PortfolioProject..CovidDeaths
order by 1,2


-- ============================================================
-- 2. TOTAL CASES VS TOTAL DEATHS
-- ============================================================

--Total Cases vs Total Deaths
--Shows Likelihood od Dying if you contrat in your country

select location, date,total_cases,total_deaths,(total_deaths/total_cases)*100 AS DeathPercentage
from PortfolioProject..CovidDeaths
--where location like '%states%'
where
	continent is not null
order by 1,2


select location, date,total_cases,total_deaths,(total_deaths/total_cases)*100 AS DeathPercentage
from PortfolioProject..CovidDeaths
where location like '%Ind%'
order by 1,2


-- ============================================================
-- 3. TOTAL CASES VS POPULATION
-- ============================================================

--Total Cases vs Population
--shows what % of populatiobn got covid

select 
	location, 
	date,
	population,
	total_cases,
	(total_cases/population)*100 AS PercentPopulationInfected
from 
	PortfolioProject..CovidDeaths
--where location like '%ind%'
order by 
	1,2


-- ============================================================
-- 4. COUNTRIES WITH HIGHEST INFECTION RATE
-- ============================================================

--Countries with Highest Infection Rate Compared to Population

select 
	location,
	population,
	MAX(total_cases) as HighestInfectionCount,
	MAX((total_cases/population))*100 AS PercentPopulationInfected
from 
	PortfolioProject..CovidDeaths
--where location like '%ind%'
where
	continent is not null
group by 
	location,
	population
order by 
	PercentPopulationInfected desc


-- ============================================================
-- 5. COUNTRIES WITH HIGHEST DEATH COUNT
-- ============================================================

-- Countries with Highest DeathCount per Population

select 
	location,
	MAX(cast(total_deaths as int)) as TotalDeathCount
from 
	PortfolioProject..CovidDeaths
--where location like '%ind%'
where
	continent is not null
group by 
	location
order by 
	TotalDeathCount desc


-- ============================================================
-- 6. BREAK DOWN BY CONTINENT
-- ============================================================

-- BREAK BY CONTINENTS


-- Showing Continents with Hightest Death Count per Population

select 
	continent,
	MAX(cast(total_deaths as int)) as TotalDeathCount
from 
	PortfolioProject..CovidDeaths
--where location like '%ind%'
where
	continent is not null
group by 
	continent
order by 
	TotalDeathCount desc



-- ============================================================
-- 7. GLOBAL NUMBERS
-- ============================================================

-- GLOBAL NUMBERS

select SUM(new_cases) as total_cases, SUM(cast(new_deaths as int)) as total_deaths, SUM(cast(new_deaths as int))/SUM(new_cases)*100 as DeathPercentage
from PortfolioProject..CovidDeaths
--where location like '%states%' and 
where continent is not null
--group by date
order by 1,2

select date,SUM(new_cases) as total_cases, SUM(cast(new_deaths as int)) as total_deaths, SUM(cast(new_deaths as int))/SUM(new_cases)*100 as DeathPercentage
from PortfolioProject..CovidDeaths
--where location like '%states%' and 
where continent is not null
group by date
order by 1,2



/*select 
	continent,
	location,
	new_tests
from 
	PortfolioProject..CovidVaccinations
where
	new_tests  like '%1282%'
    --(location like '%mald%' and continent like '%asia%') and (new_tests is not null and Continent is not null)
order by
	new_tests desc
*/

 
-- ============================================================
-- 8. TOTAL POPULATION VS VACCINATION
-- ============================================================

--looking at total population vs vaccination

select dea.continent,dea.location,dea.date,dea.population, vac.new_vaccinations
, SUM(CONVERT(int,vac.new_vaccinations)) OVER (partition by dea.location order by dea.location , dea.date) as RollingPeopleVaccinated
--, (RollingPeopleVaccinated/population)*100
from PortfolioProject..CovidDeaths dea
join PortfolioProject..CovidVaccinations vac
	on dea.location = vac.location and
	dea.date = vac.date
where dea.continent is not null
order by 2,3



-- ============================================================
-- 9. CTE
-- ============================================================

-- use cte

;With PopvsVac (Continent,location,date,population,New_vaccinations,RollingPeopleVaccinated)
as 
(
select dea.continent,dea.location,dea.date,dea.population, vac.new_vaccinations
, SUM(CONVERT(int,vac.new_vaccinations)) OVER (partition by dea.location order by dea.location , dea.date) as RollingPeopleVaccinated
--, (RollingPeopleVaccinated/population)*100
from PortfolioProject..CovidDeaths dea
join PortfolioProject..CovidVaccinations vac
	on dea.location = vac.location and
	dea.date = vac.date
where dea.continent is not null
--order by 2,3
)
select * ,(RollingPeopleVaccinated/population)*100
from PopvsVac


-- ============================================================
-- 10. TEMP TABLE
-- ============================================================

--TEMP TABLE


DROP Table if exists #PercentPopulationVacinated
Create table #PercentPopulationVacinated
(
Continent nvarchar(255),
Location nvarchar(255),
Date datetime,
Population numeric,
New_vaccinated numeric,
RollingpeopleVaccinated numeric
)


Insert into #PercentPopulationVacinated
select dea.continent,dea.location,dea.date,dea.population, vac.new_vaccinations
, SUM(CONVERT(int,vac.new_vaccinations)) OVER (partition by dea.location order by dea.location , dea.date) as RollingPeopleVaccinated
--, (RollingPeopleVaccinated/population)*100
from PortfolioProject..CovidDeaths dea
join PortfolioProject..CovidVaccinations vac
	on dea.location = vac.location and
	dea.date = vac.date
--where dea.continent is not null
--order by 2,3


select * ,(RollingPeopleVaccinated/population)*100
from #PercentPopulationVacinated

Go


-- ============================================================
-- 11. VIEWS FOR POWER BI / VISUALIZATIONS
-- NOTE: every CREATE VIEW must be the first statement in its
--       batch, so keep a GO on its own line between views.
-- ============================================================

-- Creating View to store data for later visualizations
CREATE OR ALTER VIEW
	PercentPopulationVacinated as
select dea.continent,dea.location,dea.date,dea.population, vac.new_vaccinations
, SUM(CONVERT(int,vac.new_vaccinations)) OVER (partition by dea.location order by dea.location , dea.date) as RollingPeopleVaccinated
--, (RollingPeopleVaccinated/population)*100
from PortfolioProject..CovidDeaths dea
join PortfolioProject..CovidVaccinations vac
	on dea.location = vac.location and
	dea.date = vac.date
where dea.continent is not null
--order by 2,3
Go 

select *
from PercentPopulationVacinated


GO
CREATE OR ALTER VIEW CovidGlobalNumbers AS
SELECT date,
       SUM(new_cases) AS total_cases,
       SUM(CAST(new_deaths AS bigint)) AS total_deaths,
       SUM(CAST(new_deaths AS bigint)) * 100.0 / NULLIF(SUM(new_cases), 0) AS DeathPercentage
FROM PortfolioProject..CovidDeaths
WHERE continent IS NOT NULL
GROUP BY date
GO

CREATE OR ALTER VIEW CovidInfectionByCountry AS
SELECT location, population,
       MAX(total_cases) AS HighestInfectionCount,
       MAX(total_cases * 100.0 / population) AS PercentPopulationInfected
FROM PortfolioProject..CovidDeaths
WHERE continent IS NOT NULL
GROUP BY location, population
GO

CREATE OR ALTER VIEW CovidDeathsByContinent AS
SELECT location AS continent,
       MAX(CAST(total_deaths AS bigint)) AS TotalDeathCount
FROM PortfolioProject..CovidDeaths
WHERE continent IS NULL
  AND location NOT IN ('World', 'European Union', 'International')
  AND location NOT LIKE '%income%'
GROUP BY location
GO


-- ============================================================
-- 12. VERIFY VIEWS
-- ============================================================

SELECT name FROM sys.views ORDER BY name