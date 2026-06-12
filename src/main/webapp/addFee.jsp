<!DOCTYPE html>
<html>
<head>
<title>Add Fee</title>
</head>
<body>

<h2>Fee Entry</h2>

<form action="AddFeeServlet" method="post">

Student ID:
<input type="number" name="studentId">

<br><br>

Amount:
<input type="number" step="0.01" name="amount">

<br><br>

Fee Date:
<input type="date" name="feeDate">

<br><br>

Status:
<select name="status">
    <option>Paid</option>
    <option>Pending</option>
</select>

<br><br>

<input type="submit" value="Save Fee">

</form>

</body>
</html>