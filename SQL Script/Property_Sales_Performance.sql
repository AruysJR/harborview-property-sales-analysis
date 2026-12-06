/*
   Project Topic: Property Sales Performance Analysis
   Domain       : Real Estate
   Industry     : Real Estate and Property Management
   Client       : Harborview Realty Group
*/

-- Create the database
Create database Harborview_Realty_Group;

-- Switch to the DB 
use  Harborview_Realty_Group;

-- import the table

-- show tables
show tables;

-- Lets Count The Number of Rows
--  I had 4240  No. of Rows  after importing the first time, so I had to drop the tables and import again with 12 columns set to text this time around
select count(*) as `No. of Rows` from harborview_property_sales; -- 5000  No. of Rows 
select count(*) from harborview_property_sales;


 -- checking the structure of the table
 describe harborview_property_sales;
 
 -- creating a backup data
 create table harborview_property_sales_backup as(select * from harborview_property_sales);
 
 -- Counting both the original rows and the backup rows
select count(*) as original_rows from harborview_property_sales;
select count(*) as backup_rows from harborview_property_sales_backup;
 
 -- Cleaning/EDA
select distinct property_id from harborview_property_sales; -- all distinct(5000)
select distinct city from harborview_property_sales; -- 31 distinct values
select distinct neighbourhood from harborview_property_sales; -- 184 distinct value
select distinct property_type from harborview_property_sales; -- 23 distinct value
select distinct bedrooms from harborview_property_sales; -- 6 distinct value
select distinct listing_source from harborview_property_sales; -- 46 distinct value
select distinct agent_name from harborview_property_sales; -- 130 distinct value
select distinct listing_date from harborview_property_sales; -- 1061 distinct value
select distinct sale_date from harborview_property_sales; -- 901 distinct value
select distinct listing_price from harborview_property_sales; -- 553 distinct value
select distinct sale_price from harborview_property_sales; -- 1921 distinct value
select distinct days_on_market from harborview_property_sales; -- 153 distinct value


 -- previewing the table
 select * from harborview_property_sales;
 
 -- checking for blanks
 Select property_id from harborview_property_sales where property_id in ('', ' ', null); -- no blanks
 Select `city` from harborview_property_sales where `city` in ('', ' ', null); -- no blanks
 Select `neighbourhood` from harborview_property_sales where `neighbourhood` in ('', ' ', null); -- 291 blanks
 Select property_type from harborview_property_sales where property_type in ('', ' ', null); -- no blanks
 Select `bedrooms` from harborview_property_sales where `bedrooms`in ('', ' ', null); -- 184 blanks
 Select listing_source from harborview_property_sales where listing_source in ('', ' ', null); -- 274 blanks
 Select agent_name from harborview_property_sales where agent_name in ('', ' ', null); -- 198 blanks
 Select listing_date from harborview_property_sales where listing_date in ('', ' ', null); -- no blanks
 Select sale_date from harborview_property_sales where sale_date in ('', ' ', null); -- no blanks
 Select listing_price from harborview_property_sales where listing_price in ('', ' ', null); -- 209 blanks
 Select sale_price from harborview_property_sales where sale_price in ('', ' ', null); -- 137 blanks
 Select days_on_market from harborview_property_sales where days_on_market in ('', ' ', null); -- 266 blanks
 
 select * from harborview_property_sales;
 
-- Checking for Distinct Values and Case Sensitivity
-- 'binary' forces an exact comparison so 'Austin' and 'AUSTIN' show as separate rows. 
-- similar to the issue we had/faced with 'Female' and 'FEmale' when we started to work in our tableau in the last project
select distinct binary city from harborview_property_sales; -- 43 exact values. Case variants is 43-31 = 12 case variant
select distinct binary property_type from harborview_property_sales; -- 29 exact values. 29-23 = 6 Case variant
select distinct binary listing_source from harborview_property_sales; -- 58 exact values 46-58 = 12 Case variant
select distinct binary neighbourhood from harborview_property_sales; -- 244 exact values. 244-184 = 60 case variants
select distinct binary bedrooms from harborview_property_sales; -- 6 exact values. 6-6 = 0 -- No difference
select distinct binary agent_name from harborview_property_sales; -- 160 exact values. 160-130 = 30 Case Variants
select distinct binary sale_price from harborview_property_sales; -- 1921 exact values. 1921-1921 = 0 -- no difference
select distinct binary days_on_market from harborview_property_sales; -- 153 exact values. 153-153 = 0 - no difference
select distinct binary property_id from harborview_property_sales; -- 5000 exact values. 5000-5000 = 0 -- No difference
select distinct binary listing_date from harborview_property_sales; -- 1061 exact values. 1061-1061 = 0 -- No difference
select distinct binary listing_price from harborview_property_sales; -- 553 exact values. 553-553 = 0 -- no difference


 -- Check the property_id format and making sure they all followed the same format (all should look like HV-100001, HV-100002,...)
