<%@page import="com.erp.model.Timetable"%>

<%
Timetable t = (Timetable)request.getAttribute("timetable");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Timetable</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>

body{
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#0F2027,#203A43,#2C5364);
    font-family:'Segoe UI',sans-serif;
    padding:30px;
}

.timetable-card{

    width:850px;

    background:rgba(255,255,255,0.15);

    backdrop-filter:blur(18px);

    border-radius:30px;

    padding:40px;

    color:white;

    box-shadow:0 15px 40px rgba(0,0,0,.35);

    animation:fadeIn .8s ease;
}

@keyframes fadeIn{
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
    font-size:80px;
    margin-bottom:10px;
}

h2{
    text-align:center;
    font-weight:bold;
    margin-bottom:10px;
}

.subtitle{
    text-align:center;
    margin-bottom:25px;
    color:#f1f1f1;
}

.info-box{
    background:rgba(255,255,255,0.15);
    padding:12px;
    border-radius:12px;
    text-align:center;
    margin-bottom:25px;
}

.form-control,
.form-select{
    border-radius:12px;
    padding:12px;
}

.btn-update{

    width:100%;

    padding:14px;

    border:none;

    border-radius:12px;

    font-size:18px;

    font-weight:bold;

    transition:.3s;
}

.btn-update:hover{

    transform:translateY(-3px);

    box-shadow:0 5px 15px rgba(255,255,255,.4);
}

</style>

</head>

<body>

<div class="timetable-card">

    <div class="icon">
        <i class="fas fa-calendar-days"></i>
    </div>

    <h2>Timetable Management</h2>

    <div class="subtitle">
        Update Class Schedule Information
    </div>

    <div class="info-box">
        Modify subject, faculty, day and lecture timings
    </div>

    <form action="UpdateTimetableServlet" method="post">

        <input type="hidden"
               name="id"
               value="<%=t.getTimetableId()%>">

        <div class="row">

            <div class="col-md-6 mb-3">

                <label class="form-label">
                    Subject Name
                </label>

                <input type="text"
                       name="subjectName"
                       class="form-control"
                       value="<%=t.getSubjectName()%>"
                       required>

            </div>

            <div class="col-md-6 mb-3">

                <label class="form-label">
                    Faculty Name
                </label>

                <input type="text"
                       name="facultyName"
                       class="form-control"
                       value="<%=t.getFacultyName()%>"
                       required>

            </div>

        </div>

        <div class="row">

            <div class="col-md-6 mb-3">

                <label class="form-label">
                    Day
                </label>

                <select name="dayName" class="form-select">

                    <option value="Monday" <%= "Monday".equals(t.getDayName()) ? "selected" : "" %>>Monday</option>
                    <option value="Tuesday" <%= "Tuesday".equals(t.getDayName()) ? "selected" : "" %>>Tuesday</option>
                    <option value="Wednesday" <%= "Wednesday".equals(t.getDayName()) ? "selected" : "" %>>Wednesday</option>
                    <option value="Thursday" <%= "Thursday".equals(t.getDayName()) ? "selected" : "" %>>Thursday</option>
                    <option value="Friday" <%= "Friday".equals(t.getDayName()) ? "selected" : "" %>>Friday</option>
                    <option value="Saturday" <%= "Saturday".equals(t.getDayName()) ? "selected" : "" %>>Saturday</option>

                </select>

            </div>

            <div class="col-md-6 mb-4">

                <label class="form-label">
                    Time Slot
                </label>

                <input type="text"
                       name="timeSlot"
                       class="form-control"
                       value="<%=t.getTimeSlot()%>"
                       placeholder="10:00 AM - 11:00 AM"
                       required>

            </div>

        </div>

        <button type="submit"
                class="btn btn-light btn-update">

            <i class="fas fa-clock-rotate-left"></i>
            Update Timetable

        </button>

    </form>

</div>

</body>
</html>