-- =====================================================
-- IT Audit Control Verification: Negative Test Suite
-- Purpose: Demonstrate preventive database controls rejecting invalid states.
-- =====================================================

USE emba_governance_db;

-- TEST 1: Temporal Integrity Control (CHK_SEMESTER_Date)
-- Expected Result: ERROR 3819 (HY000): Check constraint 'CHK_SEMESTER_Date' is violated.
INSERT INTO SEMESTER (SemesterID, AcademicYear, SemesterNo, StartDate, EndDate)
VALUES (202901, '2029/2030', 1, '2029-09-01', '2029-01-15');

-- TEST 2: Format Validation Control (CHK_STUDENT_Phone REGEXP)
-- Expected Result: ERROR 3819 (HY000): Check constraint 'CHK_STUDENT_Phone' is violated.
INSERT INTO STUDENT (StudentID, BatchID, StudentFirstName, StudentLastName, Email, PhoneNumber, Gender)
VALUES (2026999999, 2026, 'Test', 'User', 'test.invalid@stu.kau.edu.sa', 12345, 'Male');

-- TEST 3: Domain & Time Control (CHK_SECTION_Time)
-- Expected Result: ERROR 3819 (HY000): Check constraint 'CHK_SECTION_Time' is violated.
INSERT INTO COURSE_SECTION (SectionID, CourseCode, FacultyID, DayOfWork, StartTime, EndTime, Room)
VALUES (501, 'MIS511', 1000000101, 'Sunday', '20:00:00', '18:00:00', '999Z');

-- TEST 4: Mandatory Referential Protection (ON DELETE RESTRICT)
-- Expected Result: ERROR 1451 (23000): Cannot delete or update a parent row: a foreign key constraint fails.
DELETE FROM COURSE WHERE CourseCode = 'MIS501';

-- TEST 5: Audit Trail Preservation (ON DELETE SET NULL + COALESCE Reporting)
-- Expected Result: Faculty row is removed, but historical coordinator records remain intact with NULL FacultyID.
START TRANSACTION;
DELETE FROM FACULTY WHERE FacultyID = 1000000105;
SELECT SemesterID, CourseCode, FacultyID, FacultyAssignedDate 
FROM COURSE_COORDINATOR 
WHERE CourseCode = 'MIS515';
ROLLBACK; -- Restores test state cleanly
