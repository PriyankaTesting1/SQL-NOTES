/* ============================================================================== 
																	SQL NUMBER FUNCTIONS GUIDE
-------------------------------------------------------------------------------------------------
   THIS DOCUMENT PROVIDES AN OVERVIEW OF SQL NUMBER FUNCTIONS, WHICH ALLOW 
   PERFORMING MATHEMATICAL OPERATIONS AND FORMATTING NUMERICAL VALUES.

   Table of Contents:
     1. Rounding Functions
        - ROUND
     2. Absolute Value Function
        - ABS
=================================================================================
*/

-------------------------------------------------------------------------------------
													--1.ROUND FUNCTION
-- DEMONSTRATE ROUNDING A NUMBER TO DIFFERENT DECIMAL PLACES
-------------------------------------------------------------------------------------
select 
3.516 as Decimal_number,
round(3.516, 2) as round_2,
round(3.516, 1) as round_1,
round(3.516,0) as round_0,
round(3.516,7) as nothing_happen


---------------------------------------------------------
--ABS FUNCTION
-- DEMONSTRATE ABSOLUTE VALUE FUNCTION
---------------------------------------------------------
select 
-10 as number,
abs(-10) as abs_value1,
abs(+10) as abs_value2