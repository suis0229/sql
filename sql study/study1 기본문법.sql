use testdb;  #db선택
select * from dept;   #dept테이블에있는 모든컬럼 불러오기
select*from emp;
select empno,ename,job,hiredate from emp; -- 원하는 순서로 불러오기가능

select empno,ename,sal,sal*1.1, round(sal*1.1)   -- 연산해보기 round는 반올림
from emp;

-- 별칭넣어보자 as사용 as는생략도가능하나 가독성이없음
select empno as 사번, ename as 성명, sal 급여, sal*12 "연 봉", '김대중' from emp; -- 띄어쓰기 사용한 별칭을 하고싶다면 ""으롤 하나로묶기   

-- null값 연산해보기
select empno,ename, sal, comm, (sal*12) + comm as 연봉 ,
				(sal*12) + ifnull(comm,0) as 연봉2    -- ifull(칼럼,기본값) 하면 null이 기본값으로  치환
from emp; #null값에 연산해도 null이나온다

-- distinct 중복제거
select distinct deptno from emp;
select distinct job from emp;

-- 비교연산자   where 조건
select *
from emp
# where sal = 3000
# where sal != 3000;
where ename = 'smith';
select *
from emp
where ename = 'SMITH';   -- mysql에서는 대문자 소문자 상관없이 사용가능하다
select *
from emp
where hiredate > '1980-12-17';   -- 날짜는 무조건 ''  날짜도 크다작다로 이후 이전 비교가능

-- 범위연산자   between and
select *
from emp
where hiredate between '1980-12-17' and '1983-12-17';

select *   
from emp
where sal between 3000 and 5000;

-- 여러개 지정   in() 사용
select *
from emp
where sal IN (3000,5000,800,1000);

-- null값 찾아보기  is null 사용
select *
from emp
where comm is null;   -- null값찾기
# where comm is not null;   null이 아닌값 찾기

-- like 연산자  % 와 _  %는 아무거나 들어와도 된다, _는 1글자취급해줌
select *
from emp
where ename like '%a%';   -- a가 포합된 이름 검색
# where ename like 'a%';   %가 뒤에있어서 a로 시작하는 이름을 검색한다는뜻
# where ename like '%a';   %가 앞에있어서 a로 끝나는 이름을 검색한다는뜻
# where ename like '_a';   _는 1글자취급 2글자고 a로끝나는 이름을 검색한다는 뜻
# where ename like '___a%';   _는 1글자취급 4번째 글자가 a인 이름을 검색한다는 뜻

-- and, or, not 
select *
from emp
where ename = 'smith' or sal > 3000;

select *
from emp
where ename != 'smith';  

select *
from emp
where not ename = 'smith';  -- not은 전체부정 smith가 '아닌것' 을 찾음

-- 정렬  asc = 오름차순, desc = 내림차순   문법 :  order by 컬럼명 asc / desc 
select *
from emp
order by sal asc;  -- 오름차순  ascending

select *
from emp
order by sal desc;   -- 내림차순  descending

select *
from emp
order by hiredate desc;   -- 내림차순

-- 다중정렬도 가능하다
select *
from emp
order by sal asc, deptno;   -- sal기준으로 오름차순으로 정렬한후 중복되는경우 다시 deptno로 정렬

select ename, ename, sal as salary, hiredate
from emp
order by 3 desc, 4 desc;  -- 위에 select에 지정된 순서와같을때 아래와같이 숫자로도 대체가가능

-- 문자함수  
select empno, lower(ename), upper(ename), upper('hello') #소문자로 lower / 대문자로 upper
from emp;

-- 연결  concat()
select empno, concat(ename, sal) from emp;  -- ename과 sal을 연결해서 같이출력  enamesal 로출력
select empno, concat_ws(ename, sal) from emp;  -- enma,sal 로 구분출력됨  ,가붙음
select empno, concat(ename, space(5), sal) from emp; -- 중간에space를 5번누른공백을 넣어줌 

-- 문자채우기        lpad 왼쪽  /  rpad 오른쪽
select empno, lpad(ename, 10, '*') from emp;   -- ename을 10글자로 *라는문자를 왼쪽부터채워서출력 *****ename 이출력됨
select empno, rpad(ename, 10, '*') from emp;

-- 문자추출
select empno, substring(ename, 1,3) from emp;  -- ename의 내용을 1부터3번째 자리까지만출력  smith->smi출력
select empno, substring(ename, 2) from emp; -- 2번째자리부터 출력  mith출력
select empno, substr(ename, -2) from emp;  -- 끝에서부터 2개 출력 th출력

select left('football', 5), right('football', 4); -- left 왼쪽부터 5번자리까지   right오른쪽부터 4번자리까지나옴



-- 문자 크기 length 영어는1byte 한글은3byte
select empno, length(ename), length('이명박') from emp;  -- 5 / 9 로출력됨

-- 문자길이 char_length
select empno, char_length(ename) from emp;  -- 문자의 길이 표현 smith => 5로출력됨

-- 치환 replace(문자, 바꿀문자, 바꿀내용값)
select empno, replace(ename, 'S', '★'),	      -- smith -> ★mith출력됨 
		insert('abcdefg', 3 , 7, 'c') from emp;  -- abcdefg의 3번째자리부터 7번째자리까지 c로바꾸기 abccccc출력  
        
-- 위치찾기
select empno, instr('gohantabetai', 'tabetai') from emp; 
-- gohantabetai에서 tabetai가 몇번째자리부터인지 6출력됨, 없는값이나 못찾는값은 0으로 나옴

