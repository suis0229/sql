use testdb;
#조인 join

# inner join
# cross join       
-- 전체데이터를 보여줌 emp는14개 dept는 4개  14*4 56개의 데이터가나옴 
select *
from emp cross join dept;


# natural join     
-- 컬럼 이름이 같은 것들 자동으로 찾고 그 컬럼 값이 같은 행끼리 JOIN
select *
from emp natural join dept;

select empno, ename, sal, dname, deptno
from emp natural join dept;

-- select절에서 컬럼이 어느테이블에속하는지 표시만 해줄수있음
select emp.empno, emp.ename, emp.sal, dept.dname, dept.deptno
from emp natural join dept;

-- 별칭을 줘서 축약도 가능하다
select e.empno, e.ename, e.sal, d.dname, d.deptno
from emp e natural join dept d;

# where 검색조건
select e.empno, e.ename, e.sal, d.dname, d.deptno
from emp e natural join dept d
where dname = 'SALES';

# using
select ename, sal, deptno, dname
from emp inner join dept using (deptno);
-- natural과 다른점은 using뒤에 내가 원하는 칼럼만 join함
-- inner은 생략 가능하다 / 별칭사용 불가

# on     컬럼명이 달라도 사용가능함
select e.empno, e.ename, e.sal, e.deptno,d.dname, d.deptno
from emp e join dept d on e.deptno = d.deptno ;

select empno, ename, sal, dname, d.deptno
from emp e join dept d on e.deptno = d.deptno ;
-- deptno가 e테이블것인지 d테이블것인지 select에서 정의해줘야함

# non-equi join
select s.grade, sal
from emp e 
join salgrade s on e.sal BETWEEN s.losal and s.hisal;

# 3개 natural join해보기
select e.ename, e.deptno, d.dname, e.sal, s.grade
from emp e join dept d
		  join salgrade s 
		on e.sal between s.losal and s.hisal;
            
# 3개 using
select e.ename, e.deptno, d.dname, e.sal, s.grade
from emp e join dept d using(deptno) 
           join salgrade s;

#3개 on
select e.ename, e.deptno, d.dname, e.sal, s.grade
from emp e join dept d on e.deptno = d.deptno
			join salgrade s on e.sal BETWEEN s.losal AND s.hisal;
            

# outer join
 select *
 from emp right outer join dept using(deptno);
 
select *
from emp e right outer join dept d on e.deptno = d.deptno;

--  신입사원
insert into emp (empno, ename,job,mgr,hiredate,sal,comm,deptno)
values ( 9000, '홍길동', 'SALESMAN', 7499, NOW(), 700, 0, null );
commit; 

select *
from emp e right outer join dept d on e.deptno = d.deptno;


# self join
SELECT e.ename AS 사원, m.ename AS 상사
FROM emp e
JOIN emp m
ON e.mgr = m.empno;