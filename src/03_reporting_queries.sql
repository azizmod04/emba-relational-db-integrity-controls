-- =====================================================
-- Part II - Audit & Operational Reporting Queries
-- =====================================================
/* Table Keys
----------------------------------------------------------------------------------

| Alias | Full Table Name     |
| `s`   | SECTION             |
| `se`  | SEMESTER            |
| `b`   | BATCH               |
| `st`  | STUDENT             |
| `ss`  | STUDENT_SECTION     |
| `cs`  | COURSE_SECTION      |
| `cc`  | COURSE_COORDINATOR  |
| `c`   | COURSE              |
| `f`   | FACULTY             |
| `cp`  | COURSE_PREREQUISITE |
| `cm`  | ModuleCount         |
----------------------------------------------------------------------------------
*/

USE emba_governance_db;

-- =====================================================
-- Report 1: Complete list of all students currently enrolled.
-- Purpose: Shows active students in the currently active batch.
SELECT
  st.StudentID,
  CONCAT(st.StudentFirstName, ' ', st.StudentLastName) AS StudentName,
  st.Email,
  st.PhoneNumber,
  st.Gender,
  st.StudentStatus,
  b.BatchID,
  b.BatchYear,
  b.Status AS BatchStatus
FROM STUDENT st
INNER JOIN BATCH b
  ON st.BatchID = b.BatchID
WHERE st.StudentStatus = 'Active'
  AND b.Status = 'Active'
ORDER BY st.StudentID;

-- =====================================================
-- Report 2: Complete list of all faculty members.
-- Purpose: Shows all faculty members affiliated with the program.
SELECT
  FacultyID,
  CONCAT(FacultyFirstName, ' ', FacultyLastName) AS FacultyName,
  Email,
  PhoneNumber,
  Gender,
  `Rank`,
  Specialty
FROM FACULTY
ORDER BY FacultyID;

-- =====================================================
-- Report 3: List of all courses/modules in the curriculum.
-- Purpose: Shows all modules grouped by their planned semester.
SELECT
  CourseCode,
  CourseName,
  Description,
  CreditHour,
  PlannedSemesterNo
FROM COURSE
ORDER BY PlannedSemesterNo, CourseCode;

-- =====================================================
-- Report 4: Course coordinator for every course every semester.
-- Purpose: Shows the assigned coordinator for each course in each semester.
SELECT
  cc.SemesterID,
  se.AcademicYear,
  se.SemesterNo,
  cc.CourseCode,
  c.CourseName,
  cc.FacultyID,
  COALESCE(CONCAT(f.FacultyFirstName, ' ', f.FacultyLastName), 'Not Assigned') AS CoordinatorName,
  COALESCE(f.`Rank`, 'Not Assigned') AS CoordinatorRank,
  COALESCE(f.Specialty, 'Not Assigned') AS CoordinatorSpecialty,
  cc.FacultyAssignedDate
FROM COURSE_COORDINATOR cc
INNER JOIN SEMESTER se
  ON cc.SemesterID = se.SemesterID
INNER JOIN COURSE c
  ON cc.CourseCode = c.CourseCode
LEFT JOIN FACULTY f
  ON cc.FacultyID = f.FacultyID
ORDER BY
  se.AcademicYear,
  se.SemesterNo,
  cc.CourseCode;

-- =====================================================
-- Report 5: Faculty teaching each course section in a given semester
-- Purpose: Shows each module in the selected semester, the teaching faculty, and the module schedule.
SELECT
  s.SemesterID,
  se.AcademicYear,
  se.SemesterNo,
  s.SectionID,
  s.SectionNo,
  s.BatchID,
  b.BatchYear,
  cs.CourseCode,
  c.CourseName,
  cs.FacultyID,
  COALESCE(CONCAT(f.FacultyFirstName, ' ', f.FacultyLastName), 'Not Assigned') AS TeachingFaculty,
  COALESCE(f.`Rank`, 'Not Assigned') AS `Rank`,
  COALESCE(f.Specialty, 'Not Assigned') AS Specialty,
  cs.DayOfWork,
  cs.StartTime,
  cs.EndTime,
  cs.Room
FROM COURSE_SECTION cs
INNER JOIN SECTION s
  ON cs.SectionID = s.SectionID
INNER JOIN SEMESTER se
  ON s.SemesterID = se.SemesterID
INNER JOIN BATCH b
  ON s.BatchID = b.BatchID
INNER JOIN COURSE c
  ON cs.CourseCode = c.CourseCode
LEFT JOIN FACULTY f
  ON cs.FacultyID = f.FacultyID
WHERE s.SemesterID = 202601
ORDER BY
  FIELD(cs.DayOfWork, 'Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday'),
  cs.CourseCode;

-- =====================================================
-- Report 6: Students assigned to each section
-- Purpose: Shows which students are assigned to each section.
SELECT
  s.SectionID,
  s.SectionNo,
  s.SemesterID,
  se.AcademicYear,
  se.SemesterNo,
  s.BatchID,
  b.BatchYear,
  ss.StudentID,
  CONCAT(st.StudentFirstName, ' ', st.StudentLastName) AS StudentName,
  st.Email,
  st.PhoneNumber,
  st.Gender,
  ss.StudentAssignedDate,
  ss.StudentStatusInSection
