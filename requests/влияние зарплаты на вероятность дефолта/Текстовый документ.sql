with tt as (select loan_grade, person_income, loan_int_rate, loan_status,
row_number() over(partition by loan_grade order by person_income) as rank, 
NTILE(4) OVER (PARTITION BY loan_grade ORDER BY person_income) AS income_grade
FROM credit_risk
ORDER BY loan_grade, income_grade)

select loan_grade as "Кредитный рейтинг", income_grade as "Зарплата внутри рейтинга",
round(avg(loan_status),2) as "Вероятность дефолта" from tt 
group by loan_grade, income_grade 