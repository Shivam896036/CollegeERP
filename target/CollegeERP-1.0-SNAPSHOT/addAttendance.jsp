<!DOCTYPE html>
<html>
<head>
<title>Attendance</title>
</head>
<body>

<h2>Mark Attendance</h2>

<form action="AddAttendanceServlet" method="post">

Student ID:
<input type="number" name="studentId">

<br><br>

Date:
<input type="date" name="attendanceDate">

<br><br>

Status:

<select name="status">
<option>Present</option>
<option>Absent</option>
</select>

<br><br>

<input type="submit" value="Save Attendance">

</form>

</body>
</html>