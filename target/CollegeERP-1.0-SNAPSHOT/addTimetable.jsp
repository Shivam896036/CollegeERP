<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Timetable Management</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>

body{
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#1CB5E0,#000851);
    font-family:'Segoe UI',sans-serif;
}

.timetable-card{

    width:750px;

    background:rgba(255,255,255,0.15);

    backdrop-filter:blur(15px);

    border-radius:25px;

    padding:40px;

    color:white;

    box-shadow:0 10px 35px rgba(0,0,0,0.35);

    animation:slideUp .8s ease;
}

@keyframes slideUp{
    from{
        opacity:0;
        transform:translateY(20px);
    }
    to{
        opacity:1;
        transform:translateY(0);
    }
}

.icon{
    text-align:center;
    font-size:70px;
    margin-bottom:10px;
}

h2{
    text-align:center;
    margin-bottom:10px;
    font-weight:bold;
}

.subtitle{
    text-align:center;
    margin-bottom:25px;
    color:#f0f0f0;
}

.form-control,
.form-select{
    border-radius:12px;
    padding:12px;
}

.info-box{
    background:rgba(255,255,255,0.15);
    padding:12px;
    border-radius:12px;
    text-align:center;
    margin-bottom:20px;
}

.btn-save{

    width:100%;

    padding:14px;

    border:none;

    border-radius:12px;

    font-size:18px;

    font-weight:bold;

    transition:.3s;
}

.btn-save:hover{

    transform:translateY(-3px);

    box-shadow:0 5px 15px rgba(255,255,255,.4);
}

</style>

</head>

<body>

<div class="timetable-card">

    <div class="icon">
        <i class="fas fa-calendar-alt"></i>
    </div>

    <h2>Timetable Management</h2>

    <div class="subtitle">
        Create and Manage Class Schedules
    </div>

    <div class="info-box">
        Configure subjects, faculty, day and time slots
    </div>

    <form action="AddTimetableServlet" method="post">

        <div class="mb-3">
            <label class="form-label">
                Subject Name
            </label>

            <input type="text"
                   name="subjectName"
                   class="form-control"
                   placeholder="Enter Subject Name"
                   required>
        </div>

        <div class="mb-3">
            <label class="form-label">
                Faculty Name
            </label>

            <input type="text"
                   name="facultyName"
                   class="form-control"
                   placeholder="Enter Faculty Name"
                   required>
        </div>

        <div class="mb-3">
            <label class="form-label">
                Day
            </label>

            <select name="dayName" class="form-select">

                <option>Monday</option>
                <option>Tuesday</option>
                <option>Wednesday</option>
                <option>Thursday</option>
                <option>Friday</option>
                <option>Saturday</option>

            </select>
        </div>

        <div class="mb-4">
            <label class="form-label">
                Time Slot
            </label>

            <input type="text"
                   name="timeSlot"
                   class="form-control"
                   placeholder="10:00 AM - 11:00 AM"
                   required>
        </div>

        <button type="submit"
                class="btn btn-light btn-save">

            <i class="fas fa-save"></i>
            Save Timetable

        </button>

    </form>

</div>

</body>
</html>