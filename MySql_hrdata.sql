create database `HR Data`;
select * from hrdata;

#--------total employees 
select count(employee_name) from hrdata;

#-------total active employees
select count(employmentStatus) from hrdata where employmentStatus = "Active";

#-------avg salary of employees
select avg(salary) from hrdata;

#-------- highiest sal 
select max(salary) from hrdata;

#-------- department wise salary
select sum(salary) , department from hrdata group by department;

#--------- show me the count of employees appointed by each recruitements source  
select count(recruitmentSource),recruitmentsource from hrdata group by RecruitmentSource;


#----------find the count according to diffrent reces 
select count(GenderID) ,RaceDesc from hrdata group by RaceDesc;

#------performance score wide empId count
select count(empid),department ,PerformanceScore from hrdata group by department, PerformanceScore;


#-----count of employees marretial status 
select count(empid), maritalDesc from hrdata group by MaritalDesc;

#-------department wise special project count
select count(SpecialProjectsCount) , department from hrdata group by Department;

select distinct(department) from hrdata;

#--------count of male and female employees
select * from hrdata;
select sex, count(empid) as total_count from hrdata group by sex;

select Employee_Name, Absences from hrdata group by Absences , Employee_Name  limit 5;


#-----state the term resoans of employees
select count(empid),TermReason as employees from hrdata group by termReason;