select * from harborview_property_sales where property_id not like 'HV-%' or length(property_id) <> 9; -- no rows returned

select * from harborview_property_sales;

-- checking for duplicates
select property_id ,count(property_id) as freq from harborview_property_sales 
group by property_id having count(property_id)>1;  -- No duplicates

-- Trimming categorical columns(city,Neighboorhood, property_type, listing_source, agent_name)
set sql_safe_updates = 0;

-- City
select distinct city,trim(city) from harborview_property_sales; 
START TRANSACTION;
UPDATE harborview_property_sales
SET city = TRIM(city);

select distinct city from harborview_property_sales -- Previewing the column before committing
COMMIT;

-- Neighboorhood
select distinct neighbourhood,trim(neighbourhood) from harborview_property_sales; 
START TRANSACTION;
UPDATE harborview_property_sales
SET neighbourhood = TRIM(neighbourhood);

select distinct neighbourhood from harborview_property_sales
COMMIT;

-- Property_Type
select distinct property_type,trim(property_type) from harborview_property_sales; 
START TRANSACTION;
UPDATE harborview_property_sales
SET property_type = TRIM(property_type);

select distinct property_type from harborview_property_sales
COMMIT;

-- Listing_Source
select distinct listing_source,trim(listing_source) from harborview_property_sales; 
START TRANSACTION;
UPDATE harborview_property_sales
SET listing_source = TRIM(listing_source);

select distinct listing_source from harborview_property_sales
COMMIT;

-- Agent_Name
select distinct agent_name,trim(agent_name) from harborview_property_sales; 
START TRANSACTION;
UPDATE harborview_property_sales
SET agent_name = TRIM(agent_name);

select distinct agent_name from harborview_property_sales;
COMMIT;



-- STANDARDISING CATEGORY VALUES
-- CITY
select distinct city from harborview_property_sales;
/* correcting differences in letter casing, spelling, and extra spaces in category values.
-- 'lower()' converts values to lowercase for easier comparison, while 'REPLACE()' changes double spaces to single spaces.
-- 'case' maps identified variations to one standard name, while 'ELSE' keeps other values unchanged.
-- First, we will count the number of rows in the city column that contain at least two spaces*/

select count(*) from harborview_property_sales where city like '%  %'; -- 2 
select distinct city from harborview_property_sales where city like '%  %'; -- San Diego
start transaction;
update harborview_property_sales
set city = case
    when lower(replace(city,'  ',' ')) in ('austin','austn','austin tx') then 'Austin'
    when lower(replace(city,'  ',' ')) in ('denver','denvre','denver co') then 'Denver'
    when lower(replace(city,'  ',' ')) in ('portland','portlnad','portland or') then 'Portland'
    when lower(replace(city,'  ',' ')) in ('san diego','san deigo','san diego ca') then 'San Diego'
    when lower(replace(city,'  ',' ')) in ('seattle','seatle','seattle wa') then 'Seattle'
    when lower(replace(city,'  ',' ')) in ('tampa','tmapa','tampa fl') then 'Tampa'
    else city end;
    
select distinct city from harborview_property_sales; -- 6 values: Austin, Denver, Portland, San Diego, Seattle, Tampa
commit;
select distinct binary city from harborview_property_sales; -- 3 values
select city, count(*) as freq from harborview_property_sales group by city order by freq desc; -- Seattle 1102, San Diego 1012, Denver 909, Portland 798, Austin 693, Tampa 486 (total 5000)



-- PROPERTY TYPE
select distinct property_type from harborview_property_sales;
/*-- changed 'Flat' and 'Apt' to 'Apartment',
-- 'Single-Family Home','Detached Home' and 'Detached' to 'Detached House',
--  'Townhome' to 'Townhouse'*/
select count(*) from harborview_property_sales where property_type like '%  %'; -- 10
select distinct property_type from harborview_property_sales where property_type like '%  %'; -- Detached  House
start transaction;
update harborview_property_sales
set property_type = case
    when lower(replace(property_type,'  ',' ')) in ('apartment','apartments','apartment unit','apartmnet','apt','flat') then 'Apartment'
    when lower(replace(property_type,'  ',' ')) in ('detached house','detached','detached home','detatched house','single-family home') then 'Detached House'
    when lower(replace(property_type,'  ',' ')) in ('townhouse','town house','town-house','townhome','townhosue') then 'Townhouse'
    else property_type end;
    
select distinct property_type from harborview_property_sales; -- 3 values: Apartment, Detached House, Townhouse
commit;
select distinct binary property_type from harborview_property_sales; -- 3 values
select property_type, count(*) as freq from harborview_property_sales group by property_type order by freq desc; -- Detached House 2131, Apartment 1689, Townhouse 1180



