# Day 4 – Homework Assignment: Training Management System (TMS)
**Project:** Training Management System (TMS)
**Methodology:** Agile Scrum | **Tool:** JIRA

---

## Task 1: Complete Sprint 1 Backlog (JIRA Update Summary)

### Sprint 1 Goal
> **"Deliver core TMS features: learner registration & search, course creation, and duplicate-free enrollment."**

### Sprint 1 Selected Stories, Story Points & Technical Tasks (Total: 16 Points)
| Key | User Story | Points | Technical Task Breakdown |
| :--- | :--- | :--- | :--- |
| **TMS-8** | Register New Learner | **5** | 1. Design `Learner` table/model<br>2. Build registration form & validation<br>3. Write unit tests & verify save confirmation |
| **TMS-9** | Search Learner by ID | **3** | 1. Implement ID lookup logic<br>2. Add *"Learner not found"* handling<br>3. Test valid & invalid IDs |
| **TMS-10** | Create New Course | **3** | 1. Design `Course` model (title, category, prerequisite)<br>2. Build create/save flow<br>3. Verify course appears in catalog |
| **TMS-14** | Enroll Learner in Course | **5** | 1. Add unique composite constraint `(Learner_ID, Course_ID)`<br>2. Build enrollment validation<br>3. Test duplicate enrollment block |

### Dependencies & Possible Impediments
- **Dependencies:**
  - `TMS-9` (Search Learner) and `TMS-14` (Enroll Learner) depend on `TMS-8` (Register New Learner).
  - `TMS-14` (Enroll Learner) depends on `TMS-10` (Create New Course).
- **Possible Impediments:**
  - SQL Server database access unavailability blocking persistence testing.
  - Unclear duplicate-enrollment error message requirements from the Product Owner.

---

## Task 2: Enrollment Management – User Stories (3 Stories)

### **US-EN-01: Enroll a Learner into a Course**
- **User Story:** As a **Training Coordinator**, I want to **enroll a registered learner into an active course batch**, so that **the learner can attend training and be tracked in the roster**.
- **Acceptance Criteria (Given–When–Then):**
  1. **Given** Learner `101` is registered and Course `Python` has an open batch, **When** I submit the enrollment request, **Then** the system creates the enrollment record and confirms success.
  2. **Given** an unregistered Learner ID (`999`) is entered, **When** I try to enroll them, **Then** the system blocks the request and displays *"Learner does not exist."*
- **INVEST Review:** Pass (Independent, Negotiable, Valuable, Estimable, Small, Testable).
- **MoSCoW Priority:** **Must Have** | **Story Points:** **3**

### **US-EN-02: Prevent Duplicate Enrollment**
- **User Story:** As a **Training Coordinator**, I want the system to **automatically block duplicate enrollments for the same learner and course**, so that **batch rosters and headcount reports stay accurate**.
- **Acceptance Criteria (Given–When–Then):**
  1. **Given** Learner `101` is already enrolled in `Python`, **When** I attempt to enroll Learner `101` in `Python` again, **Then** the system rejects the request with *"Learner is already enrolled in this course."*
  2. **Given** Learner `101` is enrolled in `Python`, **When** I enroll Learner `101` in a different course (`SQL`), **Then** the system allows the enrollment and saves the record.
- **INVEST Review:** Pass.
- **MoSCoW Priority:** **Must Have** | **Story Points:** **3**

### **US-EN-03: View Learner Enrollment Details**
- **User Story:** As an **Administrator**, I want to **view a learner's enrolled courses, batch details, and enrollment dates**, so that **I can answer learner queries quickly without checking multiple spreadsheets**.
- **Acceptance Criteria (Given–When–Then):**
  1. **Given** Learner `101` has one or more active enrollments, **When** I open their enrollment details, **Then** all enrolled courses, batch names, and dates are displayed.
  2. **Given** Learner `102` has no enrollments yet, **When** I open their enrollment details, **Then** the system displays *"No active enrollments found."*
- **INVEST Review:** Pass.
- **MoSCoW Priority:** **Should Have** | **Story Points:** **2**

---

## Task 3: Attendance Management – User Stories (3 Stories)

