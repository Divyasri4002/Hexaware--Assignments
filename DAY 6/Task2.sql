use TMS_Training_DB;

select
    C.Course_Name,
    B.Batch_Name,
    count(distinct E.Learner_ID) as TotalLearners,
    sum(case
        when A.Status = 'Present' then 1
        else 0
    end) as TotalPresent,
    sum(case
        when A.Status = 'Absent' then 1
        else 0
    end) as TotalAbsent
from Course C
inner join Batch B
on C.Course_ID = B.Course_ID
left join Enrollment E
on B.Batch_ID = E.Batch_ID
left join Attendance A
on E.Enrollment_ID = A.Enrollment_ID
group by C.Course_Name, B.Batch_Name;