-- Listing_Source
select distinct listing_source from harborview_property_sales;
/*  Changed 'Newspaper Ad' and 'Print Media' to 'Print Advertising',
--   'Facebook/Instagram' and 'Social Media Ad' to  'Social Media',
--   'Agency Website' and 'Company Website' to 'Company Website',
--   'Online Listing' and 'Word of Mouth' stay as their own sources*/
select count(*) from harborview_property_sales where listing_source like '%  %'; -- 9
select distinct listing_source from harborview_property_sales where listing_source like '%  %'; -- 'Open  House', 'Print  Advertising', 'Social  Media'
start transaction;
update harborview_property_sales
set listing_source = case
    when lower(replace(listing_source,'  ',' ')) in ('website','websit','web','agency website','company website','online listing') then 'Website'
    when lower(replace(listing_source,'  ',' ')) in ('referral','referal','referrals','client referral', 'word of mouth') then 'Referral'
    when lower(replace(listing_source,'  ',' ')) in ('open house','open home','open hosue','open-house','openhouse') then 'Open House'
    when lower(replace(listing_source,'  ',' ')) in ('print advertising','print ad','print advertsing','print media','newspaper ad') then 'Print Advertising'
    when lower(replace(listing_source,'  ',' ')) in ('social media','soical media','social','social media ad','facebook/instagram') then 'Social Media'
    when lower(replace(listing_source,'  ',' ')) in ('walk-in','walk in','walk-inn','walkin','walk-in client') then 'Walk-In'
    else listing_source end;
    
    rollback;
    
 select distinct listing_source from harborview_property_sales;   
commit;
select distinct binary listing_source from harborview_property_sales; -- 6 values + 1 blank
select listing_source, count(*) as freq from harborview_property_sales group by listing_source order by freq desc;
-- Website 1775, Referral 922, Open House 654, Social Media 622, Walk-In 358, Print Advertising 352, blank 274, Online Listing 26, Word of Mouth 17



-- NEIGHBOURHOOD
select distinct neighbourhood from harborview_property_sales;
/*correcting typo spellings*/
-- checking the ity and neighbourhood column
SELECT DISTINCT city, neighbourhood FROM harborview_property_sales ORDER BY city, neighbourhood;

select count(*) from harborview_property_sales where neighbourhood like '%  %'; -- 10
select distinct neighbourhood from harborview_property_sales where neighbourhood like '%  %'; -- 'South  Tampa', 'Ybor  City', 'Cherry  Creek', 'Capitol  Hill',
-- 'Capitol  Hill', 'St.  Johns', 'Chula  Vista', 'Mira  Mesa', 'Round  Rock'
start transaction;
update harborview_property_sales
set neighbourhood = case
    -- Austin
    when lower(replace(neighbourhood,'  ',' ')) in ('circle c','cricle c') then 'Circle C'
    when lower(replace(neighbourhood,'  ',' ')) in ('clarksville','calrksville','clakrsville','clarskville') then 'Clarksville'
    when lower(replace(neighbourhood,'  ',' ')) in ('east austin','east uastin','eats austin') then 'East Austin'
    when lower(replace(neighbourhood,'  ',' ')) in ('mueller','mueler','muller') then 'Mueller'
    when lower(replace(neighbourhood,'  ',' ')) in ('round rock','ronud rock','roun rock','round orck','roundrock') then 'Round Rock'
    when lower(replace(neighbourhood,'  ',' ')) in ('zilker','zliker') then 'Zilker'
    
    -- Denver
    when lower(replace(neighbourhood,'  ',' ')) in ('cherry creek','cherr creek','cherry ceek','cherry reek') then 'Cherry Creek'
    when lower(replace(neighbourhood,'  ',' ')) in ('highlands','highalnds','highands','higlands','higlhands','hihlands') then 'Highlands'
    when lower(replace(neighbourhood,'  ',' ')) in ('montbello','monbello','montblelo','montbllo','montello') then 'Montbello'
    when lower(replace(neighbourhood,'  ',' ')) in ('park hill','pak hill','pakr hill','park ihll','park ill','prk hill') then 'Park Hill'
    when lower(replace(neighbourhood,'  ',' ')) in ('rino') then 'RiNo'
    when lower(replace(neighbourhood,'  ',' ')) in ('wash park','wahs park','was park') then 'Wash Park'
    -- Portland
    when lower(replace(neighbourhood,'  ',' ')) in ('alberta arts','aberta arts','alberta ats','albrta arts','alebrta arts') then 'Alberta Arts'
    when lower(replace(neighbourhood,'  ',' ')) in ('hawthorne','hathorne','hawhorne','hawthrne','hawthrone') then 'Hawthorne'
    when lower(replace(neighbourhood,'  ',' ')) in ('lents','letns') then 'Lents'
    when lower(replace(neighbourhood,'  ',' ')) in ('pearl district','parl district','pear district','pearl istrict') then 'Pearl District'
    when lower(replace(neighbourhood,'  ',' ')) in ('sellwood','sllwood') then 'Sellwood'
    when lower(replace(neighbourhood,'  ',' ')) in ('st. johns') then 'St. Johns'
    -- San Diego
    when lower(replace(neighbourhood,'  ',' ')) in ('chula vista','chula vitsa') then 'Chula Vista'
    when lower(replace(neighbourhood,'  ',' ')) in ('hillcrest','hilclrest','hillcrset') then 'Hillcrest'
    when lower(replace(neighbourhood,'  ',' ')) in ('la jolla','l jolla','lajolla') then 'La Jolla'
    when lower(replace(neighbourhood,'  ',' ')) in ('mira mesa','mir mesa','mira msea','miramesa','mra mesa','mria mesa') then 'Mira Mesa'
    when lower(replace(neighbourhood,'  ',' ')) in ('north park','northpark','nroth park') then 'North Park'
    when lower(replace(neighbourhood,'  ',' ')) in ('pacific beach','pacfic beach','pacifc beach','pacifi beach','pacific bach') then 'Pacific Beach'
    -- Seattle
    when lower(replace(neighbourhood,'  ',' ')) in ('ballard','balalrd','balard') then 'Ballard'
    when lower(replace(neighbourhood,'  ',' ')) in ('beacon hill','beaon hill') then 'Beacon Hill'
    when lower(replace(neighbourhood,'  ',' ')) in ('capitol hill','capiotl hill','capitlo hill','capitol hll','capitol ill') then 'Capitol Hill'
    when lower(replace(neighbourhood,'  ',' ')) in ('fremont','fermont','fremnot','frmeont') then 'Fremont'
    when lower(replace(neighbourhood,'  ',' ')) in ('queen anne') then 'Queen Anne'
    when lower(replace(neighbourhood,'  ',' ')) in ('west seattle','west seatle','wst seattle') then 'West Seattle'
    -- Tampa
    when lower(replace(neighbourhood,'  ',' ')) in ('brandon','brndon') then 'Brandon'
    when lower(replace(neighbourhood,'  ',' ')) in ('carrollwood','carrollood','carrolwlood') then 'Carrollwood'
    when lower(replace(neighbourhood,'  ',' ')) in ('channelside') then 'Channelside'
    when lower(replace(neighbourhood,'  ',' ')) in ('seminole heights','seinole heights','seminloe heights') then 'Seminole Heights'
    when lower(replace(neighbourhood,'  ',' ')) in ('south tampa','south atmpa','south tapma') then 'South Tampa'
    when lower(replace(neighbourhood,'  ',' ')) in ('ybor city','ybo city','ybor cty','yborcity','yobr city') then 'Ybor City'
    else neighbourhood end;

