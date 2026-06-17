<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Fee Management</title>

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

.fee-card{

    width:650px;

    background:rgba(255,255,255,0.12);

    backdrop-filter:blur(15px);

    border-radius:25px;

    padding:40px;

    color:white;

    box-shadow:0 10px 35px rgba(0,0,0,0.4);

    animation:slideUp 0.8s ease;
}

@keyframes slideUp{
    from{
        opacity:0;
        transform:translateY(30px);
    }
    to{
        opacity:1;
        transform:translateY(0);
    }
}

.icon{
    text-align:center;
    font-size:60px;
    margin-bottom:10px;
}

h2{
    text-align:center;
    margin-bottom:30px;
    font-weight:bold;
}

.form-control,
.form-select{
    border-radius:12px;
    padding:12px;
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

    box-shadow:0 5px 15px rgba(255,255,255,0.4);
}

</style>

</head>

<body>

<div class="fee-card">

    <div class="icon">
        <i class="fas fa-money-check-dollar"></i>
    </div>

    <h2>Fee Management</h2>

    <form action="AddFeeServlet" method="post">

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
                Fee Amount
            </label>

            <input type="number"
                   step="0.01"
                   name="amount"
                   class="form-control"
                   placeholder="Enter Fee Amount"
                   required>
        </div>

        <div class="mb-3">
            <label class="form-label">
                Fee Date
            </label>

            <input type="date"
                   name="feeDate"
                   class="form-control"
                   required>
        </div>

        <div class="mb-4">
            <label class="form-label">
                Payment Status
            </label>

            <select name="status" class="form-select">

                <option value="Paid">
                    ? Paid
                </option>

                <option value="Pending">
                    ? Pending
                </option>

            </select>
        </div>

        <button type="submit"
                class="btn btn-light btn-save">

            <i class="fas fa-wallet"></i>
            Save Fee Details

        </button>

    </form>

</div>

</body>
</html>