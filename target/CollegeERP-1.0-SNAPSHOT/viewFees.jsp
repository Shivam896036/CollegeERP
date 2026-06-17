<%@page import="java.util.List"%>
<%@page import="com.erp.model.Fee"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Fee Management Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>

body{
    background:linear-gradient(135deg,#134E5E,#71B280);
    min-height:100vh;
    font-family:'Segoe UI',sans-serif;
}

.dashboard{
    padding:40px;
}

.header-card{
    background:white;
    border-radius:25px;
    padding:30px;
    margin-bottom:25px;
    box-shadow:0 10px 25px rgba(0,0,0,.15);
}

.stat-card{
    background:white;
    border-radius:20px;
    padding:25px;
    text-align:center;
    box-shadow:0 10px 25px rgba(0,0,0,.12);
}

.table-card{
    background:white;
    border-radius:25px;
    padding:25px;
    box-shadow:0 10px 25px rgba(0,0,0,.12);
}

.table tbody tr:hover{
    background:#eefaf3;
}

.paid{
    background:#198754;
    color:white;
    padding:6px 12px;
    border-radius:20px;
    font-weight:bold;
}

.pending{
    background:#dc3545;
    color:white;
    padding:6px 12px;
    border-radius:20px;
    font-weight:bold;
}

</style>

</head>
<body>

<div class="container-fluid dashboard">

<%
List<Fee> list =
(List<Fee>)request.getAttribute("feeList");

int totalFees = (list != null) ? list.size() : 0;

double totalAmount = 0;

if(list != null){
    for(Fee f : list){
        totalAmount += f.getAmount();
    }
}
%>

<div class="header-card text-center">

    <h1>
        <i class="fas fa-money-check-dollar"></i>
        Fee Management Dashboard
    </h1>

    <p class="text-muted">
        Track Student Fees, Payments and Pending Dues
    </p>

</div>

<div class="row mb-4">

    <div class="col-md-4">
        <div class="stat-card">

            <i class="fas fa-file-invoice-dollar fa-3x text-primary"></i>

            <h2 class="mt-3">
                <%= totalFees %>
            </h2>

            <p>Total Fee Records</p>

        </div>
    </div>

    <div class="col-md-4">
        <div class="stat-card">

            <i class="fas fa-indian-rupee-sign fa-3x text-success"></i>

            <h2 class="mt-3">
                ? <%= String.format("%.2f", totalAmount) %>
            </h2>

            <p>Total Collection</p>

        </div>
    </div>

</div>

<div class="table-card">

    <h3 class="mb-4">
        <i class="fas fa-receipt"></i>
        Fee Records
    </h3>

    <div class="table-responsive">

        <table class="table table-bordered table-hover align-middle">

            <thead class="table-dark">

            <tr>
                <th>Fee ID</th>
                <th>Student ID</th>
                <th>Amount</th>
                <th>Fee Date</th>
                <th>Status</th>
            </tr>

            </thead>

            <tbody>

            <%
            if(list != null){

            for(Fee f : list){
            %>

            <tr>

                <td><%=f.getFeeId()%></td>

                <td><%=f.getStudentId()%></td>

                <td>
                    ? <%=f.getAmount()%>
                </td>

                <td>
                    <%=f.getFeeDate()%>
                </td>

                <td>

                <%
                if("Paid".equalsIgnoreCase(f.getStatus())){
                %>

                <span class="paid">
                    Paid
                </span>

                <%
                }else{
                %>

                <span class="pending">
                    Pending
                </span>

                <%
                }
                %>

                </td>

            </tr>

            <%
            }
            }
            %>

            </tbody>

        </table>

    </div>

</div>

</div>

</body>
</html>