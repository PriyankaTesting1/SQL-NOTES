																			
																			--TRIGGERS FOR 22_TRIGGERS file


CREATE TRIGGER trg_AfterInsertEmployees ON Sales.Employees
AFTER INSERT
AS
BEGIN
	Insert into Sales.EmployeeLogs (EmployeeID, LogMessage, LogDate)
	select 
		EmployeeID,	
		'New Employee Added = ' + cast(EmployeeID as VARCHAR),
		GetDate()
	from INSERTED     --Virtual table that holds the copy of the rows that are being inserted into the target table
END

         
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      