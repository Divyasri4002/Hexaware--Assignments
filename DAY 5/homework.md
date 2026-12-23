# Day 5 – Database Fundamentals (SQL Server & MongoDB)
**Project:** Training Management System (TMS)

---

## Task 2 – Database Normalization

### 1. Problems in the Unnormalized Table
- **Multi-valued attribute:** `Attendance_Dates` stores comma-separated dates (`14-Dec, 15-Dec`), violating atomicity.
- **Data redundancy:** `Course` and `Trainer` repeat for every learner enrolled in the same course.
- **Update anomaly:** Updating Trainer `Bhavna` requires updating multiple rows.
- **Insertion anomaly:** Cannot add a new `Course` or `Trainer` until at least one learner enrolls.
- **Deletion anomaly:** Deleting learner `103` removes the only record of `Java` and trainer `Amit`.

### 2. First Normal Form (1NF) — Atomic Values
| Learner_ID | Learner_Name | Course | Trainer | Attendance_Date |
| :--- | :--- | :--- | :--- | :--- |
| 101 | Amit | Python | Bhavna | 14-Dec |
| 101 | Amit | Python | Bhavna | 15-Dec |
| 102 | Nisha | Python | Bhavna | 14-Dec |
| 102 | Nisha | Python | Bhavna | 16-Dec |
| 103 | Ravi | Java | Amit | 15-Dec |
| 103 | Ravi | Java | Amit | 16-Dec |

### 3. Second Normal Form (2NF) — Remove Partial Dependencies
- **Learner** (`Learner_ID` [PK], `Learner_Name`)
- **Course_Assignment** (`Course_ID` [PK], `Course_Name`, `Trainer_Name`)
- **Enrollment** (`Enrollment_ID` [PK], `Learner_ID` [FK], `Course_ID` [FK])
- **Attendance** (`Attendance_ID` [PK], `Enrollment_ID` [FK], `Attendance_Date`)

### 4. Third Normal Form (3NF) — Remove Transitive Dependencies
- **Learner** (`Learner_ID` [PK], `Learner_Name`)
- **Trainer** (`Trainer_ID` [PK], `Trainer_Name`)
- **Course** (`Course_ID` [PK], `Course_Name`)
- **Batch** (`Batch_ID` [PK], `Course_ID` [FK], `Trainer_ID` [FK])
- **Enrollment** (`Enrollment_ID` [PK], `Learner_ID` [FK], `Batch_ID` [FK])
- **Attendance** (`Attendance_ID` [PK], `Enrollment_ID` [FK], `Attendance_Date`, `Status`)

### 5. Entity Relationship Diagram (ERD — Save Diagram as `ERD.png` or PDF)
```text
[Learner] 1 ──── * [Enrollment] * ──── 1 [Batch] * ──── 1 [Course]
                         │                  │
                         │ 1                │ *
                         │                  └──── 1 [Trainer]
                         ├── * [Attendance]
                         └── * [Assessment_Score]