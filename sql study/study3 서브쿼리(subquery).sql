use testdb;

# 서브쿼리 (subquery) 
-- 여러번 select작업을 치환해서 하나로 만들어줌
select sal
from emp
where ename = 'SMITH';

select empno, ename, sal
from emp
where sal >800;

-- 위작업을 하나로
select empno, ename, sal
       from emp         -- <<== 메인쿼리
        where sal > (select sal
					from emp                    -- <<== 서브쿼리
					where ename = 'SMITH')
                    order by sal;
	-- 반드시 () 괄호필수
    
 -- 실습 ㄱㄱ
 -- emp테이블에서 사원번호가 7521 의 업무와 동일하고 급여가 7934보다 많은 사원의 정보(사원번호,이름,job,hiredate,sal)출력해보자
 select deptno, ename, job, hiredate, sal
 from emp 
 where job = (select job
			from emp
            where empno = '7521')
            and (select sal
				from emp
                where empno = '7934');
                
-- ex2.  emp테이블에서 급여의 평균보다 적은 급여를 받는 사원 정보 출력(사원번호,이름,job,hiredate,sal)
select empno, ename, job, hiredate, sal
from emp
where sal < (select avg(sal)
				from emp);
                
			
-- ex3.  emp테이블에서 20번 부서의 최소급여보다 많은 모든 부서를 출력? (부서명, 최소급여)
select deptno, min(sal)
from emp 
group by deptno
having min(sal) > (select min(sal)
				  from emp
                  where deptno = 20);
			
 -- ex4. emp테이블에서 업무별로 최소급여를 받는 사원정보 출력(사원번호,이름,job,hiredate,sal)
 select min(sal)
from emp          --  <== 최소급여먼저 구해봄
group by job;
 
select empno,ename,job,hiredate,sal
from emp
where sal in (select min(sal)
			from emp
			group by job);
 
 
  -- ex5. job이 manager인 사원의 최소급여보다 적은 급여를 받는 사원정보 구하기
select empno, ename, job, hiredate, sal
from emp
where sal < (select min(sal)
			from emp
            where job = 'manager');
            
select empno, ename, job, hiredate, sal
from emp
where sal < ALL (select sal
			from emp
            where job = 'manager');            
         
		   
 -- ex6. job이 manager인 사원의 최소급여보다 많은 급여를 받는 사원정보 구하기
select empno, ename, job, hiredate, sal
from emp
where sal > (select min(sal)
			from emp
            where job = 'manager');  
 
 -- ex7. job이 manager인 사원의 최대급여보다 적은 급여를 받는 사원정보 구하기
select empno, ename, job, hiredate, sal
from emp
where sal <  (select max(sal)
			from emp
            where job = 'manager');               
            
-- ex8.job이 manager인 사원의 최대급여보다 많은 급여를 받는 사원정보 구하기
select empno, ename, job, hiredate, sal
from emp
where sal > ALL (select sal
			from emp
            where job = 'manager');

      