SELECT 
    Instructors.InstructorName, 
    COUNT(Courses.CourseID) AS NumberOfCourses
FROM Instructors
JOIN Courses ON Instructors.InstructorID = Courses.InstructorID
GROUP BY Instructors.InstructorID, Instructors.InstructorName;

SELECT 
    Courses.CourseName, 
    SUM(Enrollments.TuitionFee) AS TotalRevenue
FROM Courses
JOIN Enrollments ON Courses.CourseID = Enrollments.CourseID
GROUP BY Courses.CourseID, Courses.CourseName;

SELECT 
    Students.StudentName, 
    COUNT(Enrollments.CourseID) AS NumberOfCourses
FROM Students
JOIN Enrollments ON Students.StudentID = Enrollments.StudentID
GROUP BY Students.StudentID, Students.StudentName, Enrollments.Semester
HAVING COUNT(Enrollments.CourseID) >= 3;

SELECT 
    Courses.CourseName, 
    AVG(Grades.ExamScore) AS AverageScore
FROM Courses
JOIN Enrollments ON Courses.CourseID = Enrollments.CourseID
JOIN Grades ON Enrollments.EnrollmentID = Grades.EnrollmentID
GROUP BY Courses.CourseID, Courses.CourseName
HAVING AVG(Grades.ExamScore) < 5.0;