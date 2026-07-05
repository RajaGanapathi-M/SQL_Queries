/* Hospital Patient Analytics – 50 KPI Questions
Section A: Patient Demographics KPIs*/
select * 
from patientrecords;

-- Q1. How many patients are registered in the hospital?
select count(PatientID)
from patientrecords;

-- Q2. What is the average age of patients?
select  avg(Age)
from patientrecords;

-- Q3. Who is the youngest patient?
select PatientName,Age from patientrecords
where age = (select min(Age)
	from patientrecords);
    
-- Q4. Who is the oldest patient?
select PatientName,Age from patientrecords
where age = (select max(Age)
	from patientrecords);
    
-- Q5. How many male and female patients are there?
select Gender, count(Gender) as counts
from patientrecords
group by Gender;

-- Q6. What percentage of patients are male?
select distinct(Gender),
    (select sum(Gender = "Male") * 100 / count(*)
from patientrecords)
from patientrecords
where Gender = "Male";

-- Q7. What percentage of patients are female?
select distinct(Gender),
    (select sum(Gender = "Female") * 100 / count(*)
from patientrecords)
from patientrecords
where Gender = "Female";

-- Q8. Which city contributes the highest number of patients?
select City, count(*) as Total_Patients
from patientrecords
group by City
order by Total_Patients desc
limit 1;

-- Q9. Which city contributes the lowest number of patients?
select City, count(*)
from patientrecords
group by City
order by count(*)
limit 1;

-- Q10. What is the average patient age by city?
select City, avg(Age)
from patientrecords
group by City;

-- Section B: Disease Analytics KPIs

-- Q11. Which disease has the highest number of patients?
select Disease, count(*)
from patientrecords
group by Disease
order by count(*)
desc limit 1;

-- Q12. Which disease has the lowest number of patients?
select Disease, count(*) 
from patientrecords
group by Disease
order by count(*)
limit 1;

-- Q13. How many patients are diagnosed with Heart Disease?
select Disease, count(*)
from patientrecords
where Disease = "Heart Disease";

-- Q14. How many patients are diagnosed with Diabetes?
select Disease, count(*)
from patientrecords
where Disease = "Diabetes";

-- Q15. What percentage of patients have Hypertension?
select (count(*) * 100) / (select count(*) from patientrecords)
from patientrecords
where Disease = "Hypertension";

-- Q16. What is the average age of patients by disease?
select Disease, avg(Age)
from patientrecords
group by Disease;

-- Q17. Which disease affects the oldest patients on average?
select Disease, avg(Age)
from patientrecords
group by Disease
order by avg(Age) desc
limit 1;

-- Q18. Which disease affects the youngest patients on average?
select Disease, avg(Age)
from patientrecords
group by Disease
order by avg(Age)
limit 1;

-- Q19. What is the disease distribution across cities?
select City, Disease, count(*)
from patientrecords
group by City, Disease
order by count(*);

-- Q20. Which city has the highest number of Heart Disease patients?
select city, count(*)
from patientrecords
where Disease = "Heart Disease"
group by City
order by count(*) 
desc limit 1;

-- Section C: Financial KPIs

-- Q21. What is the total treatment revenue generated?
select sum(TreatmentCost)
from patientrecords;

-- Q22. What is the average treatment cost?
select avg(TreatmentCost)
from patientrecords;

-- Q23. What is the maximum treatment cost?
select max(TreatmentCost)
from patientrecords;

-- Q24. What is the minimum treatment cost?
select min(TreatmentCost)
from patientrecords;

-- Q25. Which disease generates the highest revenue?
select Disease, sum(TreatmentCost)
from patientrecords
group by Disease
order by sum(TreatmentCost)
desc limit 1;

-- Q26. Which disease generates the lowest revenue?
select Disease, sum(TreatmentCost)
from patientrecords
group by Disease
order by sum(TreatmentCost)
limit 1;

-- Q27. What is the average treatment cost by disease?
select Disease, avg(TreatmentCost)
from patientrecords
group by Disease;