-- 공백제거  trim(str)
select ename, ltrim('              hello       '),  -- 왼쪽 공백제거
			  rtrim('      hello      '),
              trim('      hello       ') from emp;		-- 양쪽공백제거
            
-- 특정문자 삭제  trim(both 삭제값 from str) both는 양쪽, leading은 왼쪽에서, training은 오른쪽에서 삭제
SELECT TRIM(LEADING 'x' FROM 'xxxhello');   -- xxx hello에서 xxx를 삭제 hello출력됨

-- 반복출력
select ENAME, REPEAT(ENAME, 3) FROM EMP; -- ENAME값을 3번 반복 SMITHSMITHSMITH 3번나옴

-- 반대출력 REBERSE
select ENAME, reverse('김대중') from emp; -- 거꾸로 중대김 출력

-- 포맷 format 숫자를 “보기 좋게” 문자열로 바꿔주는 함수
select format(12332.123456, 0);  -- 0을 입력시 소수에서 정수로변경출력
select format(12332.123456, 4);  -- 소수점 4번째자리에서 반올림

#수치함수

-- 절대값  abs(x)   x는 숫자
select abs(2), abs(-22);  -- 2랑 22나옴

-- 부호 sign
select sign(-23523);		-- 음수는 -1,  0은 0, 양수는 +1로 표현해줌
select sign(0);
select sign(124135);

-- 반올림 round  round(x,d) d는 자리값 위치표현/ 자리값은 생략가능
select round(1.58), round(1.5894 , 2);  -- 1.58=2가나옴, 2번은소수점2번자리까지 하겠다라는 위치값1.59나옴

-- 절삭(버림)  truncate(x,d)
SELECT truncate(1.223, 1); -- 소수점 1번째아래로 버림 1.2 출력
SELECT truncate(1.223, 0); -- 1출력됨

-- CEIL (무조건 올림)
SELECT CEIL(1.223);  -- 2나옴
-- FLOOR(무조건 내려줌)
SELECT FLOOR(1.223); -- 1나옴

-- 나머지 구하기 mod(n,m)
SELECT MOD(20, 4); -- 값이 나눠져서 나머지0 

#날짜, 시간 함수
-- now(), sysdate() 현재 날짜와 시간   
select now();
select sysdate();
-- now는 실행시에 시간, sysdate는 함수호출시 시간을구함
select sysdate(), sleep(2), sysdate(); -- sleep(2)초뒤출력
select  current_timestamp();

-- 현재날짜
SELECT CURDATE(), CURRENT_DATE(), CURRENT_DATE;

-- 현재시간
 select curtime(), current_time(),current_time;
 
 -- 날짜, 시간 더하기,빼기 
 select adddate('2026-04-15', 5);  -- 5일 더하기 2026 04 20 출력
 select date_add('2026-04-15', interval 5 month);
 select date_add('2026-04-15', interval 5 year);
 select date_add('2026-04-15', interval 5 day);
 select subdate(now(), 30); -- subdate는 날짜 빼기
 select date_sub(now(),interval 5 year);
 select datediff(now(), '2025-04-15');  -- 날짜간 차이 
 select timestampdiff(month, '2026-04-15', '2025-04-15'); -- year, month day, hour, minute지정후 차이 확인가능
 select LAST_DAY(NOW()); -- 마지막날이 몇일인지 알려줌
 SELECT NOW(), extract(YEAR FROM now()); -- 년수만 추출해보기 MONTH DAY HOUR MINUTE 지정후 추출가능
 
 # 날짜를 문자열로 문자열을 날짜로 ********************************
 select date_format(NOW(), '%Y년%m월%d일 %H시%I분%S초'), -- 대문자 소문자에따라 값이다르니 주의
      date_format(NOW(), '%Y-%m'),
date_format(NOW(), '%H시%i분%S초');

# 문자열을 날짜로***************************
SELECT str_to_date('2026년04월05일','%Y년%m월%d일'),
		str_to_date('04052026', '%m%d%Y');		-- 앞에 입력한 날짜와 같은 form으로 입력해줘야 결과가나옴
        
        
# 조건함수 
-- if
select empno, ename, sal, if(sal> 3000, '과장이상','일반사원') from emp;

-- case 비교
SELECT ename,
       CASE deptno
         WHEN 10 THEN '총무'       -- 단순비교의 case  
         WHEN 20 THEN '개발'
         ELSE '기타'
       END as 직무
FROM emp;

SELECT ename, sal,
         CASE
         WHEN sal >= 3000 THEN '이사급'    -- 부등비교의 case
         WHEN sal >= 2000 THEN '과장급'
         ELSE '사원급'
       END as 직급
FROM emp;

# 형변환 함수  cast
SELECT CAST(10 AS CHAR); -- 10을 "10"(문자열)으로
SELECT CAST(10 AS float);
SELECT CAST("10" AS unsigned); -- 문자열을 integer로

-------------------------------------------------------
# 그룹함수alter 전체의 총합 카운트 평균 등등 구함 
select job, sum(sal), avg(sal), max(sal), min(sal), count(sal), count(COMM) from emp
group by job;   -- group by로 묶어줘야함

select deptno , sum(sal), avg(sal), count(sal) from emp
where sal > 2500
group by deptno
having sum(sal)>4000;  -- having으로 조건식을 걸어줄수있음
-- group by 컬럼명, 별칭as, 위치 값으로 전부사용가능
select deptno as no, sum(sal), avg(sal), count(sal) from emp  
where sal > 2500
group by 1         
having sum(sal)>4000;

select count(comm), count(sal), count(*)
from emp;			-- count는 null값제외됨  전체값을원하면 *사용