### **US-AT-01: Record Daily Attendance**
- **User Story:** As a **Trainer**, I want to **record daily attendance (Present/Absent or %) for each learner in my batch**, so that **attendance is logged digitally instead of on paper**.
- **Acceptance Criteria (Given–When–Then):**
  1. **Given** an active batch and valid session date, **When** I mark attendance and click Save, **Then** the attendance record is stored with the date and batch ID.
  2. **Given** an invalid percentage (`< 0` or `> 100`) is entered, **When** I submit the form, **Then** the system blocks saving and shows *"Attendance must be between 0 and 100."*
- **INVEST Review:** Pass.
- **MoSCoW Priority:** **Must Have** | **Story Points:** **3**

### **US-AT-02: Update Attendance Records**
- **User Story:** As a **Trainer**, I want to **edit an existing attendance record to fix entry mistakes**, so that **learner attendance percentages remain accurate**.
- **Acceptance Criteria (Given–When–Then):**
  1. **Given** an attendance record exists for Learner `101` on `2026-12-20`, **When** I update the status from `Absent` to `Present` and save, **Then** the updated status is saved and reflected in totals.
  2. **Given** I attempt to save an empty or invalid attendance value during an update, **When** I submit the edit, **Then** the system rejects the change and keeps the previous valid record.
- **INVEST Review:** Pass.
- **MoSCoW Priority:** **Should Have** | **Story Points:** **2**

### **US-AT-03: View Attendance Reports**
- **User Story:** As an **Administrator**, I want to **view a batch-wise attendance summary report showing each learner's attendance percentage**, so that **I can identify low-attendance learners early**.
- **Acceptance Criteria (Given–When–Then):**
  1. **Given** attendance data exists for Batch `B1`, **When** I open the Attendance Report, **Then** the system displays each learner's present days, total days, and calculated percentage.
  2. **Given** no attendance has been recorded for Batch `B2`, **When** I request its report, **Then** the system displays *"No attendance records available."*
- **INVEST Review:** Pass.
- **MoSCoW Priority:** **Should Have** | **Story Points:** **3**

---

## Task 4: Scrum Simulation Documentation

### A. Impediment Log
- **Scenario:** SQL Server database access is unavailable.
- **Impediment Description:** Developers cannot connect to the SQL Server instance to create tables or test database-backed CRUD operations.
- **Impact on Sprint Goal:** Delays integration testing for `TMS-8` (Register Learner), `TMS-9` (Search Learner), and `TMS-14` (Enroll Learner), putting the 16-point Sprint 1 Goal at risk.
- **Person Responsible for Coordinating Resolution:** Scrum Master (escalates to IT/DBA team).
- **Action Taken:** Escalated ticket to IT/DBA team with urgent priority; developers temporarily switched to in-memory mock data/JSON to keep UI and validation logic moving.
- **Current Status:** **Open / In Progress** (awaiting DBA firewall & credential provisioning).

### B. Sprint Retrospective
- **What went well?**
  - Clear Product Vision and well-structured Epics made backlog creation smooth.
  - All 10 User Stories were sized using Fibonacci Story Points and tracked properly in JIRA.
  - Duplicate enrollment logic was caught early during Acceptance Criteria writing.
- **What did not go well?**
  - Database access was not verified before Sprint 1 started, causing an avoidable blocker.
  - Some initial stories were slightly broad and had to be refined mid-planning.
- **What should be improved?**
  - Environment setup and access checks should happen before Sprint Planning.
  - Break stories into smaller technical tasks during Sprint Planning so progress is clearer on the board.
- **Actionable Improvement Items (2):**
  1. **Add an Environment Readiness Check to DoR:** Verify DB credentials and repo access for all team members at least 24 hours before Sprint 1 begins.
  2. **Enforce Sub-Task Creation in JIRA:** Every story `>= 3` points must have at least 2–3 technical tasks before moving to *In Progress*.

### C. Mid-Sprint Change (Course Waitlist Management)
- **Scenario:** The Product Owner requests **Course Waitlist Management** during the active Sprint.
- **How should the team handle it?** Do **not** silently add it to Sprint 1. Add it to the **Product Backlog**, refine it during Backlog Refinement, estimate it in Story Points, and prioritize it for **Sprint 2** (unless the PO agrees to swap out an equal-sized story not yet started).
- **Who should discuss the change?** The **Product Owner**, **Scrum Master**, and **Developers** (Scrum Team).
- **How will the team protect the Sprint Goal?** Keep the team focused on the committed 16-point Sprint 1 scope (`TMS-8`, `TMS-9`, `TMS-10`, `TMS-14`) and avoid scope creep mid-sprint.

