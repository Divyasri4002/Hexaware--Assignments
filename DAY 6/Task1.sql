use TMS_Training_DB;
select
    L.Learner_Name,
    B.Batch_Name
from Learner L
inner join Enrollment E
on L.Learner_ID = E.Learner_ID
inner join Batch B
on E.Batch_ID = B.Batch_ID;

select
    B.Batch_Name,
    C.Course_Name,
    T.Trainer_Name
from Batch B
inner join Course C
on B.Course_ID = C.Course_ID
inner join Trainer T
on B.Trainer_ID = T.Trainer_ID;

select
    L.Learner_ID,
    L.Learner_Name,
    E.Enrollment_ID
from Learner L
left join Enrollment E
on L.Learner_ID = E.Learner_ID
where E.Enrollment_ID is null;

select
    C.Course_ID,
    C.Course_Name,
    B.Batch_Name
from Course C
left join Batch B
on C.Course_ID = B.Course_ID;

select
    B.Batch_Name,
    L.Learner_Name
from Batch B
left join Enrollment E
on B.Batch_ID = E.Batch_ID
left join Learner L
on E.Learner_ID = L.Learner_ID;

select
    B.Batch_Name,
    count(distinct E.Learner_ID) as Total_Learners
from Batch B
left join Enrollment E
on B.Batch_ID = E.Batch_ID
group by B.Batch_ID, B.Batch_Name;

select
    L.Learner_Name,
    A.Attendance_Date,
    A.Status
from Learner L
inner join Enrollment E
on L.Learner_ID = E.Learner_ID
inner join Attendance A
on E.Enrollment_ID = A.Enrollment_ID
where A.Status = 'Absent';
