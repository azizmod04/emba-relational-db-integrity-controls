-- =====================================================
-- EMBA Relational Database - Schema & Integrity Controls
-- =====================================================

CREATE DATABASE IF NOT EXISTS emba_governance_db;
USE emba_governance_db;

-- 1. BATCH
CREATE TABLE BATCH (
  BatchID     INT         NOT NULL,
  BatchYear   YEAR(4)     NOT NULL,
  ProgramName VARCHAR(80) NOT NULL,
  Status      VARCHAR(9)  NOT NULL DEFAULT 'Inactive',
  CONSTRAINT PK_BATCH PRIMARY KEY (BatchID),
  CONSTRAINT CHK_BATCH_Status CHECK (Status IN ('Active', 'Inactive', 'Completed'))
);

-- 2. SEMESTER
CREATE TABLE SEMESTER (
  SemesterID   INT        NOT NULL,
  AcademicYear VARCHAR(9) NOT NULL,
  SemesterNo   INT(1)     NOT NULL,
  StartDate    DATE       NOT NULL,
  EndDate      DATE       NOT NULL,
  CONSTRAINT PK_SEMESTER PRIMARY KEY (SemesterID),
  CONSTRAINT CHK_SEMESTER_No     CHECK  (SemesterNo IN (1, 2, 3)),
  CONSTRAINT UQ_SEMESTER_Year_No UNIQUE (AcademicYear, SemesterNo),
  CONSTRAINT CHK_SEMESTER_Date   CHECK  (EndDate > StartDate)
);

-- 3. COURSE
CREATE TABLE COURSE (
  CourseCode        VARCHAR(7)   NOT NULL,
  CourseName        VARCHAR(80)  NOT NULL,
  Description       VARCHAR(255) NOT NULL,
  CreditHour        INT(1)       NOT NULL,
  PlannedSemesterNo INT(1)       NOT NULL,
  CONSTRAINT PK_COURSE PRIMARY KEY (CourseCode),
  CONSTRAINT CHK_COURSE_CreditHour        CHECK (CreditHour > 0),
  CONSTRAINT CHK_COURSE_PlannedSemesterNo CHECK (PlannedSemesterNo IN (1, 2, 3))
);

-- 4. STUDENT
CREATE TABLE STUDENT (
  StudentID        INT(10)     NOT NULL,
  BatchID          INT(10)     NULL,
  StudentFirstName VARCHAR(30) NOT NULL,
  StudentLastName  VARCHAR(30) NOT NULL,
  Email            VARCHAR(80) NOT NULL,
  PhoneNumber      INT(9)      NOT NULL,
  Gender           VARCHAR(6)  NOT NULL,
  StudentStatus    VARCHAR(9)  NOT NULL DEFAULT 'Active',
  CONSTRAINT PK_STUDENT PRIMARY KEY (StudentID),
  CONSTRAINT UQ_STUDENT_Email   UNIQUE (Email),
  CONSTRAINT UQ_STUDENT_Phone   UNIQUE (PhoneNumber),
  CONSTRAINT CHK_STUDENT_Phone  CHECK  (PhoneNumber REGEXP '[0-9]{9}'),
  CONSTRAINT CHK_STUDENT_Gender CHECK  (Gender IN ('Male', 'Female')),
  CONSTRAINT CHK_STUDENT_Status CHECK  (StudentStatus IN ('Active', 'Inactive', 'Graduated', 'Withdrawn')),
  CONSTRAINT FK_STUDENT_BATCH
    FOREIGN KEY (BatchID)
    REFERENCES  BATCH(BatchID)
    ON UPDATE   CASCADE
    ON DELETE SET NULL
);

-- 5. FACULTY
CREATE TABLE FACULTY (
  FacultyID        INT(10)     NOT NULL,
  FacultyFirstName VARCHAR(30) NOT NULL,
  FacultyLastName  VARCHAR(30) NOT NULL,
  Email            VARCHAR(80) NOT NULL,
  PhoneNumber      INT(9)      NOT NULL,
  Gender           VARCHAR(6)  NOT NULL,
  `Rank`           VARCHAR(19) NOT NULL,
  Specialty        VARCHAR(50) NOT NULL,
  CONSTRAINT PK_FACULTY PRIMARY KEY (FacultyID),
  CONSTRAINT UQ_FACULTY_Phone   UNIQUE (PhoneNumber),
  CONSTRAINT CHK_FACULTY_Phone  CHECK  (PhoneNumber REGEXP '[0-9]{9}'),
  CONSTRAINT UQ_FACULTY_Email   UNIQUE (Email),
  CONSTRAINT CHK_FACULTY_Rank   CHECK  (`Rank` IN 
    ('Lecturer', 'Assistant Professor', 'Associate Professor', 'Full Professor')),
  CONSTRAINT CHK_FACULTY_Gender CHECK  (Gender IN ('Male', 'Female'))
);