SELECT DISTINCT neighbourhood FROM harborview_property_sales WHERE city = 'Austin' ORDER BY neighbourhood;
SELECT DISTINCT city, neighbourhood FROM harborview_property_sales ORDER BY city, neighbourhood;
commit;
select distinct binary neighbourhood from harborview_property_sales order by binary neighbourhood; -- 36 values + 1 blank for each
-- it shows that each city should have exactly 6 neighbourhoods from the data

-- counting the no. of neighbourhood without the blanks
select city, count(distinct neighbourhood) as neighbourhoods from harborview_property_sales
where neighbourhood <> '' group by city; -- 6 for every city



-- 4.5 AGENT NAME
select count(*) from harborview_property_sales where agent_name like '%  %'; -- 18

SELECT DISTINCT agent_name FROM harborview_property_sales;
start transaction;
update harborview_property_sales
set agent_name = case
    when lower(replace(agent_name,'  ',' ')) in ('maria lopez','maira lopez','mara lopez','maria loepz','maria loez','maria lpez','mraia lopez') then 'Maria Lopez'
    when lower(replace(agent_name,'  ',' ')) in ('elena petrova','eena petrova','elen petrova','elena eptrova','elena perova','elena pertova','elenapetrova') then 'Elena Petrova'
    when lower(replace(agent_name,'  ',' ')) in ('daniel kim','dainel kim','daneil kim','daniel ikm','daniel im','danil kim') then 'Daniel Kim'
    when lower(replace(agent_name,'  ',' ')) in ('olivia bennett','olivai bennett','olivia benntt','olivia bnenett','olivia ennett','oliviabennett','olvia bennett') then 'Olivia Bennett'
    when lower(replace(agent_name,'  ',' ')) in ('aisha rahman','aihsa rahman','aish rahman','aisha raman','aisha rhaman','aisharahman','asiha rahman') then 'Aisha Rahman'
    when lower(replace(agent_name,'  ',' ')) in ('james carter','jaems carter','jame carter','james cater','james catrer','james crter','jmaes carter') then 'James Carter'
    when lower(replace(agent_name,'  ',' ')) in ('tyler brooks','tler brooks','tlyer brooks','tyle brooks','tyler boroks','tyler brokos','tyler broks','tyler rbooks','tylerbrooks') then 'Tyler Brooks'
    when lower(replace(agent_name,'  ',' ')) in ('samuel okafor','sameul okafor','samue okafor','samuel kafor','samuel oafor','samul okafor','samule okafor','saumel okafor') then 'Samuel Okafor'
    when lower(replace(agent_name,'  ',' ')) in ('hannah schultz','hannah cshultz','hannah shultz','hannahschultz','hannh schultz') then 'Hannah Schultz'
    when lower(replace(agent_name,'  ',' ')) in ('lucas moreau','lucas moerau','lucas moraeu','lucs moreau') then 'Lucas Moreau'
    when lower(replace(agent_name,'  ',' ')) in ('grace tanaka','gace tanaka','grace atnaka','grace tanka','grce tanaka') then 'Grace Tanaka'
    when lower(replace(agent_name,'  ',' ')) in ('marcus reed','macus reed','marcs reed','marcu reed','marcus ered','mrcus reed') then 'Marcus Reed'
    when lower(replace(agent_name,'  ',' ')) in ('priya nair','piya nair','priy nair','priya niar','priya nir','pryia nair') then 'Priya Nair'
    when lower(replace(agent_name,'  ',' ')) in ('victor alvarez','victor alvrez','vitor alvarez') then 'Victor Alvarez'
    when lower(replace(agent_name,'  ',' ')) in ('ethan walsh','ehan walsh','ethan alsh','ethan awlsh','ethan waslh') then 'Ethan Walsh'
    else agent_name end;
    
    SELECT DISTINCT agent_name FROM harborview_property_sales ORDER BY agent_name; -- 15 values + 1 blank
    rollback;
