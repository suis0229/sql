use workshop;
select *
from tb_department;    

-- 1번
select DEPARTMENT_NAME as "학과 명", CATEGORY as 계열
from tb_department;             

-- 2번
select concat(department_name ,'의 정원은', CAPACITY, ' 명입니다.') AS "학과별 정원"
from tb_department;

-- 3번
select DEPARTMENT_no
FROM tb_department
where department_name IN ("국어국문학과"); -- 학과코드 조회
select student_name  -- 학생찾기
from tb_student
where department_no = '001'
 and absence_yn = 'Y'
 and student_ssn like '_______2%';




-- 4번
select student_name
from tb_student
where student_no in ('A513079', 'A513091', 'A513110', 'A513119', 'A513090');

-- 5번
select department_name, category
from tb_department
where capacity >='20' and capacity<='30'; 

-- 6번
select professor_name
from tb_professor
where department_no is null;

-- 7번
select student_name
from tb_student
where department_no is null;

-- 8번
select class_name
from tb_class
where class_no in ('C0405500', 'C0409000', 'C3745400', 'C0432500', 'C3051900', 'C3221500');

-- 9번
select distinct category
from tb_department;

-- 10번
select student_no, student_name, student_ssn
from tb_student
where student_address like '%전주시%'
	  and absence_yn = 'N'
      and student_no like 'A2%';





