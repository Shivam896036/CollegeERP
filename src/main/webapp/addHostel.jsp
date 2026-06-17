<!DOCTYPE html>
<html>
<head>
<title>Add Hostel</title>
</head>
<body>

<h2>Hostel Management</h2>

<form action="AddHostelServlet" method="post">

Student Name:
<input type="text" name="studentName">

<br><br>

Hostel Name:
<input type="text" name="hostelName">

<br><br>

Room No:
<input type="text" name="roomNo">

<br><br>

Fee Status:
<select name="feeStatus">
    <option>Paid</option>
    <option>Pending</option>
</select>

<br><br>

<input type="submit" value="Save">

</form>

</body>
</html>