-- Q28. Which patient incurred the highest treatment cost?
select PatientName, TreatmentCost
from patientrecords
order by TreatmentCost
desc limit 1;

-- Q29. Which city generates the highest treatment revenue?
select City, sum(TreatmentCost)
from patientrecords
group by City
order by sum(TreatmentCost)
desc limit 1;

-- Q30. How many patients have treatment costs above the average cost?
select count(*)
from patientrecords
where TreatmentCost > (
				select avg(TreatmentCost)
				from  patientrecords);

select avg(TreatmentCost) from  patientrecords;

-- Section D: Hospital Stay KPIs

-- Q31. What is the average hospital stay duration?
select avg(datediff(DischargeDate,AdmissionDate))
from patientrecords;

-- Q32. What is the maximum hospital stay duration?
select max(datediff(DischargeDate,AdmissionDate))
from patientrecords;

-- Q33. What is the minimum hospital stay duration?
select min(datediff(DischargeDate,AdmissionDate))
from patientrecords;

-- Q34. Which patient stayed the longest?
 select PatientName, datediff(DischargeDate,AdmissionDate)
 from patientrecords
 where datediff(DischargeDate,AdmissionDate) = 
		(select max(datediff(DischargeDate,AdmissionDate))
        from patientrecords);

-- Q35. Which disease has the longest average stay?
 select Disease, avg(datediff(DischargeDate,AdmissionDate)) Longstay
 from patientrecords
 group by Disease
 order by Longstay
 desc limit 1;

-- Q36. Which disease has the shortest average stay?
 select Disease, avg(datediff(DischargeDate,AdmissionDate)) Short_stay
 from patientrecords
 group by Disease
 order by Short_stay
 limit 1;

-- Q37. What is the average stay duration by city?
 select City, avg(datediff(DischargeDate,AdmissionDate)) Avg_stay
 from patientrecords
 group by City
 order by Avg_stay;

-- Q38. How many patients stayed more than 10 days?
 select PatientName, datediff(DischargeDate,AdmissionDate)
 from patientrecords
 where datediff(DischargeDate,AdmissionDate) > 10;

-- Q39. How many patients stayed less than 5 days?
 select PatientName, datediff(DischargeDate,AdmissionDate)
 from patientrecords
 where datediff(DischargeDate,AdmissionDate) < 5;

-- Q40. What percentage of patients stayed more than the average duration?
select count(*), avg(datediff(DischargeDate,AdmissionDate)) * 100/count(*)
 from patientrecords
 where datediff(DischargeDate,AdmissionDate) >
		(select avg(datediff(DischargeDate,AdmissionDate))
        from patientrecords);

-- Section E: Health Analytics KPIs

-- Q41. What is the average Blood Pressure of all patients?
select avg(BloodPressure)
from patientrecords;

-- Q42. What is the average Cholesterol level?
select avg(Cholesterol)
from patientrecords;

-- Q43. What is the average BMI?
select avg(BMI)
from patientrecords;

-- Q44. How many patients have Blood Pressure above 140?
select count(*)
from patientrecords
where BloodPressure > 140;

-- Q45. How many patients have Cholesterol above 240?
select count(Cholesterol)
from patientrecords
where Cholesterol > 240;

-- Q46. How many patients have BMI greater than 30?
select count(*)
from patientrecords
where BMI > 30;

-- Q47. Which disease has the highest average Blood Pressure?
select Disease, avg(BloodPressure)
from patientrecords
group by Disease
order by avg(BloodPressure)
desc limit 1;

-- Q48. Which disease has the highest average Cholesterol?
select Disease, avg(Cholesterol)
from patientrecords
group by Disease
order by avg(Cholesterol)
desc limit 1;

-- Q49. Which disease has the highest average BMI?
select Disease, avg(BMI)
from patientrecords
group by Disease
order by avg(BMI)
desc limit 1;

-- Q50. How many smokers and non-smokers are there?
select SmokingStatus,count(*)
from patientrecords
group by SmokingStatus
order by count(*);