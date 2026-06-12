<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@page import="com.erp.dao.StudentDAO"%>
<%@page import="com.erp.dao.FacultyDAO"%>
<%@page import="com.erp.dao.SubjectDAO"%>
<%@page import="com.erp.dao.AttendanceDAO"%>

<%
String user = (String)session.getAttribute("user");

if(user == null){
    response.sendRedirect("login.jsp");
    return;
}

StudentDAO sd = new StudentDAO();
FacultyDAO fd = new FacultyDAO();
SubjectDAO subd = new SubjectDAO();
AttendanceDAO ad = new AttendanceDAO();

int totalStudents = sd.getStudentCount();
int totalFaculty = fd.getFacultyCount();
int totalSubjects = subd.getSubjectCount();

double percentage = ad.getAttendancePercentage(101);
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>College ERP Dashboard</title>
</head>
<body>

<h1>Welcome to College ERP Dashboard</h1>

<h3>Welcome, <%= user %></h3>

<hr>

<h2>Dashboard Statistics</h2>

<p>Total Students : <%= totalStudents %></p>

<p>Total Faculty : <%= totalFaculty %></p>

<p>Total Subjects : <%= totalSubjects %></p>

<p>Attendance Percentage : <%= String.format("%.2f", percentage) %>%</p>

<hr>

<a href="addStudent.jsp">Add Student</a>
<br><br>

<a href="ViewStudentServlet">View Students</a>
<br><br>

<a href="addFaculty.jsp">Add Faculty</a>
<br><br>

<a href="ViewFacultyServlet">View Faculty</a>
<br><br>

<a href="addAttendance.jsp">Mark Attendance</a>
<br><br>

<a href="ViewAttendanceServlet">View Attendance</a>
<br><br>

<a href="addFee.jsp">Fee Management</a>
<br><br>

<a href="ViewFeeServlet">View Fees</a>
<br><br>

<a href="addSubject.jsp">Add Subject</a>
<br><br>

<a href="ViewSubjectServlet">View Subjects</a>
<br><br>

<a href="addExam.jsp">Add Exam</a>
<br><br>

<a href="addMarks.jsp">Marks Entry</a>
<br><br>

<a href="ViewMarksServlet">View Results</a>
<br><br>

<a href="searchStudent.jsp">Search Student</a>
<br><br>

<a href="result.jsp">Generate Result</a>
<br><br>

<a href="addAssignment.jsp">Add Assignment</a>
<br><br>

<a href="ViewAssignmentServlet">View Assignments</a>
<br><br>

<a href="addNotice.jsp">Add Notice</a>
<br><br>

<a href="ViewNoticeServlet">View Notices</a>
<br><br>

<a href="addBook.jsp">Library Management</a>
<br><br>

<a href="ViewBookServlet">View Books</a>
<br><br>

<a href="issueBook.jsp">Issue Book</a>
<br><br>

<a href="ViewIssuedBooksServlet">View Issued Books</a>
<br><br>

<a href="returnBook.jsp">Return Book</a>
<br><br><br>
<br><br>

<a href="attendanceReport.jsp">
Attendance Report
</a>
<a href="LogoutServlet">Logout</a>

</body>
</html>