commit;
select distinct binary agent_name from harborview_property_sales order by binary agent_name; -- 15 values + 1 blank
select agent_name, count(*) as freq from harborview_property_sales group by agent_name order by freq desc;
-- Maria Lopez 478 (highest), Ethan Walsh 204 ( which is the lowest of the 15 agents), blank 198

-- BLANK CATEGORY VALUES -> 'Not Specified'
/* Note: we cannot delete rows because the sale still happened and counts toward sales volume.
se we label it as 'Not Specified'. */

start transaction;
update harborview_property_sales set neighbourhood='Not Specified' where neighbourhood='';
update harborview_property_sales set listing_source='Not Specified' where listing_source='';
update harborview_property_sales set agent_name='Not Specified' where agent_name='';
commit;
select count(*) from harborview_property_sales where neighbourhood='Not Specified'; -- 291
select count(*) from harborview_property_sales where listing_source='Not Specified'; -- 274
select count(*) from harborview_property_sales where agent_name='Not Specified'; -- 198

-- Distinct values now
select distinct city from harborview_property_sales; -- 6
select distinct neighbourhood from harborview_property_sales; -- 37 (36 + Unknown)
select distinct property_type from harborview_property_sales; -- 3
select distinct listing_source from harborview_property_sales; -- 9 (8 + Unknown)
select distinct agent_name from harborview_property_sales; -- 16 (15 + Unknown)

-- checking for blanks again
Select property_id from harborview_property_sales where property_id in ('', ' ', null); -- no blanks
Select `city` from harborview_property_sales where `city` in ('', ' ', null); -- no blanks
Select `neighbourhood` from harborview_property_sales where `neighbourhood` in ('', ' ', null); -- no blanks
Select property_type from harborview_property_sales where property_type in ('', ' ', null); -- no blanks
Select `bedrooms` from harborview_property_sales where `bedrooms`in ('', ' ', null); -- 184 blanks
Select listing_source from harborview_property_sales where listing_source in ('', ' ', null); -- no blanks
Select agent_name from harborview_property_sales where agent_name in ('', ' ', null); -- no blanks
Select listing_date from harborview_property_sales where listing_date in ('', ' ', null); -- no blanks
Select sale_date from harborview_property_sales where sale_date in ('', ' ', null); -- no blanks
Select listing_price from harborview_property_sales where listing_price in ('', ' ', null); -- 209 blanks
Select sale_price from harborview_property_sales where sale_price in ('', ' ', null); -- 137 blanks
Select days_on_market from harborview_property_sales where days_on_market in ('', ' ', null); -- 266 blanks


-- checking sql settings
SELECT @@sql_mode;

select property_id, listing_date, sale_date, days_on_market from harborview_property_sales;
-- drop table if exists date_work;

create table date_work as
select property_id, listing_date, sale_date, days_on_market,

