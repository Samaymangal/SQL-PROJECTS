-- DATA CLEANING SQL PROJECT 1

SELECT *
FROM layoffs;

-- PROCEDURE TO CLEAN DATA
-- 1. REMOVE DUPLICATES
-- 2. STANDARDIZE THE DATA
-- 3. NULL VALUES OR BLANK VALUES
-- 4. REMOVE UNNECESSARY ROWS AND COLUMNS

-- STEP 1 REMOVING DUPLICATES

CREATE TABLE layoffs_staging
like layoffs;

select *
from layoffs_staging;

insert layoffs_staging
select *
from layoffs;


select *,
row_number() over(
partition by company,industry,total_laid_off,percentage_laid_off,`date`) as row_num
from layoffs_staging;

with duplicate_cte as
(
select *,
row_number() over(
partition by company,location,
industry,total_laid_off,percentage_laid_off,`date`,stage,
country,funds_raised) as row_num
from layoffs_staging
)
select *
from duplicate_cte
where row_num > 1;



select *
from layoffs
where company='casper';


with duplicate_cte as
(
select *,
row_number() over(
partition by company,location,
industry,total_laid_off,percentage_laid_off,`date`,stage,
country,funds_raised) as row_num
from layoffs_staging
)
delete
from duplicate_cte
where row_num > 1;


CREATE TABLE `layoffs_staging2` (
  `company` text,
  `location` text,
  `total_laid_off` text,
  `date` text,
  `percentage_laid_off` text,
  `industry` text,
  `source` text,
  `stage` text,
  `funds_raised` int DEFAULT NULL,
  `country` text,
  `date_added` text,
  `row_num` int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

select *
from layoffs_staging2
where row_num >1;

insert into layoffs_staging2
select *,
row_number() over(
partition by company,location,
industry,total_laid_off,percentage_laid_off,`date`,stage,
country,funds_raised) as row_num
from layoffs_staging;

delete
from layoffs_staging2
where row_num >1;

select *
from layoffs_staging2;

-- STEP 2 = STANDARDIZING DATA

SELECT company,trim(company)
from layoffs_staging2;

update layoffs_staging2
set company = trim(company);

select distinct(industry)
from layoffs_staging2
order by 1;

select distinct location
from layoffs_staging2
order by 1;

select distinct country
from layoffs_staging2
order by 1;

select *
from layoffs_staging2;

select `date`,
str_to_date(`date`,'%m/%d/%Y') AS correct_date
from layoffs_staging2;

update layoffs_staging2
set `date`=str_to_date(`date`,'%m/%d/%Y') ;

select `date`
from layoffs_staging2;

alter table layoffs_staging2
modify column `date` date;

select *
from layoffs_staging2
where percentage_laid_off is null;

select *
from layoffs_staging2
where industry is null
or industry = '';

select *
from layoffs_staging2
where company='appsmith';

select *
from layoffs_staging2 t1
join layoffs_staging2 t2
	on t1.company=t2.company
where t1.industry is null or t1.industry=''
and t2.industry is not null;

select *
from layoffs_staging2
where percentage_laid_off=''
and total_laid_off='';

delete
from layoffs_staging2
where percentage_laid_off=''
and total_laid_off='';

select *
from layoffs_staging2;

alter table layoffs_staging2
drop column row_num;




















