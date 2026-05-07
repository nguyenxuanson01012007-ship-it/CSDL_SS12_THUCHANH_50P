CREATE DATABASE StudentDB;
USE StudentDB;

-- 1. Bảng Khoa
CREATE TABLE Department (
    DeptID VARCHAR(5) PRIMARY KEY,
    DeptName VARCHAR(50) NOT NULL
);

-- 2. Bảng SinhVien
CREATE TABLE Student (
    StudentID VARCHAR(6) PRIMARY KEY,
    FullName VARCHAR(50),
    Gender VARCHAR(10),
    BirthDate DATE,
    DeptID VARCHAR(5),
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);

-- 3. Bảng MonHoc
CREATE TABLE Course (
    CourseID VARCHAR(6) PRIMARY KEY,
    CourseName VARCHAR(50),
    Credits INT
);

-- 4. Bảng DangKy
CREATE TABLE Enrollment (
    StudentID VARCHAR(6),
    CourseID VARCHAR(6),
    Score DECIMAL(4,2), 
    PRIMARY KEY (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

-- Chèn dữ liệu mẫu
INSERT INTO Department VALUES
('IT','Information Technology'),
('BA','Business Administration'),
('ACC','Accounting');

INSERT INTO Student VALUES
('S00001','Nguyen An','Male','2003-05-10','IT'),
('S00002','Tran Binh','Male','2003-06-15','IT'),
('S00003','Le Hoa','Female','2003-08-20','BA'),
('S00004','Pham Minh','Male','2002-12-12','ACC'),
('S00005','Vo Lan','Female','2003-03-01','IT'),
('S00006','Do Hung','Male','2002-11-11','BA'),
('S00007','Nguyen Mai','Female','2003-07-07','ACC'),
('S00008','Tran Phuc','Male','2003-09-09','IT');

INSERT INTO Course (CourseID, CourseName, Credits) VALUES
('CS101', 'Introduction to Programming', 3),
('DB201', 'Database Systems', 4),
('MGT11', 'Principles of Management', 3),
('ACC01', 'Financial Accounting', 3),
('MAT01', 'Advanced Mathematics', 3);

INSERT INTO Enrollment (StudentID, CourseID, Score) VALUES
('S00001', 'CS101', 8.5),
('S00001', 'DB201', 7.0),
('S00002', 'CS101', 9.0),
('S00002', 'MAT01', 6.5),
('S00005', 'CS101', 7.5),
('S00005', 'DB201', 9.5),
('S00008', 'MAT01', 8.0),

('S00003', 'MGT11', 8.0),
('S00003', 'MAT01', 7.5),
('S00006', 'MGT11', 5.5),
('S00006', 'ACC01', 6.0),

('S00004', 'ACC01', 9.0),
('S00004', 'MAT01', 4.5),
('S00007', 'ACC01', 7.0),
('S00007', 'MGT11', 8.5);

-- Cau 1 
create view ViewStudentBasic as 
	select s.StudentID,
			s.FullName,
            d.DeptName
	from Department as d
    join Student as s
    on s.DeptID = d.DeptID;
    
select * from ViewStudentBasic;

-- Cau 2 
create index idxFullName 
on Student(FullName);

-- Cau 3
delimiter // 
create procedure GetStudentsIT ()
begin
	select 
		s.StudentID,
        s.FullName,
        s.Gender,
        s.BirthDate,
        d.DeptName
	from Student  as s
    join Department  as d
    on s.DeptID = d.DeptID
    where d.DeptName = 'Information Technology';
end

// delimiter ; 

call GetStudentsIT();

-- Cau 4 a
create view ViewStudentCountByDept  as
select 
		d.DeptName,
        count(s.StudentID) as tongsv
from Department  as d
left join Student as s
on d.DeptID = s.DeptID
group by d.DeptName;

-- Cau 4 b
select * from ViewStudentCountByDept
where tongsv = (
	select max(tongsv)
    from ViewStudentCountByDept
);

-- Cau 5 a
delimiter //
create procedure GetTopScoreStudent (
	in varCourseID VARCHAR(6)
)
begin
	select
			s.StudentID,
            s.FullName,
            c.CourseName,
            e.Score
	from Enrollment as e
    join Student  as s
    on e.StudentID = s.StudentID
    join Course as c
    on e.CourseID = c.CourseID
    where e.CourseID = varCourseID
    and e.Score = (
		select max(e.Score) from Enrollment 
        where e.CourseID = varCourseID
    );
end
// delimiter ; 

-- Cau 5 b
call GetTopScoreStudent('C00001');

-- Cau6 
create view ViewITEnrollmentDB 


