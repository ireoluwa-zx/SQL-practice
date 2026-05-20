CREATE database Employees_Management;

use Employees_Management;


CREATE TABLE DEPARTMENT (
Num_S INT primary KEY,
Label varchar(225),
Manager_name varchar(225)
);

CREATE TABLE EMPLOYEE (
Num_E INT PRIMARY KEY,
Name VARCHAR(225), 
Position VARCHAR(225), 
Salary DECIMAL, 
Department_Num_S INT,
FOREIGN KEY (Department_Num_S) REFERENCES DEPARTMENT(Num_S)
);

CREATE TABLE PROJECT (
Num_P INT PRIMARY KEY,
Title varchar(225),
Start_date date,
End_date date,
Department_Num_S INT,
FOREIGN KEY (Department_Num_S) REFERENCES DEPARTMENT(Num_S)
);

CREATE TABLE EMPLOYEE_PROJECT (
Employee_Num_E INT ,
Project_Num_P INT,
Role varchar(225),
FOREIGN KEY (Employee_Num_E) REFERENCES EMPLOYEE(Num_E),
FOREIGN KEY (Project_Num_P) REFERENCES PROJECT(Num_P)
);