-- 6. SECTION
CREATE TABLE SECTION (
  SectionID  INT    NOT NULL,
  SemesterID INT    NULL,
  BatchID    INT    NULL,
  SectionNo  INT(3) NOT NULL,
  CONSTRAINT PK_SECTION PRIMARY KEY (SectionID),
  CONSTRAINT FK_SECTION_SEMESTER
    FOREIGN KEY (SemesterID)
    REFERENCES  SEMESTER(SemesterID)
    ON UPDATE   CASCADE
    ON DELETE SET NULL,
  CONSTRAINT FK_SECTION_BATCH
    FOREIGN KEY (BatchID)
    REFERENCES   BATCH(BatchID)
    ON UPDATE    CASCADE
    ON DELETE SET NULL
);

-- 7. STUDENT_SECTION
CREATE TABLE STUDENT_SECTION (
  StudentID              INT(10)    NOT NULL,
  SectionID              INT        NOT NULL,
  StudentAssignedDate    DATE       NOT NULL,
  StudentStatusInSection VARCHAR(9) NOT NULL DEFAULT 'Active',
  CONSTRAINT PK_STUDENT_SECTION PRIMARY KEY (StudentID, SectionID),
  CONSTRAINT CHK_STUDENT_SECTION_Status CHECK (StudentStatusInSection IN ('Active', 'Completed', 'Dropped')),
  CONSTRAINT FK_STUDENT_SECTION_STUDENT
    FOREIGN KEY (StudentID)
    REFERENCES  STUDENT(StudentID)
    ON UPDATE   CASCADE
    ON DELETE   RESTRICT,
  CONSTRAINT FK_STUDENT_SECTION_SECTION
    FOREIGN KEY (SectionID)
    REFERENCES  SECTION(SectionID)
    ON UPDATE   CASCADE
    ON DELETE   RESTRICT
);

-- 8. COURSE_SECTION
CREATE TABLE COURSE_SECTION (
  SectionID  INT        NOT NULL,
  CourseCode VARCHAR(7) NOT NULL,
  FacultyID  INT(10)    NULL,
  DayOfWork  VARCHAR(9) NOT NULL,
  StartTime  TIME       NOT NULL,
  EndTime    TIME       NOT NULL,
  Room       VARCHAR(5) NOT NULL,
  CONSTRAINT PK_COURSE_SECTION PRIMARY KEY (SectionID, CourseCode),
  CONSTRAINT CHK_SECTION_DayOfWork CHECK 
    (DayOfWork IN ('Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday')),
  CONSTRAINT CHK_SECTION_Time      CHECK (EndTime > StartTime),
  CONSTRAINT FK_COURSE_SECTION_SECTION
    FOREIGN KEY (SectionID)
    REFERENCES   SECTION(SectionID)
    ON UPDATE    CASCADE
    ON DELETE    RESTRICT,
  CONSTRAINT FK_COURSE_SECTION_COURSE
    FOREIGN KEY (CourseCode)
    REFERENCES   COURSE(CourseCode)
    ON UPDATE    CASCADE
    ON DELETE    RESTRICT,
  CONSTRAINT FK_COURSE_SECTION_FACULTY
    FOREIGN KEY (FacultyID)
    REFERENCES   FACULTY(FacultyID)
    ON UPDATE    CASCADE
    ON DELETE SET NULL
);

-- 9. COURSE_COORDINATOR
CREATE TABLE COURSE_COORDINATOR (
  SemesterID          INT        NOT NULL,
  CourseCode          VARCHAR(7) NOT NULL,
  FacultyID           INT(10)    NULL,
  FacultyAssignedDate DATE       NOT NULL,
  CONSTRAINT PK_COURSE_COORDINATOR PRIMARY KEY (SemesterID, CourseCode),
  CONSTRAINT FK_COURSE_COORDINATOR_SEMESTER
    FOREIGN KEY (SemesterID)
    REFERENCES   SEMESTER(SemesterID)
    ON UPDATE    CASCADE
    ON DELETE    RESTRICT,
  CONSTRAINT FK_COURSE_COORDINATOR_COURSE
    FOREIGN KEY (CourseCode)
    REFERENCES   COURSE(CourseCode)
    ON UPDATE    CASCADE
    ON DELETE    RESTRICT,
  CONSTRAINT FK_COURSE_COORDINATOR_FACULTY
    FOREIGN KEY (FacultyID)
    REFERENCES   FACULTY(FacultyID)
    ON UPDATE    CASCADE
    ON DELETE SET NULL
);

-- 10. COURSE_PREREQUISITE
CREATE TABLE COURSE_PREREQUISITE (
  CourseCode       VARCHAR(7) NOT NULL,
  PreReqCourseCode VARCHAR(7) NOT NULL,
  CONSTRAINT PK_COURSE_PREREQUISITE PRIMARY KEY (CourseCode, PreReqCourseCode),
  CONSTRAINT FK_COURSE_PREREQUISITE_COURSE
    FOREIGN KEY (CourseCode)
    REFERENCES  COURSE(CourseCode)
    ON UPDATE   CASCADE
    ON DELETE   RESTRICT,
  CONSTRAINT FK_COURSE_PREREQUISITE_PREREQ
    FOREIGN KEY (PreReqCourseCode)
    REFERENCES   COURSE(CourseCode)
    ON UPDATE    CASCADE
    ON DELETE   RESTRICT
);