---

## Task 5: Agile and DevOps

### Continuous Integration (CI) & Continuous Delivery (CD)
- **Continuous Integration (CI):** Developers frequently merge code changes into a shared Git repository, triggering automated builds, linting, and unit tests to catch bugs early.
- **Continuous Delivery (CD):** Automatically packages and deploys verified code builds to staging/production-ready environments so working software can be released reliably at any time.

### 3 Activities That Can Be Automated in TMS
1. **Unit & Validation Testing:** Automatically test duplicate enrollment blocking, attendance `0–100%` bounds, and learner ID lookup.
2. **Code Linting & Formatting:** Automatically check Python/JS code style (e.g., `flake8` / `ESLint`) on every push.
3. **Build & Deployment:** Automatically build and deploy the updated TMS app to a staging server after merging to `main`.

### Mapping Definition of Done (DoD) to CI/CD Stages
| CI/CD Stage | Definition of Done (DoD) Criterion |
| :--- | :--- |
| **Code Commit** | Changes are committed cleanly to a feature branch with a clear message linked to the JIRA key (e.g., `TMS-8`). |
| **Linting** | Code passes all automated style, formatting, and static analysis checks with zero critical errors. |
| **Unit Testing** | All automated unit tests (happy paths + edge cases) pass successfully with no regressions. |
| **Code Review** | Pull Request is reviewed and approved by at least one peer developer against Acceptance Criteria. |
| **Merge** | Code is merged into the main branch, pipeline stays green, and the JIRA ticket is ready to move to **Done**. |

---

## Task 6: Distributed Agile Teams

### Asynchronous Daily Stand-up Update
- **Yesterday:** Completed `TMS-8` learner registration form UI and wrote validation logic for required fields.
- **Today:** Starting `TMS-9` search-by-ID logic and adding unit tests for missing learner ID (`999`).
- **Blockers:** SQL Server access is still unavailable (tracked in Impediment Log); using mock data temporarily.

### Two Differences Between Live and Asynchronous Stand-ups
1. **Timing & Flexibility:** Live stand-ups require everyone to join at the same time (hard across time zones), while asynchronous updates let team members post at their own working hours.
2. **Communication Depth:** Live stand-ups allow instant back-and-forth clarification and quick blocker resolution, whereas asynchronous stand-ups provide a written record with fewer meeting interruptions.

---

## Task 7: Interview Preparation

1. **What is Sprint Planning?** A Scrum event at the start of a Sprint where the Scrum Team defines the **Sprint Goal**, selects high-priority Product Backlog items, and plans how to deliver them.
2. **What is the purpose of Daily Scrum?** A short 15-minute sync for Developers to inspect progress toward the Sprint Goal, adapt the day's plan, and surface blockers early.
3. **What happens during Backlog Refinement?** The team reviews upcoming Product Backlog items, clarifies Acceptance Criteria, splits large stories, checks dependencies, and estimates Story Points.
4. **Difference between Sprint Review and Sprint Retrospective?** **Sprint Review** inspects the *product* increment with stakeholders to gather feedback; **Sprint Retrospective** inspects the *process and teamwork* to plan improvements for the next Sprint.
5. **What is an impediment?** Any obstacle, blocker, or dependency that slows down or stops the team from achieving the Sprint Goal (e.g., missing database access).
6. **How is Sprint Velocity calculated?** The total **Story Points** of all *fully completed* (**Done**) User Stories in a Sprint (averaged across recent Sprints for forecasting).
7. **What does a Burndown Chart show?** Remaining work (Story Points) on the Y-axis versus time (days in Sprint) on the X-axis, comparing actual progress to the ideal burn line.
8. **What happens when a new requirement arrives during a Sprint?** It is added to the Product Backlog for prioritization in a future Sprint unless the Product Owner negotiates swapping out an unstarted story of similar size without harming the Sprint Goal.
9. **What is Continuous Integration (CI)?** The practice of frequently merging code into a shared repository where automated builds and tests run to detect integration issues early.
10. **How does Agile support DevOps?** Agile breaks work into small, deliverable increments with frequent feedback; DevOps automates the build, test, and deployment pipeline so those increments reach users fast and reliably.