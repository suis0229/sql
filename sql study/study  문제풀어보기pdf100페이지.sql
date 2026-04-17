use testdb;
-- 1번
select empno, ename, deptno, ename
from emp natural join dept
order by ename;  

-- 2번
select empno, ename, sal, deptno, dname
from emp natural join dept
where sal >= 2000
order by sal desc;

-- 3번
select EMPNO, ENAME, JOB, SAL, DEPTNO
from emp natural join dept
where job = 'MANAGER'
and sal >= 2500
order by EMPNO;

-- 4번
select EMPNO, ENAME, SAL, s.GRADE
from emp e 
join salgrade s on e.sal between s.LOSAL and s.HISAL
where s.grade = '4'
order by sal desc;

-- 5번
select enpno, ename, deptno, sal, grade