FROM STUDENT_SECTION ss
INNER JOIN STUDENT st
  ON ss.StudentID = st.StudentID
INNER JOIN SECTION s
  ON ss.SectionID = s.SectionID
INNER JOIN SEMESTER se
  ON s.SemesterID = se.SemesterID
INNER JOIN BATCH b
  ON s.BatchID = b.BatchID
ORDER BY
  se.AcademicYear,
  se.SemesterNo,
  s.SectionNo,
  st.StudentID;

-- =====================================================
-- Report 7: Student timetable by section
-- Purpose: Shows each student with the modules and schedule of their section.
SELECT
  st.StudentID,
  CONCAT(st.StudentFirstName, ' ', st.StudentLastName) AS StudentName,
  s.SectionID,
  s.SectionNo,
  se.AcademicYear,
  se.SemesterNo,
  cs.CourseCode,
  c.CourseName,
  COALESCE(CONCAT(f.FacultyFirstName, ' ', f.FacultyLastName), 'Not Assigned') AS TeachingFaculty,
  cs.DayOfWork,
  cs.StartTime,
  cs.EndTime,
  cs.Room
FROM STUDENT_SECTION ss
INNER JOIN STUDENT st
  ON ss.StudentID = st.StudentID
INNER JOIN SECTION s
  ON ss.SectionID = s.SectionID
INNER JOIN SEMESTER se
  ON s.SemesterID = se.SemesterID
INNER JOIN COURSE_SECTION cs
  ON s.SectionID = cs.SectionID
INNER JOIN COURSE c
  ON cs.CourseCode = c.CourseCode
LEFT JOIN FACULTY f
  ON cs.FacultyID = f.FacultyID
WHERE s.SemesterID = 202601
ORDER BY
  st.StudentID,
  FIELD(cs.DayOfWork, 'Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday'),
  cs.StartTime,
  cs.CourseCode;

-- =====================================================
-- Report 8: Course prerequisites
-- Purpose: Shows each course and its prerequisite courses.
SELECT
  cp.CourseCode,
  c.CourseName,
  c.PlannedSemesterNo AS CoursePlannedSemester,
  cp.PreReqCourseCode,
  pc.CourseName AS PreReqCourseName,
  pc.PlannedSemesterNo AS PreReqPlannedSemester
FROM COURSE_PREREQUISITE cp
INNER JOIN COURSE c
  ON cp.CourseCode = c.CourseCode
INNER JOIN COURSE pc
  ON cp.PreReqCourseCode = pc.CourseCode
ORDER BY
  c.PlannedSemesterNo,
  cp.CourseCode,
  pc.PlannedSemesterNo,
  cp.PreReqCourseCode;

-- =====================================================
-- Report 9: Section module schedule
-- Purpose: Shows each section with its modules, teaching faculty, day, time, and room.
SELECT
  s.SectionID,
  s.SectionNo,
  s.SemesterID,
  se.AcademicYear,
  se.SemesterNo,
  s.BatchID,
  b.BatchYear,
  b.Status AS BatchStatus,
  cs.CourseCode,
  c.CourseName,
  cs.FacultyID,
  COALESCE(CONCAT(f.FacultyFirstName, ' ', f.FacultyLastName), 'Not Assigned') AS TeachingFaculty,
  cs.DayOfWork,
  cs.StartTime,
  cs.EndTime,
  cs.Room
FROM SECTION s
INNER JOIN SEMESTER se
  ON s.SemesterID = se.SemesterID
INNER JOIN BATCH b
  ON s.BatchID = b.BatchID
INNER JOIN COURSE_SECTION cs
  ON s.SectionID = cs.SectionID
INNER JOIN COURSE c
  ON cs.CourseCode = c.CourseCode
LEFT JOIN FACULTY f
  ON cs.FacultyID = f.FacultyID
ORDER BY
  se.AcademicYear,
  se.SemesterNo,
  s.SectionNo,
  FIELD(cs.DayOfWork, 'Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday'),
  cs.StartTime,
  cs.CourseCode;

-- =====================================================
-- Report 10: Number of modules per section (Completeness Audit Check)
-- Purpose: Confirms that each section satisfies the rule of exactly 5 modules.
SELECT
  s.SectionID,
  se.AcademicYear,
  se.SemesterNo,
  s.BatchID,
  b.BatchYear,
  s.SectionNo,
  cm.NumberOfModules
FROM SECTION s
INNER JOIN SEMESTER se
  ON s.SemesterID = se.SemesterID
INNER JOIN BATCH b
  ON s.BatchID = b.BatchID
LEFT JOIN (
  SELECT
    SectionID,
    COUNT(CourseCode) AS NumberOfModules
  FROM COURSE_SECTION
  GROUP BY SectionID
) cm
  ON s.SectionID = cm.SectionID
ORDER BY
  se.AcademicYear,
  se.SemesterNo,
  s.SectionNo;