/*What does UNSIGNED mean?
It converts the value into an integer that cannot be negative.
We use it because days and months are positive numbers.
Why did we use CAST()?
Because we wanted to compare the extracted date components numerically.

Rule 1: If the first number is greater than 12, it must represent the day.
Rule 2: If the second number is greater than 12, it must represent the day.
Rule 3: If both numbers are 12 or less, the format is ambiguous.
For example:
05/07/2023
*/

  case when cast(substring_index(listing_date,'/',1) as unsigned) > 12
         or cast(substring_index(sale_date,'/',1) as unsigned) > 12 then 'DMY'
       when cast(substring_index(substring_index(listing_date,'/',2),'/',-1) as unsigned) > 12
         or cast(substring_index(substring_index(sale_date,'/',2),'/',-1) as unsigned) > 12 then 'MDY'
       else 'Ambiguous' end as date_fmt,

  -- day/month reading for listing_date: skipped only when the row is certainly MM/DD
  case when not (cast(substring_index(substring_index(listing_date,'/',2),'/',-1) as unsigned) > 12
              or cast(substring_index(substring_index(sale_date,'/',2),'/',-1) as unsigned) > 12)
       then str_to_date(listing_date,'%d/%m/%Y') end as l_dmy,

  -- month/day reading for listing_date: skipped only when the row is certainly DD/MM
  case when not (cast(substring_index(listing_date,'/',1) as unsigned) > 12
              or cast(substring_index(sale_date,'/',1) as unsigned) > 12)
       then str_to_date(listing_date,'%m/%d/%Y') end as l_mdy,

  -- day/month reading for sale_date: skipped only when the row is certainly MM/DD
  case when not (cast(substring_index(substring_index(listing_date,'/',2),'/',-1) as unsigned) > 12
              or cast(substring_index(substring_index(sale_date,'/',2),'/',-1) as unsigned) > 12)
       then str_to_date(sale_date,'%d/%m/%Y') end as s_dmy,

  -- month/day reading for sale_date: skipped only when the row is certainly DD/MM
  case when not (cast(substring_index(listing_date,'/',1) as unsigned) > 12
              or cast(substring_index(sale_date,'/',1) as unsigned) > 12)
       then str_to_date(sale_date,'%m/%d/%Y') end as s_mdy

from harborview_property_sales;

select * from date_work;

select date_fmt, count(*) as freq from date_work group by date_fmt; -- DMY 3649, MDY 661, Ambiguous 690

/*l_known	Stores the listing dates whose formats are already certain.
dmy_ok	Checks whether the DMY interpretation passes validation.
mdy_ok	Checks whether the MDY interpretation passes validation.
final_format	Stores the final selected date format.
flagged	Identifies records whose formats could not be conclusively verified*/ 
 -- listing date of every row whose format is certain
alter table date_work add column l_known date, add column dmy_ok int, add column mdy_ok int,
  add column final_format text, add column flagged int;
  
-- nearest certain listing date before and after each ambiguous row
create table date_bounds as
select a.property_id,
  (select max(k.l_known) from date_work k where k.property_id < a.property_id) as prev_known,
  (select min(k.l_known) from date_work k where k.property_id > a.property_id) as next_known
from date_work a where a.date_fmt='Ambiguous';
select count(*) from date_bounds; -- 690
  
start transaction;
update date_work
set l_known = case when date_fmt='DMY' then l_dmy when date_fmt='MDY' then l_mdy end;

-- checking the update
select date_fmt, count(*) as total_records, count(l_known) as populated_dates from date_work group by date_fmt;

-- nearest certain listing date before and after each ambiguous row
create table date_bounds as
select a.property_id,
  (select max(k.l_known) from date_work k where k.property_id < a.property_id) as prev_known,
  (select min(k.l_known) from date_work k where k.property_id > a.property_id) as next_known
from date_work a where a.date_fmt='Ambiguous';

select count(*) from date_bounds; -- 690

-- test each reading (1 = fits all the evidence, 0 = does not)
start transaction;
update date_work w join date_bounds b on b.property_id = w.property_id
set w.dmy_ok = (w.l_dmy is not null and w.s_dmy is not null and w.s_dmy >= w.l_dmy
                and (w.days_on_market='' or datediff(w.s_dmy,w.l_dmy) = cast(w.days_on_market as unsigned))
                and w.l_dmy >= ifnull(b.prev_known,'1900-01-01') and w.l_dmy <= ifnull(b.next_known,'2999-12-31')),
    w.mdy_ok = (w.l_mdy is not null and w.s_mdy is not null and w.s_mdy >= w.l_mdy
                and (w.days_on_market='' or datediff(w.s_mdy,w.l_mdy) = cast(w.days_on_market as unsigned))
                and w.l_mdy >= ifnull(b.prev_known,'1900-01-01') and w.l_mdy <= ifnull(b.next_known,'2999-12-31'));

select dmy_ok, mdy_ok, count(*) as freq from date_work where date_fmt='Ambiguous' group by dmy_ok, mdy_ok;
-- 1,0 = 686 rows (only DD/MM fits); 1,1 = 4 rows (both readings fit); no row fits MM/DD only.
-- The 4 'both' rows: 1 gives the same dates either way (HV-101253), 3 give different dates (flagged below).

