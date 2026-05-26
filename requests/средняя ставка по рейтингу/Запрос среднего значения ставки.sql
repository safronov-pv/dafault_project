select loan_grade, person_income, loan_int_rate, row_number() over(partition by loan_grade order by person_income) as rank, 
NTILE(4) OVER (PARTITION BY loan_grade ORDER BY person_income) AS income_grade
FROM credit_risk
ORDER BY loan_grade, income_grade