-- Part II - Demo Data Insertion
-- =====================================================
-- =====================================================
-- 1. BATCH
INSERT INTO BATCH
(BatchID, BatchYear, ProgramName, Status)
VALUES
(2024, 2024, 'Executive Master MIS', 'Completed'),
(2025, 2025, 'Executive Master MIS', 'Completed'),
(2026, 2026, 'Executive Master MIS', 'Active'),
(2027, 2027, 'Executive Master MIS', 'Inactive'),
(2028, 2028, 'Executive Master MIS', 'Inactive');
-- =====================================================
-- 2. SEMESTER
/* SemesterID format:
* 202601 = Academic year 2026/2027, Semester 1
* 202602 = Academic year 2026/2027, Semester 2
* 202603 = Academic year 2026/2027, Semester 3 = Summer
* This avoids confusion without duplicating SemesterNo in child tables.
*/
INSERT INTO SEMESTER
(SemesterID, AcademicYear, SemesterNo, StartDate, EndDate)
VALUES
(202401, '2024/2025', 1, '2024-09-01', '2025-01-15'),
(202402, '2024/2025', 2, '2025-02-01', '2025-06-15'),
(202403, '2024/2025', 3, '2025-07-01', '2025-08-30'),
(202501, '2025/2026', 1, '2025-09-01', '2026-01-15'),
(202502, '2025/2026', 2, '2026-02-01', '2026-06-15'),
(202503, '2025/2026', 3, '2026-07-01', '2026-08-30'),
(202601, '2026/2027', 1, '2026-09-01', '2027-01-15'),
(202602, '2026/2027', 2, '2027-02-01', '2027-06-15'),
(202603, '2026/2027', 3, '2027-07-01', '2027-08-30');
-- =====================================================
-- 3. COURSE
INSERT INTO COURSE
(CourseCode, CourseName, Description, CreditHour, PlannedSemesterNo)
VALUES
-- Semester 1 modules: no prerequisites
('MIS501', 'Database Systems', 'Database design, SQL, and implementation',
3, 1),
('MIS502', 'Systems Analysis', 'Business systems analysis and requirements
modeling', 3, 1),
('MIS503', 'Management Information Systems', 'MIS concepts and organizational applications',
3, 1),
('MIS504', 'Business Data Management', 'Data management for business decision making',
3, 1),
('MIS505', 'IT Project Foundations', 'Foundations of IT project work and planning',
3, 1),
-- Semester 2 modules: depend on Semester 1 modules
('MIS511', 'Advanced Database Applications', 'Advanced database use and applications',
3, 2),
('MIS512', 'Business Analytics', 'Data analysis and decision support for
managers', 3, 2),
('MIS513', 'Enterprise Systems', 'Enterprise systems and process integration',
3, 2),
('MIS514', 'Information Systems Strategy', 'Strategic use of information systems',
3, 2),
('MIS515', 'Information Security Management', 'Security management and governance',
3, 2),
-- Semester 3 modules: depend on Semester 2 modules
('MIS521', 'Digital Transformation', 'Managing digital transformation initiatives', 3,
3),
('MIS522', 'Data Governance', 'Data governance and data quality management', 3,
3),
('MIS523', 'Cloud Database Systems', 'Cloud-based database and infrastructure concepts', 3,
3),
('MIS524', 'IT Project Management', 'Project planning, scheduling, and control', 3,
3),
('MIS525', 'Capstone Project', 'Applied MIS executive master project', 3,
3);
-- =====================================================
-- 4. FACULTY
INSERT INTO FACULTY
(FacultyID, FacultyFirstName, FacultyLastName, Email, PhoneNumber, Gender, `Rank`,
Specialty)
VALUES
(1000000101, 'Mohammed', 'Khojah', 'm.khojah@kau.edu.sa', '511000001', 'Male', 'Full
Professor', 'Database Systems'),
(1000000102, 'Ahmed', 'Alharbi', 'a.alharbi@kau.edu.sa', '511000002', 'Male',
'Associate Professor', 'Systems Analysis'),
(1000000103, 'Huda', 'Alotaibi', 'h.alotaibi@kau.edu.sa', '511000003', 'Female',
'Assistant Professor', 'Business Analytics'),
(1000000104, 'Sara', 'Alzahrani', 's.alzahrani@kau.edu.sa', '511000004', 'Female',
'Lecturer', 'Project Management'),
(1000000105, 'Khalid', 'Bajunaid', 'k.bajunaid@kau.edu.sa', '511000005', 'Male',
'Lecturer', 'Digital Transformation');
-- =====================================================
-- 5. STUDENT
INSERT INTO STUDENT
(StudentID, BatchID, StudentFirstName, StudentLastName, Email, PhoneNumber, Gender,
StudentStatus)
VALUES
(2024000001, 2024, 'Abdullah', 'Bajbaa', 'abdullah.bajbaa@stu.kau.edu.sa', '501000001',
'Male', 'Graduated'),
(2024000002, 2024, 'Ahmed', 'Laiate', 'ahmed.laiate@stu.kau.edu.sa', '501000002',
'Male', 'Graduated'),
(2025000001, 2025, 'Mohammed', 'Alshehri', 'mohammed.alshehri@stu.kau.edu.sa',
'501000003', 'Male', 'Graduated'),
(2025000002, 2025, 'Lama', 'Alghamdi', 'lama.alghamdi@stu.kau.edu.sa', '501000004',
'Female', 'Withdrawn'),
(2026000001, 2026, 'Omar', 'Khoja', 'omar.khoja@stu.kau.edu.sa', '501000005',
'Male', 'Active'),
(2026000002, 2026, 'Nora', 'Alqahtani', 'nora.alqahtani@stu.kau.edu.sa', '501000006',
'Female', 'Active'),
(2026000003, 2026, 'Maha', 'Alharbi', 'maha.alharbi@stu.kau.edu.sa', '501000007',
'Female', 'Active'),
(2026000004, 2026, 'Fahad', 'Alotaibi', 'fahad.alotaibi@stu.kau.edu.sa', '501000008',
'Male', 'Active');
-- =====================================================
-- 6. SECTION
INSERT INTO SECTION
(SectionID, SemesterID, BatchID, SectionNo)
VALUES
(301, 202401, 2024, 31),
(302, 202402, 2024, 32),
(303, 202403, 2024, 33),
(401, 202501, 2025, 41),
(402, 202502, 2025, 42),
(403, 202503, 2025, 43),
(501, 202601, 2026, 51),
(502, 202602, 2026, 52),
(503, 202603, 2026, 53);
-- =====================================================
-- 7. STUDENT_SECTION
-- Students are assigned only to sections from their own batch.
INSERT INTO STUDENT_SECTION
(StudentID, SectionID, StudentAssignedDate, StudentStatusInSection)
VALUES
(2024000001, 301, '2024-08-20', 'Completed'),
(2024000002, 301, '2024-08-20', 'Completed'),
(2024000001, 302, '2025-01-20', 'Completed'),
(2024000002, 302, '2025-01-20', 'Completed'),
(2024000001, 303, '2025-06-20', 'Completed'),
(2024000002, 303, '2025-06-20', 'Completed'),
(2025000001, 401, '2025-08-20', 'Completed'),
(2025000002, 401, '2025-08-20', 'Dropped'),
(2026000001, 501, '2026-08-20', 'Active'),
(2026000002, 501, '2026-08-20', 'Active'),
(2026000003, 501, '2026-08-21', 'Active'),
(2026000004, 501, '2026-08-21', 'Active');
-- =====================================================
-- 8. COURSE_SECTION
-- Each section has exactly 5 modules.
-- Semester 1 sections get MIS501-MIS505.
-- Semester 2 sections get MIS511-MIS515.
-- Semester 3 sections get MIS521-MIS525.
-- Schedule details are stored per course-section.
INSERT INTO COURSE_SECTION
(SectionID, CourseCode, FacultyID, DayOfWork, StartTime, EndTime, Room)
VALUES
-- 2024 batch, semester 1, section 301
(301, 'MIS501', 1000000101, 'Sunday', '18:00:00', '20:00:00', '101A'),
(301, 'MIS502', 1000000102, 'Monday', '18:00:00', '20:00:00', '101A'),
(301, 'MIS503', 1000000101, 'Tuesday', '18:00:00', '20:00:00', '102A'),
(301, 'MIS504', 1000000103, 'Wednesday', '18:00:00', '20:00:00', '102A'),
(301, 'MIS505', 1000000104, 'Thursday', '18:00:00', '20:00:00', '103A'),
-- 2024 batch, semester 2, section 302
(302, 'MIS511', 1000000101, 'Sunday', '18:00:00', '20:00:00', '201A'),
(302, 'MIS512', 1000000103, 'Monday', '18:00:00', '20:00:00', '201A'),
(302, 'MIS513', 1000000102, 'Tuesday', '18:00:00', '20:00:00', '202A'),
(302, 'MIS514', 1000000101, 'Wednesday', '18:00:00', '20:00:00', '202A'),
(302, 'MIS515', 1000000105, 'Thursday', '18:00:00', '20:00:00', '203A'),
-- 2024 batch, semester 3, section 303
(303, 'MIS521', 1000000105, 'Sunday', '18:00:00', '20:00:00', '301A'),
(303, 'MIS522', 1000000103, 'Monday', '18:00:00', '20:00:00', '301A'),
(303, 'MIS523', 1000000101, 'Tuesday', '18:00:00', '20:00:00', '302A'),
(303, 'MIS524', 1000000104, 'Wednesday', '18:00:00', '20:00:00', '302A'),
(303, 'MIS525', 1000000102, 'Thursday', '18:00:00', '20:00:00', '303A'),
-- 2025 batch, semester 1, section 401
(401, 'MIS501', 1000000101, 'Sunday', '18:00:00', '20:00:00', '101B'),
(401, 'MIS502', 1000000102, 'Monday', '18:00:00', '20:00:00', '101B'),
(401, 'MIS503', 1000000101, 'Tuesday', '18:00:00', '20:00:00', '102B'),
(401, 'MIS504', 1000000103, 'Wednesday', '18:00:00', '20:00:00', '102B'),
(401, 'MIS505', 1000000104, 'Thursday', '18:00:00', '20:00:00', '103B'),
-- 2025 batch, semester 2, section 402
(402, 'MIS511', 1000000101, 'Sunday', '18:00:00', '20:00:00', '201B'),
(402, 'MIS512', 1000000103, 'Monday', '18:00:00', '20:00:00', '201B'),
(402, 'MIS513', 1000000102, 'Tuesday', '18:00:00', '20:00:00', '202B'),
(402, 'MIS514', 1000000101, 'Wednesday', '18:00:00', '20:00:00', '202B'),
(402, 'MIS515', 1000000105, 'Thursday', '18:00:00', '20:00:00', '203B'),
-- 2025 batch, semester 3, section 403
(403, 'MIS521', 1000000105, 'Sunday', '18:00:00', '20:00:00', '301B'),
(403, 'MIS522', 1000000103, 'Monday', '18:00:00', '20:00:00', '301B'),
(403, 'MIS523', 1000000101, 'Tuesday', '18:00:00', '20:00:00', '302B'),
(403, 'MIS524', 1000000104, 'Wednesday', '18:00:00', '20:00:00', '302B'),
(403, 'MIS525', 1000000102, 'Thursday', '18:00:00', '20:00:00', '303B'),
-- 2026 active batch, semester 1, section 501
(501, 'MIS501', 1000000101, 'Sunday', '18:00:00', '20:00:00', '301A'),
(501, 'MIS502', 1000000102, 'Monday', '18:00:00', '20:00:00', '301A'),
(501, 'MIS503', 1000000101, 'Tuesday', '18:00:00', '20:00:00', '302A'),
(501, 'MIS504', 1000000103, 'Wednesday', '18:00:00', '20:00:00', '302A'),
(501, 'MIS505', 1000000104, 'Thursday', '18:00:00', '20:00:00', '303A'),
-- 2026 active batch, semester 2, section 502
(502, 'MIS511', 1000000101, 'Sunday', '18:00:00', '20:00:00', '301B'),
(502, 'MIS512', 1000000103, 'Monday', '18:00:00', '20:00:00', '301B'),
(502, 'MIS513', 1000000102, 'Tuesday', '18:00:00', '20:00:00', '302B'),
(502, 'MIS514', 1000000101, 'Wednesday', '18:00:00', '20:00:00', '302B'),
(502, 'MIS515', 1000000105, 'Thursday', '18:00:00', '20:00:00', '303B'),
-- 2026 active batch, semester 3, section 503
(503, 'MIS521', 1000000105, 'Sunday', '18:00:00', '20:00:00', '401A'),
(503, 'MIS522', 1000000103, 'Monday', '18:00:00', '20:00:00', '401A'),
(503, 'MIS523', 1000000101, 'Tuesday', '18:00:00', '20:00:00', '402A'),
(503, 'MIS524', 1000000104, 'Wednesday', '18:00:00', '20:00:00', '402A'),
(503, 'MIS525', 1000000102, 'Thursday', '18:00:00', '20:00:00', '403A');
-- =====================================================
-- 9. COURSE_COORDINATOR
INSERT INTO COURSE_COORDINATOR
(SemesterID, CourseCode, FacultyID, FacultyAssignedDate)
VALUES
-- 2024/2025
(202401, 'MIS501', 1000000101, '2024-08-01'),
(202401, 'MIS502', 1000000102, '2024-08-01'),
(202401, 'MIS503', 1000000101, '2024-08-01'),
(202401, 'MIS504', 1000000103, '2024-08-01'),
(202401, 'MIS505', 1000000104, '2024-08-01'),
(202402, 'MIS511', 1000000101, '2025-01-10'),
(202402, 'MIS512', 1000000103, '2025-01-10'),
(202402, 'MIS513', 1000000102, '2025-01-10'),
(202402, 'MIS514', 1000000101, '2025-01-10'),
(202402, 'MIS515', 1000000105, '2025-01-10'),
(202403, 'MIS521', 1000000105, '2025-06-10'),
(202403, 'MIS522', 1000000103, '2025-06-10'),
(202403, 'MIS523', 1000000101, '2025-06-10'),
(202403, 'MIS524', 1000000104, '2025-06-10'),
(202403, 'MIS525', 1000000102, '2025-06-10'),
-- 2025/2026
(202501, 'MIS501', 1000000101, '2025-08-01'),
(202501, 'MIS502', 1000000102, '2025-08-01'),
(202501, 'MIS503', 1000000101, '2025-08-01'),
(202501, 'MIS504', 1000000103, '2025-08-01'),
(202501, 'MIS505', 1000000104, '2025-08-01'),
(202502, 'MIS511', 1000000101, '2026-01-10'),
(202502, 'MIS512', 1000000103, '2026-01-10'),
(202502, 'MIS513', 1000000102, '2026-01-10'),
(202502, 'MIS514', 1000000101, '2026-01-10'),
(202502, 'MIS515', 1000000105, '2026-01-10'),
(202503, 'MIS521', 1000000105, '2026-06-10'),
(202503, 'MIS522', 1000000103, '2026-06-10'),
(202503, 'MIS523', 1000000101, '2026-06-10'),
(202503, 'MIS524', 1000000104, '2026-06-10'),
(202503, 'MIS525', 1000000102, '2026-06-10'),
2026/2027 --
(202601, 'MIS501', 1000000101, '2026-08-01'),
(202601, 'MIS502', 1000000102, '2026-08-01'),
(202601, 'MIS503', 1000000101, '2026-08-01'),
(202601, 'MIS504', 1000000103, '2026-08-01'),
(202601, 'MIS505', 1000000104, '2026-08-01'),
(202602, 'MIS511', 1000000101, '2027-01-10'),
(202602, 'MIS512', 1000000103, '2027-01-10'),
(202602, 'MIS513', 1000000102, '2027-01-10'),
(202602, 'MIS514', 1000000101, '2027-01-10'),
(202602, 'MIS515', 1000000105, '2027-01-10'),
(202603, 'MIS521', 1000000105, '2027-06-10'),
(202603, 'MIS522', 1000000103, '2027-06-10'),
(202603, 'MIS523', 1000000101, '2027-06-10'),
(202603, 'MIS524', 1000000104, '2027-06-10'),
(202603, 'MIS525', 1000000102, '2027-06-10');
===================================================== --
-- 10. COURSE_PREREQUISITE
-- Semester 1 modules: no prerequisite rows.
INSERT INTO COURSE_PREREQUISITE
(CourseCode, PreReqCourseCode)
VALUES
-- Semester 2 modules require Semester 1 modules
('MIS511', 'MIS501'),
('MIS511', 'MIS502'),
('MIS512', 'MIS501'),
('MIS512', 'MIS504'),
('MIS513', 'MIS502'),
('MIS513', 'MIS503'),
('MIS514', 'MIS503'),
('MIS514', 'MIS504'),
('MIS515', 'MIS504'),
('MIS515', 'MIS505'),
-- Semester 3 modules require Semester 2 modules
('MIS521', 'MIS511'),
('MIS521', 'MIS514'),
('MIS522', 'MIS512'),
('MIS522', 'MIS515'),
('MIS523', 'MIS511'),
('MIS523', 'MIS513'),
('MIS524', 'MIS513'),
('MIS524', 'MIS515'),
('MIS525', 'MIS514'),
('MIS525', 'MIS515');
