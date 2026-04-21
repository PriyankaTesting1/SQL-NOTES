/* ============================================================================== 
   SQL String Functions
-------------------------------------------------------------------------------
   This document provides an overview of SQL string functions, which allow 
   manipulation, transformation, and extraction of text data efficiently.

   Table of Contents:
     1. Manipulations
        - CONCAT
        - LOWER
        - UPPER
	- TRIM
	- REPLACE
     2. Calculation
        - LEN
     3. Substring Extraction
        - LEFT
        - RIGHT
        - SUBSTRING
=================================================================================
*/


--======================================================================================
--------------------------------------------------------------------------------------------------------
																	--ROW LEVEL FUNCTIONS
--------------------------------------------------------------------------------------------------------
--ROW-LEVEL FUNCTIONS (SQL MEIN) WO FUNCTIONS HOTE HAIN JO HAR ROW PAR INDIVIDUALLY APPLY HOTE HAIN. MATLAB TABLE KI HAR ROW KA DATA ALAG-ALAG PROCESS HOTA HAI AUR HAR ROW KE LIYE RESULT AATA HAI.

--1.STRING FUNCTION
--2.NUMBER FUNCTION
--3.DATE AND TIME FUNCTION
--4.NULL FUNCTION
--5.CASE FUNCTION
--======================================================================================


-----------------------------------------------------------------------
--STRING FUNCTIONS
--1.CONCAT STRING FUNCTIONS
-----------------------------------------------------------------------
use MyDatabase

select * from customers

--select 
--first_name, 
--country,
--concat(first_name, country)
--from customers

--select 
--first_name,
--country,
--concat(first_name, country) as firstname_country
--from customers

--select 
--first_name,
--country,
--concat(first_name, '_', country) as firstname_country
--from customers


-----------------------------------------------------------------------
--2.LOWER AND UPPER STRING FUNCTIONS
-----------------------------------------------------------------------
--select 
--first_name,
--country,
--lower(first_name) as low_name
--from customers

--select 
--first_name,
--country,
--upper(first_name) as upper_name
--from customers


-----------------------------------------------------------------------
--COMBINING ALL THE STRING FUNCTIONS TOGETHER
-----------------------------------------------------------------------
--select 
--first_name,
--country,
--concat(first_name, '_', country) as firstname_country,
--lower(first_name) as lower_name,
--upper(first_name) as upper_name
--from customers


---------------------------------------------------------------------------------------------------------
--3.TRIM STRING FUNCTION
--GETTING THOSE NAMES WHERE THERE ARE UNWANTED SPACES LEADING OR TRAILING
---------------------------------------------------------------------------------------------------------
--select 
--first_name
--from customers
--where first_name != Trim(first_name)


--------------------------------------------------------------------------------------------------------------
--LEN FUNCTION + TRIM
--1. WE CAN CLEARLY SEE THAT THE THE NUMBER OF CHARACTERS IN JOHN IS 4 BUT STILL WE CAN SEE LENGTH IS 5
--2. WE DONT HAVE TO GIVE "AS" FOR ALIAS AGAIN AND AGAIN HERE IT CAN DETECT THE COLUMN NAME WITHOUT THE AS
--------------------------------------------------------------------------------------------------------------
--select 
--first_name,
--len (first_name) string_length,
--len(trim(first_name)) after_trim_length,
--len(first_name) - len(trim(first_name)) as flag
--from customers
--where len(first_name) != len(trim(first_name))


------------------------------------------------------------------------------------------------------
--4.REPLACE STRING FUNCTION
--(VALUE, OLD_VALUE, REPLACEMENT)
------------------------------------------------------------------------------------------------------
--select 
--'123-456-789' as phone_no,
--replace('123-456-789', '-', '') as clear_phone_no


------------------------------------------------------------------------------------------------------
--REPLACE CAN BE USED TO CHANGE THE NAMES OF THE FILES, THEIR EXTENSIONS
------------------------------------------------------------------------------------------------------
--select
--'report.txt' as old_file_name,
--replace('report.txt', 'txt', 'csv') as new_file_name


------------------------------------------------------------------------------------------------------
--5.LEN STRING FUNCTIONS (CALCULATION)
------------------------------------------------------------------------------------------------------
--select 
--first_name,
--len(first_name) as name_length
--from customers


------------------------------------------------------------------------------------------------------
--6.LEFT AND RIGHT STRING FUNCTION (STRING EXTRACTION)
--LEFT ======> EXTRACT SPECIFIC NUMBER OF CHARACTERS FROM START
--RIGHT =====> EXTRACT SPECIFIC NUMBER OF CHARACTES FROM END
------------------------------------------------------------------------------------------------------
--select 
--first_name,
--left(trim(first_name), 2) as first_2_char
--from customers

--select 
--first_name,
--right(trim(first_name),2) as last_2_char
--from customers

--select 
--first_name,
--left(trim(first_name),2) as first_2_char,
--right(trim(first_name),2) as last_2_char
--from customers


------------------------------------------------------------------------------------------------------
--SUBSTRING STRING FUNCTION
--SUBSTRING (VALUE, START_POSITION, LENGTH)
--IT EXTRACTS THE PART OF STRING AT A SPECIFIED POSITION


-- # 1. TRIM(first_name)
--				Ye starting aur ending spaces hata deta hai
-- # 2. START_POSITION = 3 → 3rd character se start karo
-- # 3. LENGTH = 3 → total 3 characters uthao
------------------------------------------------------------------------------------------------------
select 
first_name,
substring(trim(first_name), 2, len(first_name)) as remove_first_char
from customers

select 
first_name,
substring(trim(first_name), 3, 3 ) as manual_length_sub_name
from customers