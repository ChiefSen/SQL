select first_name, last_name 
from student_set;

select first_name, last_name, grade_level
from student_set
where grade_level = 12;

select course_name, credits 
from courses_set;

select first_name, last_name, department
from teacher_set;

select course_name, period
from courses_set
where period = 1;

select student_set.first_name, student_set.last_name,  courses_set.course_name
from student_set, enroll_set, courses_set
where student_set.student_id = enroll_set.student_id and enroll_set.course_id = courses_set.course_id;

select teacher_set.first_name, teacher_set.last_name, courses_set.teacher_id, courses_set.course_name
from teacher_set, courses_set
where teacher_set.teacher_id = courses_set.teacher_id;

select student_set.first_name, student_set.last_name, enroll_set. grade
from student_set, enroll_set
where student_set.student_id = enroll_set.student_id;

select student_set.first_name, student_set.last_name, enroll_set.semester
from student_set, enroll_set
where student_set.student_id = enroll_set.student_id;

select course_name, max_students
from courses_set;

select student_set.first_name, student_set.last_name, count(courses_set.course_id) as course_amount
from student_set, enroll_set, courses_set
where student_set.student_id = enroll_set.student_id and enroll_set.course_id = courses_set.course_id
group by student_set.first_name, student_set.last_name;

select teacher_set.first_name, teacher_set.last_name, courses_set.course_name, count(courses_set.max_students) as student_amount
from teacher_set, courses_set, enroll_set, student_set
where teacher_set.teacher_id = courses_set.teacher_id and courses_set.course_id = enroll_set.course_id and enroll_set.student_id = student_set.student_id
group by teacher_set.first_name, teacher_set.last_name, courses_set.course_name
limit 1;