-- verifying the four records
select property_id, listing_date, sale_date, days_on_market,
l_dmy, l_mdy, s_dmy, s_mdy,
dmy_ok, mdy_ok from date_work where date_fmt = 'Ambiguous' and dmy_ok = 1 and mdy_ok = 1 order by property_id;


-- final format for every row
start transaction;
update date_work
set final_format = case
      when date_fmt <> 'Ambiguous' then date_fmt
      when dmy_ok=1 and mdy_ok=0 then 'DMY'
      when mdy_ok=1 and dmy_ok=0 then 'MDY'
      when dmy_ok=1 and mdy_ok=1 and l_dmy=l_mdy and s_dmy=s_mdy then 'DMY'  -- same date either way, no risk
      else 'DMY' end,                                                         -- cannot be settled, see flag
    flagged = case
      when date_fmt <> 'Ambiguous' then 0
      when (dmy_ok=1 and mdy_ok=0) or (mdy_ok=1 and dmy_ok=0) then 0
      when dmy_ok=1 and mdy_ok=1 and l_dmy=l_mdy and s_dmy=s_mdy then 0
      else 1 end;
      
-- -- Check the distribution of records by their assigned date format
-- and flag status to confirm that all 5,000 records were processed correctly.
select final_format, flagged, count(*) as freq from date_work group by final_format, flagged;

-- Identify records whose date formats were ambiguous during validation.
select property_id, listing_date, sale_date, final_format, flagged from date_work where flagged = 1;
 commit;


-- the rows the data cannot settle
select property_id, listing_date, sale_date, days_on_market from date_work where flagged=1; -- 3 rows: HV-103478, HV-103481, HV-104381
-- We use DMY for these (about 85% of rows are DMY) and flag them so they can be excluded if needed.

-- Add the clean DATE columns and copy the result into the main table
alter table harborview_property_sales
add column listing_dt date after listing_date,
add column sale_dt date after sale_date,
add column date_flag text;

start transaction;
update harborview_property_sales p join date_work w on w.property_id = p.property_id
set p.listing_dt = case when w.final_format='MDY' then w.l_mdy else w.l_dmy end,
    p.sale_dt    = case when w.final_format='MDY' then w.s_mdy else w.s_dmy end,
    p.date_flag  = case when w.flagged=1 then 'Assumed DD/MM - could not be verified' end;
    
-- Checking the number of populated and missing converted dates.
select count(*) as total_records,
    count(listing_dt) as populated_listing_dates,
    count(sale_dt) as populated_sale_dates,
    sum(listing_dt is null) as missing_listing_dates,
    sum(sale_dt is null) as missing_sale_dates from harborview_property_sales;

-- Verify that the three inferred date records were converted correctly
-- and that their explanatory flags were retained.
select property_id, listing_date, listing_dt,
       sale_date, sale_dt, date_flag from harborview_property_sales where date_flag is not null;
    
commit;

select * from harborview_property_sales;

-- Display records that have a date flag. --- might be taken away 
select property_id, listing_date, sale_date, date_flag from harborview_property_sales where date_flag is not null;

-- Validation for the converted date 
select count(*) from harborview_property_sales where listing_dt is null or sale_dt is null; -- 0 (Check for missing converted listing and sale dates.)
select min(listing_dt), max(listing_dt) from harborview_property_sales; -- 2022-06-20 to 2024-12-20 (Check the earliest and latest listing dates)
select min(sale_dt), max(sale_dt) from harborview_property_sales; -- 2023-01-02 to 2024-12-31 (Check the earliest and latest sale dates.)
select count(*) from harborview_property_sales where sale_dt < listing_dt; -- 0 (Check for properties with sale dates earlier than their listing dates.)

-- Validation for days_on_market
select count(*) from harborview_property_sales
where days_on_market <> '' and date_flag is null and datediff(sale_dt, listing_dt) <> cast(days_on_market as unsigned); -- 0
-- Count records with inferred date formats.
select count(*) from harborview_property_sales where date_flag is not null; -- 3


-- remove the original text date columns
alter table harborview_property_sales 
drop column listing_date, 
drop column sale_date;

-- Rename the clean DATE columns to the original column names.
alter table harborview_property_sales
  rename column listing_dt to listing_date,
  rename column sale_dt to sale_date;

--  Remove temporary tables created for the date format classification and validation
drop table date_bounds;
drop table date_work;

-- Checking the structure of the table
describe harborview_property_sales;

-- Check the initial number of blank days_on_market values.
select count(*) from harborview_property_sales where days_on_market = ''; -- 266

-- filling the missing value from sale_date and listing_date
start transaction;
update harborview_property_sales
set days_on_market = datediff(sale_date, listing_date)
where days_on_market = '' and date_flag is null;

 -- counting Blanks in days_on_market
select count(*) from harborview_property_sales where days_on_market = ''; -- 3 (the flagged rows)


-- Fill missing values for the three previously flagged records.
update harborview_property_sales set days_on_market = datediff(sale_date, listing_date) 
where days_on_market = '' 
and date_flag is not null;

