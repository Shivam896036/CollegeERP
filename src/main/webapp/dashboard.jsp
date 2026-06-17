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
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>College ERP Dashboard</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        body { font-family: 'Poppins', sans-serif; background-color: #f4f7f6; color: #333; }
        .navbar-brand-custom { font-weight: 700; color: white !important; letter-spacing: 0.5px; }
        .main-navbar { background: linear-gradient(135deg, #141e30, #243b55); box-shadow: 0 4px 12px rgba(0,0,0,0.1); }
        
        /* Stats Dashboard Cards Framework */
        .stat-card { border: none; border-radius: 16px; background: white; transition: all 0.3s ease; box-shadow: 0 4px 20px rgba(0,0,0,0.02); overflow: hidden; position: relative; }
        .stat-card:hover { transform: translateY(-4px); box-shadow: 0 8px 25px rgba(0,0,0,0.06); }
        .stat-icon-wrapper { width: 55px; height: 55px; border-radius: 12px; display: flex; align-items: center; justify-content: center; font-size: 1.5rem; }
        
        /* Grid Categories Container */
        .section-title { font-size: 1.1rem; font-weight: 600; color: #495057; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 1.25rem; display: flex; align-items: center; gap: 8px; }
        .module-grid-box { background: white; border-radius: 16px; padding: 1.5rem; box-shadow: 0 4px 20px rgba(0,0,0,0.02); height: 100%; border: 1px solid rgba(0,0,0,0.03); }
        
        /* Corporate Link Controls Layout */
        .btn-erp-node { display: inline-flex; align-items: center; justify-content: center; font-weight: 500; font-size: 0.85rem; border-radius: 30px; padding: 0.5rem 1.25rem; transition: all 0.2s ease; margin-bottom: 0.5rem; border: 1px solid transparent; width: 100%; text-align: left; justify-content: flex-start; gap: 8px; }
        .btn-erp-add { background-color: #eef2f7; color: #333; }
        .btn-erp-add:hover { background-color: #141e30; color: white; }
        .btn-erp-view { background-color: rgba(13, 110, 253, 0.06); color: #0d6efd; }
        .btn-erp-view:hover { background-color: #0d6efd; color: white; }
        
        /* Attendance Premium Segment */
        .progress-custom { height: 10px; border-radius: 10px; background-color: #e9ecef; }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg main-navbar navbar-dark py-3 mb-4">
    <div class="container">
        <a class="navbar-brand navbar-brand-custom" href="#"><i class="fa-solid fa-graduation-cap me-2 text-info"></i>COLLEGE ERP SUITE</a>
        <div class="d-flex align-items-center ms-auto">
            <span class="text-white-50 me-3 small"><i class="fa-regular fa-user-circle me-1"></i>Welcome, <strong class="text-white"><%= user %></strong></span>
            <a class="btn btn-sm btn-outline-danger rounded-pill px-3 fw-medium" href="LogoutServlet"><i class="fa-solid fa-power-off me-1"></i> Logout</a>
        </div>
    </div>
</nav>

<div class="container pb-5">

    <div class="row g-4 mb-4 text-start">
        <div class="col-md-4">
            <div class="card stat-card p-3">
                <div class="d-flex align-items-center justify-content-between">
                    <div>
                        <p class="text-muted small fw-medium mb-1">Total Enrolled Students</p>
                        <h2 class="fw-bold text-dark mb-0"><%= totalStudents %></h2>
                    </div>
                    <div class="stat-icon-wrapper bg-primary bg-opacity-10 text-primary">
                        <i class="fa-solid fa-user-graduate"></i>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card stat-card p-3">
                <div class="d-flex align-items-center justify-content-between">
                    <div>
                        <p class="text-muted small fw-medium mb-1">Active Faculty Staff</p>
                        <h2 class="fw-bold text-dark mb-0"><%= totalFaculty %></h2>
                    </div>
                    <div class="stat-icon-wrapper bg-success bg-opacity-10 text-success">
                        <i class="fa-solid fa-user-tie"></i>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card stat-card p-3">
                <div class="d-flex align-items-center justify-content-between">
                    <div>
                        <p class="text-muted small fw-medium mb-1">Mapped Curriculum Units</p>
                        <h2 class="fw-bold text-dark mb-0"><%= totalSubjects %></h2>
                    </div>
                    <div class="stat-icon-wrapper bg-warning bg-opacity-10 text-warning">
                        <i class="fa-solid fa-book-bookmark"></i>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <div class="card stat-card p-4 mb-5 text-start">
        <div class="row align-items-center">
            <div class="col-md-4 mb-3 mb-md-0">
                <h5 class="fw-bold text-dark mb-1"><i class="fa-solid fa-chart-simple me-2 text-secondary"></i>Attendance Ledger Summary</h5>
                <p class="text-muted small mb-0">Live aggregated institutional synchronization index</p>
            </div>
            <div class="col-md-8">
                <div class="d-flex justify-content-between align-items-center mb-2">
                    <span class="text-secondary fw-semibold small">Average Threshold Level</span>
                    <span class="badge bg-dark bg-gradient rounded-pill"><%= percentage %> %</span>
                </div>
                <div class="progress progress-custom">
                    <div class="progress-bar bg-success bg-gradient" role="progressbar" style="width: <%= percentage %>%" aria-valuenow="<%= percentage %>" aria-valuemin="0" aria-valuemax="100"></div>
                </div>
            </div>
        </div>
    </div>

    <div class="row g-4 text-start">
        
        <div class="col-lg-4 col-md-6">
            <div class="module-grid-box">
                <h6 class="section-title"><i class="fa-solid fa-university text-primary"></i>Academics Matrix</h6>
                <div class="row g-2">
                    <div class="col-6"><a class="btn-erp-node btn-erp-add" href="addStudent.jsp"><i class="fa-solid fa-plus-circle"></i> + Student</a></div>
                    <div class="col-6"><a class="btn-erp-node btn-erp-view" href="ViewStudentServlet"><i class="fa-solid fa-eye"></i> View Students</a></div>
                    <div class="col-6"><a class="btn-erp-node btn-erp-add" href="addFaculty.jsp"><i class="fa-solid fa-plus-circle"></i> + Faculty</a></div>
                    <div class="col-6"><a class="btn-erp-node btn-erp-view" href="ViewFacultyServlet"><i class="fa-solid fa-eye"></i> View Faculty</a></div>
                    <div class="col-6"><a class="btn-erp-node btn-erp-add" href="addSubject.jsp"><i class="fa-solid fa-plus-circle"></i> + Subject</a></div>
                    <div class="col-6"><a class="btn-erp-node btn-erp-view" href="ViewSubjectServlet"><i class="fa-solid fa-eye"></i> View Subjects</a></div>
                </div>
            </div>
        </div>

        <div class="col-lg-4 col-md-6">
            <div class="module-grid-box">
                <h6 class="section-title"><i class="fa-solid fa-sliders text-success"></i>Operational Logs</h6>
                <div class="row g-2">
                    <div class="col-6"><a class="btn-erp-node btn-erp-add" href="addAttendance.jsp"><i class="fa-solid fa-calendar-check"></i> + Roll Call</a></div>
                    <div class="col-6"><a class="btn-erp-node btn-erp-view" href="ViewAttendanceServlet"><i class="fa-solid fa-eye"></i> Attendance</a></div>
                    <div class="col-6"><a class="btn-erp-node btn-erp-add" href="addFee.jsp"><i class="fa-solid fa-indian-rupee-sign"></i> + Collect Fee</a></div>
                    <div class="col-6"><a class="btn-erp-node btn-erp-view" href="ViewFeeServlet"><i class="fa-solid fa-eye"></i> View Fees</a></div>
                    <div class="col-6"><a class="btn-erp-node btn-erp-add" href="addTimetable.jsp"><i class="fa-solid fa-clock"></i> + Schedule</a></div>
                    <div class="col-6"><a class="btn-erp-node btn-erp-view" href="ViewTimetableServlet"><i class="fa-solid fa-eye"></i> Timetable</a></div>
                </div>
            </div>
        </div>

        <div class="col-lg-4 col-md-6">
            <div class="module-grid-box">
                <h6 class="section-title"><i class="fa-solid fa-square-poll-vertical text-warning"></i>Examination Hub</h6>
                <div class="row g-2">
                    <div class="col-12"><a class="btn-erp-node btn-erp-add" href="addExam.jsp"><i class="fa-solid fa-scroll"></i> Configure Exam Slots</a></div>
                    <div class="col-12"><a class="btn-erp-node btn-erp-add" href="addMarks.jsp"><i class="fa-solid fa-pen-field"></i> Process Marks Entry</a></div>
                    <div class="col-6"><a class="btn-erp-node btn-erp-view" href="ViewMarksServlet"><i class="fa-solid fa-eye"></i> View Results</a></div>
                    <div class="col-6"><a class="btn-erp-node btn-erp-view" href="result.jsp"><i class="fa-solid fa-gears"></i> Build Ledger</a></div>
                </div>
            </div>
        </div>

        <div class="col-lg-4 col-md-6">
            <div class="module-grid-box">
                <h6 class="section-title"><i class="fa-solid fa-book-open-reader text-danger"></i>Library Inventory</h6>
                <div class="row g-2">
                    <div class="col-6"><a class="btn-erp-node btn-erp-add" href="addBook.jsp"><i class="fa-solid fa-folder-plus"></i> + New Book</a></div>
                    <div class="col-6"><a class="btn-erp-node btn-erp-view" href="ViewBookServlet"><i class="fa-solid fa-eye"></i> Book Catalog</a></div>
                    <div class="col-6"><a class="btn-erp-node btn-erp-add" href="issueBook.jsp"><i class="fa-solid fa-hand-holding-hand"></i> Issue Asset</a></div>
                    <div class="col-6"><a class="btn-erp-node btn-erp-view" href="ViewIssuedBooksServlet"><i class="fa-solid fa-clipboard-list"></i> Issued Logs</a></div>
                    <div class="col-12"><a class="btn-erp-node btn-erp-add" href="returnBook.jsp"><i class="fa-solid fa-rotate-left"></i> Process Return Token</a></div>
                </div>
            </div>
        </div>

        <div class="col-lg-4 col-md-6">
            <div class="module-grid-box">
                <h6 class="section-title"><i class="fa-solid fa-building-user text-info"></i>Utilities & Infrastructure</h6>
                <div class="row g-2">
                    <div class="col-6"><a class="btn-erp-node btn-erp-add" href="addHostel.jsp"><i class="fa-solid fa-hotel"></i> + Hostel Node</a></div>
                    <div class="col-6"><a class="btn-erp-node btn-erp-view" href="ViewHostelServlet"><i class="fa-solid fa-eye"></i> Hostel Lists</a></div>
                    <div class="col-6"><a class="btn-erp-node btn-erp-add" href="addTransport.jsp"><i class="fa-solid fa-bus"></i> + Route</a></div>
                    <div class="col-6"><a class="btn-erp-node btn-erp-view" href="ViewTransportServlet"><i class="fa-solid fa-eye"></i> Trans Logs</a></div>
                    <div class="col-12"><a class="btn-erp-node btn-erp-add" href="addPlacement.jsp"><i class="fa-solid fa-briefcase"></i> Corporate Placements</a></div>
                </div>
            </div>
        </div>

        <div class="col-lg-4 col-md-6">
            <div class="module-grid-box">
                <h6 class="section-title"><i class="fa-solid fa-bullhorn text-secondary"></i>Communications Board</h6>
                <div class="row g-2">
                    <div class="col-6"><a class="btn-erp-node btn-erp-add" href="addAssignment.jsp"><i class="fa-solid fa-file-arrow-up"></i> + Task</a></div>
                    <div class="col-6"><a class="btn-erp-node btn-erp-view" href="ViewAssignmentServlet"><i class="fa-solid fa-eye"></i> Assignments</a></div>
                    <div class="col-6"><a class="btn-erp-node btn-erp-add" href="addNotice.jsp"><i class="fa-solid fa-bell"></i> + Broadcast</a></div>
                    <div class="col-6"><a class="btn-erp-node btn-erp-view" href="ViewNoticeServlet"><i class="fa-solid fa-eye"></i> Bulletins</a></div>
                    <div class="col-12"><a class="btn-erp-node btn-erp-view bg-dark bg-gradient text-white" href="searchStudent.jsp"><i class="fa-solid fa-magnifying-glass"></i> Core Student Search Registry</a></div>
                </div>
            </div>
        </div>

    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>