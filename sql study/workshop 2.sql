use workshop;
-- 1번
select student_no as "학번" ,student_name as "이름", ENTRANCE_DATE as "입학년도"
from tb_student
where DEPARTMENT_NO = '002'
	order by ENTRANCE_DATE;
    
-- 2번
select professor_name, professor_ssn
from tb_professor
where not char_length(professor_name) = '3';

-- 3번
SELECT professor_name as "교수이름",
YEAR(NOW()) - (1900 + SUBSTR(professor_ssn,1,2)) AS 나이
FROM tb_professor;

-- 4번
SELECT substring(professor_name, 2) as "이름"
from tb_professor;

-- 5번
select student_no, student_name
from tb_student
where YEAR(entrance_date) - (1900 + SUBSTR(student_ssn,1,2)) > '19';

-- 6번
select dayname('2020.12.25');

-- 7번
select STUDENT_NO, STUDENT_NAME
from tb_student
where ENTRANCE_DATE < '2000-01-01';

-- 8번
select round(avg(point), 1) as '평점'
from tb_grade
where STUDENT_NO = 'A517178';

-- 9번
select department_no as '학과번호', 
	count(department_no)
from tb_student
group by DEPARTMENT_NO;