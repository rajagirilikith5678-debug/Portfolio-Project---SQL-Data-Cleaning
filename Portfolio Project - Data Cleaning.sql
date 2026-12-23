-- Data Cleaning

Select * from layoffs;

-- Removing duplicates
-- Syandardize the data 
-- Null values and blank values 
-- Remove any columns 


Create table layoffs_staging
like layoffs;

Select * from layoffs_staging;

Insert layoffs_staging select * from layoffs;

Select *, 
row_number() over(partition by company, industry, total_laid_off, percentage_laid_off, 'date')
as Row_num from layoffs_staging;


with duplicate_cte as (
Select *, 
row_number() over(partition by company, location, industry, total_laid_off, percentage_laid_off, 'date', stage, country, funds_raised_millions)
as Row_num from layoffs_staging)
select * from duplicate_cte
where row_num > 1;

Select * from layoffs_staging
where company = 'Casper';

CREATE TABLE `layoffs_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

Insert into layoffs_staging2 
Select *, 
row_number() over(partition by company, location, industry, total_laid_off, percentage_laid_off, 'date', stage, country, funds_raised_millions)
as Row_num from layoffs_staging;

delete from layoffs_staging2
where row_num > 1;

SET SQL_SAFE_UPDATES = 0;

Select * from layoffs_staging2
where row_num >1 ;

-- Duplicate data has been removed 

-- 2 Standardize the data 


select company, TRIM(company) from layoffs_staging2;

Update layoffs_staging2 
set company = TRIM(company);

select distinct industry from layoffs_staging2 order by 1;


Select * from layoffs_staging2 where industry like 'Crypto%';

Update layoffs_staging2 
set industry = 'Crypto'
where industry like 'Crypto%';

Select * from layoffs_staging2 where country like 'United States%' order by 1;

select distinct country,TRIM(Trailing '.' from country) from layoffs_staging2 order by 1;

Update layoffs_staging2 
set country = TRIM(Trailing '.' from country)
where country like 'United States%';

select distinct country from layoffs_staging2;


Select `date` from layoffs_staging2;


UPDATE layoffs_staging2
SET `date` = STR_TO_DATE(`date`, '%m/%d/%Y')
WHERE `date` LIKE '%/%';

Alter table layoffs_staging2
modify column `date` date;

-- Null values and Blank values 

Select * from layoffs_staging2;
Select * from layoffs_staging2 
where total_laid_off is null and percentage_laid_off is null;

Select * from layoffs_staging2 
where industry is null or industry = '';

Select t1.industry, t2.industry from 
layoffs_staging2 t1 join layoffs_staging2 t2 on 
t1.company=t2.company where (t1.industry is null or t1. industry = '')
and t2.industry is not null;

Update layoffs_staging2 t1
join layoffs_staging2 t2 on t1.company=t2.company
set t1.company=t2.company
where (t1.industry is null or t1.industry = '')
and t2.industry is not null;

Select * from layoffs_staging2
where company = 'Airbnb';


update layoffs_staging2
set industry = null 
where industry = '';

UPDATE layoffs_staging2 t1
JOIN layoffs_staging2 t2
    ON t1.company = t2.company
SET t1.industry = t2.industry
WHERE (t1.industry IS NULL OR t1.industry = '')
AND t2.industry IS NOT NULL
AND t2.industry <> '';

SELECT *
FROM layoffs_staging2
WHERE company = 'Airbnb';

Select * from layoffs_staging2;

Select * from layoffs_staging2
where total_laid_off is null and percentage_laid_off is null;

Delete from layoffs_staging2 
where total_laid_off is null and percentage_laid_off is null;


-- Removing unneccessary columns 

Alter table layoffs_staging2 
drop column row_num ;


