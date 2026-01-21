create database madical;
use madical;
select * from doctors;
select first_name,last_name,gender from patients where gender = 'M';		-- 1
---------------------------------------------------------
select first_name,last_name,allergies from patients where allergies is null;		-- 2
---------------------------------------------------------
select first_name from patients where first_name like 'C%'; 		-- 3
---------------------------------------------------------
select first_name,last_name,weight from patients where weight between 100 and 120;		-- 4
---------------------------------------------------------
select * from patients;
select * from province_names;
SET autocommit = 1; -- When AutoCommit is off, you can explicitly control when to commit or rollback changes.
SET SQL_SAFE_UPDATES = 0;
UPDATE patients set allergies = 'NKA' where allergies is null;		-- 5
---------------------------------------------------------
select concat(first_name,' ',last_name) as full_name from patients;		-- 6
---------------------------------------------------------
-- Q-7 joinner -- 
select p.province_id , p.first_name , p.last_name , pn.province_name from patients p inner join province_names pn on p.province_id = pn.province_id;
select * from province_names;
----------------------------------------------------------

select count(birth_date) as total_patients_2010 from patients where year(birth_date) = 2010;   -- 8
-----------------------------------------------------------
select first_name,last_name,height from patients order by height desc;		-- 9
-----------------------------------------------------------
select * from patients where patient_id in (1,45,534,879,1000);		-- 10
----------------------------------------------------------
select count(*) as addmissions from patients;		-- 11
--------------------------------------------------------
select * from admission where admission_date=discharge_date;		-- 12
select * from patients;
--------------------------------------------------------
select * from admission;
select * from admission where patient_id = 579;		-- 13
--------------------------------------------------------
select distinct city, province_id from patients where province_id = 'NS';	-- 14
--------------------------------------------------------
select first_name,last_name,birth_date,height,weight from patients where height >160 and weight >70; 		-- 15
---------------------------------------------------------
select distinct year(birth_date) as unique_birth_year,first_name,last_name from patients order by unique_birth_year asc;		-- 16
-------------------------------------------------------
select first_name from patients group by first_name HAVING COUNT(first_name) = 1; 		-- 17
-------------------------------------------------------
select patient_id,first_name from patients where first_name like 's%s' and length(first_name) >= 6; 		-- 18
------------------------------------------------------
select p.patient_id,p.first_name,p.last_name,a.diagnosis from patients p  join admission a on p.patient_id = a.patient_id where a.diagnosis = 'Dementia'; 		-- 19
-----------------------------------------------------
select first_name from patients order by length(first_name),first_name; 		-- 20
---------------------------------------------------
select sum(case when gender='M' THEN 1 ELSE 0 END) as total_male,sum(case when gender='F' THEN 1 ELSE 0 END) AS total_woman from patients;		-- 21
-------------------------------------------------
select sum(case when gender='M' THEN 1 ELSE 0 END) as total_male,sum(case when gender='F' THEN 1 ELSE 0 END) AS total_woman from patients;		-- 22
--------------------------------------------------
select patient_id, diagnosis from admission group by patient_id,diagnosis having count(*) >1; 		-- 23
-------------------------------------------------
select city,count(*) as total_patients from patients group by city order by total_patients desc , city asc; 		-- 24
------------------------------------------------
select first_name,last_name,'Patient' as role from patients
union
select first_name,last_name,'Doctor' as role from doctors;		-- 25
-----------------------------------------------
select allergies,count(*) as total_allergies from patients where allergies is not null group by allergies order by total_allergies desc; 		-- 26
----------------------------------------------
select  first_name,last_name,birth_date from patients where birth_date = 1970 order by birth_date asc; 		-- 27
----------------------------------------------
select concat(upper(last_name),',',lower(first_name)) from patients order by first_name desc; 		-- 28
select concat(upper(left(first_name,1)),lower(substring(first_name,2))) as first_name from patients; -- practice
----------------------------------------------
select province_id,sum(height) as total_height from patients group by province_id having sum(height) >= 7000; 		-- 29
---------------------------------------------
select last_name,max(weight) - min(weight) as weight_difference from patients where last_name = 'Maroni'; 		-- 30
---------------------------------------------
select day(admission_date) as day_of_month,count(*) as total_admissions from admission group by day(admission_date) order by total_admissions desc;
----------------------------------------
select floor(weight / 10) * 10 as weight_group, count(*) as total_patients from patients group by weight_group order by weight_group desc; 		-- 32
----------------------------------------
select patient_id,weight,height,if(weight / ((height/100)*(height/100)) >= 30,1,0) as isObese from patients; 		-- 33
---------------------------------------
select p.patient_id,p.first_name,p.last_name,d.specialty from admission a join patients p on a.patient_id=p.patient_id join doctors d on a.attending_doctor_id=d.doctor_id where a.diagnosis = 'Epilepsy' AND d.first_name = 'Lisa'; 		-- 34