commit;
select count(*) from harborview_property_sales where days_on_market = ''; -- 0 


-- Numerical Columns(bedrooms, listing_price, sale_price, days_on_market)
-- checking for blanks in numerical columns
Select `bedrooms` from harborview_property_sales where `bedrooms`in ('', ' ', null); -- 184 blanks
Select listing_price from harborview_property_sales where listing_price in ('', ' ', null); -- 209 blanks
Select sale_price from harborview_property_sales where sale_price in ('', ' ', null); -- 137 blanks
Select days_on_market from harborview_property_sales where days_on_market in ('', ' ', null); -- no blanks

-- Replace blank strings with NULL
start transaction;
update harborview_property_sales set bedrooms = null where bedrooms = '';
update harborview_property_sales set listing_price = null where listing_price = '';
update harborview_property_sales set sale_price = null where sale_price = '';
commit;

-- Changing datatypes from text to int
alter table harborview_property_sales
modify column bedrooms int,
modify column listing_price int,
modify column sale_price int,
modify column days_on_market int;

-- droping the date_flag column
alter table harborview_property_sales drop column date_flag;


describe harborview_property_sales;

-- Check the minimum and maximum number of days properties spent on the market.
select min(days_on_market), max(days_on_market) from harborview_property_sales; -- min (4) and max (210)

-- Check for properties with zero bedrooms.
select count(*) from harborview_property_sales where bedrooms = 0; -- 0

-- --Check for Case Variant
select distinct city collate utf8mb4_bin from harborview_property_sales_backup;
-- Checking the minimum and maximum bedrooms and prcies (min & max)
select min(bedrooms), max(bedrooms), min(listing_price), max(listing_price),
       min(sale_price), max(sale_price) from harborview_property_sales; -- min bedrooms (1) and max (5)
       
-- sale price vs listing price
select round(min(sale_price/listing_price),2),
round (max(sale_price/listing_price),2) from harborview_property_sales; -- 0.84 to 1.07
       
       
-- duplicates: same property listed twice under different ids?
select city, neighbourhood, property_type, bedrooms, listing_source, agent_name, listing_date, sale_date,
listing_price, sale_price, count(*) as freq from harborview_property_sales
group by city, neighbourhood, property_type, bedrooms, listing_source, agent_name, listing_date, sale_date, listing_price, sale_price
having count(*) > 1; -- no rows returned

select property_id, count(*) from harborview_property_sales group by property_id having count(*) > 1; -- no rows returned

select count(*) from harborview_property_sales; -- 5000
select * from harborview_property_sales;
select * from harborview_property_sales_backup; -- 5000

select distinct property_id from harborview_property_sales; -- all distinct(5000)
select distinct city from harborview_property_sales; -- 31 distinct values
select distinct neighbourhood from harborview_property_sales; -- 184 distinct value
select distinct property_type from harborview_property_sales; -- 23 distinct value
select distinct bedrooms from harborview_property_sales; -- 6 distinct value
select distinct listing_source from harborview_property_sales; -- 46 distinct value
select distinct agent_name from harborview_property_sales; -- 130 distinct value
select distinct listing_date from harborview_property_sales; -- 1061 distinct value
select distinct sale_date from harborview_property_sales; -- 901 distinct value
select distinct listing_price from harborview_property_sales; -- 553 distinct value
select distinct sale_price from harborview_property_sales; -- 1921 distinct value
select distinct days_on_market from harborview_property_sales; -- 153 distinct value


-- setting property id as the primary key
alter table harborview_property_sales
modify column property_id varchar(20) not null,
add primary key (property_id);

-- Moving 'days_on_market' after 'listing_date'
alter table harborview_property_sales
modify column days_on_market int after listing_date;

-- Changing the bedrooms column from INT to VARCHAR and replacing numerical values from 1, 2,3,4,5 and null
-- To '1 Bedroom', '2  Bedroom', '3  Bedroom', '4  Bedroom', '5  Bedroom' and 'Not specified'

alter table harborview_property_sales
modify column bedrooms varchar(15);

start transaction;
update harborview_property_sales
set bedrooms = case
    when bedrooms = '1' then '1 Bedroom'
    when bedrooms = '2' then '2 Bedrooms'
    when bedrooms = '3' then '3 Bedrooms'
    when bedrooms = '4' then '4 Bedrooms'
    when bedrooms = '5' then '5 Bedrooms'
    when bedrooms is null then 'Not Specified'
    else bedrooms end;
    
-- Validation
select bedrooms, count(*) as freq from harborview_property_sales group by bedrooms order by bedrooms; -- 1 Bedroom 545, 2 Bedrooms 1203, 3 Bedrooms 1667, 4 Bedrooms 1017, 5 Bedrooms 384, Not Specified 184
commit;

describe harborview_property_sales;

select * from harborview_property_sales;





