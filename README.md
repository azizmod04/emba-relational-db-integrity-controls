# emba-relational-db-integrity-controls
Enterprise relational database architecture (MySQL) enforcing preventive data integrity, referential constraints, and audit-ready reporting.

# Executive MBA (EMBA) Relational Database: Architecture & Data Integrity Controls

![MySQL](https://shields.io)
![Normalization](https://shields.io)
![Governance](https://shields.io)

## Executive Summary
This repository contains the relational database architecture, preventive integrity controls, and audit-ready reporting suite for the **MIS Executive Master Program** (originally modeled for King Abdulaziz University). Designed with a **Technology Risk & Data Governance mindset**, this system embeds strict database-level constraints directly into the MySQL schema to prevent orphaned records, scheduling conflicts, invalid domain entries, and unauthorized deletion of historical academic trails.

---

## Architectural Design & Schema Normalization
The system is normalized to **Third Normal Form (3NF)** across **10 relational entities** (6 core entities and 4 associative tables resolving many-to-many and recursive dependencies):

* **Core Entities:** `BATCH`, `SEMESTER`, `COURSE`, `STUDENT`, `FACULTY`, `SECTION`
* **Associative & Governance Entities:** `STUDENT_SECTION`, `COURSE_SECTION`, `COURSE_COORDINATOR`, `COURSE_PREREQUISITE`

*(Conceptual ERD, Functional Dependency diagrams, and MS Access implementation artifacts are documented in [`/docs/`](./docs/))*.

---

## Data Integrity & Preventive Control Matrix (Application & Database Controls)
To enforce **Data Accuracy, Completeness, and Referential Integrity**, the schema implements targeted preventive controls at the database layer:

| Control Domain | SQL Mechanism | Business Risk Mitigated | Specific Schema Implementation |
| :--- | :--- | :--- | :--- |
| **Format & Pattern Validation** | `CHECK` + `REGEXP` | Malformed local contact numbers entering master tables. | `PhoneNumber REGEXP '[0-9]{9}'` on `STUDENT` & `FACULTY` enforcing exact 9-digit local numbers. |
| **Chronological & Temporal Integrity** | `CHECK` Constraints | Impossible semester timelines or inverted lecture schedules. | `CHK_SEMESTER_Date (EndDate > StartDate)` & `CHK_SECTION_Time (EndTime > StartTime)`. |
| **Domain & Enumeration Control** | `CHECK (IN ...)` & `DEFAULT` | Unauthorized status transitions, invalid academic ranks, or negative credits. | Enforced `Status`, `Gender`, `Rank`, `DayOfWork`, `CreditHour > 0`, and `PlannedSemesterNo IN (1, 2, 3)`. |
| **Entity & Composite Uniqueness** | `PRIMARY KEY` & `UNIQUE` | Duplicate student enrollments, duplicate semesters, or multiple coordinators per course. | Composite PKs on `(StudentID, SectionID)`, `(SemesterID, CourseCode)`, and `UNIQUE (AcademicYear, SemesterNo)`. |
| **Mandatory Referential Protection** | `ON DELETE RESTRICT` | Accidental deletion of core academic records (`STUDENT`, `COURSE`, `SECTION`, `SEMESTER`) with active historical links. | Blocks deletion of parent records referenced in `STUDENT_SECTION`, `COURSE_SECTION`, `COURSE_COORDINATOR`, and `COURSE_PREREQUISITE`. |
| **Audit Trail Preservation** | `ON DELETE SET NULL` + `LEFT JOIN` | Loss of historical section schedules or coordinator logs when an optional parent (e.g., `FACULTY`) is removed. | Sets `FacultyID` to `NULL` upon faculty removal while reporting queries use `COALESCE(..., 'Not Assigned')` to preserve visibility. |

---

## Audit & Operational Reporting Suite (`/src/03_reporting_queries.sql`)
The reporting layer provides deterministic visibility for program governance and compliance verification:
1. **Cohort & Enrollment Reconciliation (Reports 1 & 6):** Tracks active students against active batches and audits section-level rosters.
2. **Faculty & Coordinator Governance (Reports 2, 4 & 5):** Maps teaching assignments and semester course coordinators, gracefully handling unassigned slots via `LEFT JOIN` and `COALESCE`.
3. **Curriculum & Prerequisite Dependency Audit (Reports 3 & 8):** Verifies multi-semester prerequisite chains (`COURSE_PREREQUISITE` self-referencing joins).
4. **Control Completeness Check (Report 10):** Automated aggregation verifying that every academic section satisfies the program rule of **exactly 5 assigned modules**.

---

## Control Verification & Negative Testing (`/src/04_control_tests.sql`)
To simulate **IT Audit Control Testing**, negative test cases validate that preventive constraints actively reject anomalous transactions:
* **Test 1 (Temporal Violation):** Inserting a semester where `EndDate < StartDate` → *Rejected by `CHK_SEMESTER_Date`.*
* **Test 2 (Format Violation):** Inserting a student phone number with invalid length/characters → *Rejected by `CHK_STUDENT_Phone` (`REGEXP`).*
* **Test 3 (Referential Integrity Protection):** Attempting to delete `COURSE` `'MIS501'` while referenced as a prerequisite for `'MIS511'` → *Blocked by `FK_COURSE_PREREQUISITE_PREREQ` (`ON DELETE RESTRICT`).*
* **Test 4 (Graceful Audit Dereferencing):** Deleting an unassigned/departing faculty member → *Preserves `COURSE_COORDINATOR` history with `FacultyID = NULL` (`ON DELETE SET NULL`).*

---

## Repository Structure
```text
emba-relational-db-integrity-controls/
├── README.md
├── docs/
│   └── Project_Architecture_Report.pdf   # Full ERD, 3NF Normalization & MS Access implementation
└── src/
    ├── 01_schema_ddl.sql                 # 10 normalized tables with CHECK, REGEXP & FK policies
    ├── 02_seed_data.sql                  # Controlled multi-cohort test dataset (2024–2028)
    ├── 03_reporting_queries.sql          # 10 management & compliance SQL reports
    └── 04_control_tests.sql              # Negative audit test cases verifying constraint enforcement
```

---

## Quick Start
```bash
git clone https://github.com
cd emba-relational-db-integrity-controls
# Execute in MySQL 8.0+:
# 1. source src/01_schema_ddl.sql;
# 2. source src/02_seed_data.sql;
# 3. source src/03_reporting_queries.sql;
# 4. source src/04_control_tests.sql;
```
