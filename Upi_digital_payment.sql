show tables;
select * from workforce;
select Workers_name, State, salary, bonus from workforce;
select * from workforce
where salary > 10000
order by salary desc;
select * from workforce
where state = 'lagos' and salary > 350000
order by salary desc, bonus;
select * from workforce
where salary >= 100000 and state = 'ibadan';
select * from workforce
where bonus between 25000 and 50000;
select workers_name, state, country, weekday(payment_date) as 'Day of week' 
from workforce
where weekday(payment_date)= 0;
select workers_name,State,country from workforce
where state="ibadan" or state= "lagos";
select * from workforce
where state in ('ibadan','lagos');
select * from workforce
where workers_name like "m%";
select * from workforce
where state !="ibadan";
select Workers_name, state, Country, salary,  
		case 	when salary > 350000 then 'increased made'
				when salary > 250000 then 'increased made'
				when salary > 100000 then 'increased made'
				else 'salary not increased'
				end as 'salary status'
                from workforce;
select state, sum(Salary), avg(Salary)
from workforce
group by state;

select state, avg(salary)
from workforce
group by state
having avg(salary)>=300000;

select role, avg(salary)
from workforce
group by role
having avg(salary)>=300000
order by avg(salary) desc;
select * from workforce
limit 7 offset 3;
