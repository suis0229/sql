use testdb;
show variables like 'autocommit%'; 
set autocommit=false;

# DML

-- insert
select* from dept;

insert into dept(deptno,dname,loc)
values (41,'인사과', '서울');

insert into dept(deptno,dname)
values (42,'인사과');     -- 지정을 안해줘도 null값      

insert into dept(deptno,dname,loc)
values (43,'인사과', null);          -- null값도 입력가능

insert into dept                -- 컬럼명 생략시 지정된 순서대로 저장됨
values (44,'인사과', '서울');

insert into dept      -- 컬럼명 생략시 벨류값은 다 넣어줘야함 모자라면 오류발생
values (44,'인사과');

commit;  -- commit 까지해줘야 메모리에 데이터가올라가짐 

-- 다중행 생성  select 사용
create table my_emp
as select empno, ename, sal
from emp where 1=2;  -- where의 조건이 일치하지않으면 레코드는 복사x 일치하면 레코드내용까지 복사한다

insert into my_emp (empno, ename, sal)
select empno, ename, sal
from emp;        

commit;
select* from my_emp;     

-- 다중행 생성 values
insert into my_emp (empno, ename, sal)
values( 10,'김대중', 500),( 20,'이명박', 700),( 30,'노태우', 800);  -- 넣은 값만큼 추가됨
commit;


# update  컬럼값 수정
update my_emp  set ename='이순신', sal=100;   -- 전체 컬럼값이 바뀌어버리기때문에 where조건을 걸어주는게좋음
rollback;
commit;
-- 위는 조건없는 update, 아래는 조건있는 update
update my_emp  set ename='이순신', sal=100
where empno = 7369;          -- empno 가 7369인 레코드의 해당컬럼값을 변경한다

# delete 레코드 삭제
delete from my_emp;
rollback;
select* from my_emp;  -- 확인해보면 사라짐 
-- 조건있는 delete
delete from my_emp where ename = 'smith';

# DDL 테이블 틀(뼈대) 만드는 거
create table IF NOT EXISTS board -- board라는 테이블이없으면 생성한다
( 
	num int primary key auto_increment, -- 게시글 번호 숫자타입 중복불가, null불가 (pk) 레코드마다 숫자가 자동증가된다
    title varchar(100) NOT NULL, -- 글제목 null불가 (값이 반드시있어야함, 가변) 최대100글자 문자열
	author varchar(10) NOT NULL, -- 작성자 null불가 최대 10글자 문자열
    content varchar(50) NOT NULL, -- 글내용
    writeday datetime DEFAULT now(), -- 작성일 날짜+시간 저장 
    readcnt int default 0 ); -- 조회수 숫자타입 기본은0

insert into board (title, author, content) values ( '테스트', '홍길동','내용없음');
select * from board;

-- 성별추가해보기
CREATE TABLE IF NOT EXISTS board2 (
	num INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
	author VARCHAR(10) NOT NULL,
    content VARCHAR(50) NOT NULL,
    writeday DATETIME DEFAULT NOW(),
    gender CHAR(1) CHECK (gender IN ('M','F')),
    readcnt INT DEFAULT 0
);
    
insert into board2 (title, author, content, gender) values ( '테스트', '홍길동','내용없음','M');

insert into board2 (title, author, content, gender) values ( '테스트', '홍길동','내용없음','F');
-- varchar이 아닌 char로 고정이기때문에 M F 가아닌 남자 를입력해서 에러발생하게됨
insert into board2 (title, author, content, gender) values ( '테스트', '홍길동','내용없음','남자');
select * from board2;



# foreign Key
create table master1
(no int primary KEY,
 name varchar(10) NOT NULL);
 
insert into master1 (no, name) values (1,'aa1');
insert into master1 (no, name) values (2,'aa2');
insert into master1 (no, name) values (3,'aa3');
commit;
select * from master1;

create table slave
(num int primary KEY,
 ename varchar(10) NOT NULL,
 no int ,
 constraint fk_no foreign key(no)
 references master1(no) on delete cascade
 );
 
insert into slave (num, ename, no) values (10,'slave1', 1);
insert into slave (num, ename, no) values (20,'slave2', 2);
insert into slave (num, ename, no) values (30,'slave3', 3);
insert into slave (num, ename, no) values (40,'slave4', 4); -- fk에서 master의 3까지만 값을가져야하는데 4라서 오류남
insert into slave (num, ename, no) values (50,'slave5', null); -- null은 저장됨
commit;
select * from slave;
select * from master1;

delete from master1 where no=1;
---------------------------------------------------------------------------
create table master2
(no int primary KEY,
 name varchar(10) NOT NULL);
 
insert into master2 (no, name) values (1,'aa1');
insert into master2 (no, name) values (2,'aa2');
insert into master2 (no, name) values (3,'aa3');
commit;
select * from master2;

create table slave3
(num int primary KEY,
 ename varchar(10) NOT NULL,
 no int, 
 constraint fk_no2 foreign key(no)
 references master2(no) on delete set null -- pk를 지우면 fk를 null로
 );
 insert into slave3 (num, ename, no) values (10,'slave1', 1);
insert into slave3 (num, ename, no) values (20,'slave2', 2);
insert into slave3 (num, ename, no) values (30,'slave3', 3);
insert into slave3 (num, ename, no) values (50,'slave5', null); -- null은 저장됨
commit;
select * from slave3;
select * from master2;
delete from master2 where no=1;


# 테이블 삭제 truncate
truncate table my_emp;
-- rollback my_emp;   ddl이라서 롤백안댐 ㅅㄱ
drop table slave1;
drop table slave2;