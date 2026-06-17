<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Attendance Management</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>

body{
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#11998e,#38ef7d);
    font-family:'Segoe UI',sans-serif;
}

.attendance-card{

    width:550px;

    background:rgba(255,255,255,0.15);

    backdrop-filter:blur(15px);

    border-radius:25px;

    padding:35px;

    color:white;

    box-shadow:0 10px 30px rgba(0,0,0,0.3);
}

.attendance-card h2{
    text-align:center;
    margin-bottom:25px;
    font-weight:bold;
}

.form-control,
.form-select{
    border-radius:12px;
    padding:12px;
}

.btn-save{
    width:100%;
    border:none;
    border-radius:12px;
    padding:12px;
    font-size:18px;
    font-weight:bold;
    transition:.3s;
}

.btn-save:hover{
    transform:scale(1.03);
}

.icon{
    font-size:40px;
    text-align:center;
    display:block;
    margin-bottom:10px;
}

</style>

</head>

<body>

<div class="attendance-card">

    <div class="icon">
        <i class="fas fa-calendar-check"></i>
    </div>

    <h2>Mark Attendance</h2>

    <form action="AddAttendanceServlet" method="post">

        <div class="mb-3">
            <label class="form-label">
                Student ID
            </label>

            <input type="number"
                   name="studentId"
                   class="form-control"
                   placeholder="Enter Student ID"
                   required>
        </div>

        <div class="mb-3">
            <label class="form-label">
                Attendance Date
            </label>

            <input type="date"
                   name="attendanceDate"
                   class="form-control"
                   required>
        </div>

        <div class="mb-4">
            <label class="form-label">
                Status
            </label>

            <select name="status"
                    class="form-select">

                <option value="Present">
                    ? Present
                </option>

                <option value="Absent">
                    ? Absent
                </option>

            </select>
        </div>

        <button type="submit"
                class="btn btn-light btn-save">

            <i class="fas fa-save"></i>
            Save Attendance

        </button>

    </form>

</div>

</body>
</html>