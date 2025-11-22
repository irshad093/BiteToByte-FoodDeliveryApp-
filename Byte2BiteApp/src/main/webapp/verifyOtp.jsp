<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Byte2Bite - Verify OTP</title>
<style>
    body { margin:0; font-family:Arial,sans-serif; background:#f9f9f9;
           height:100vh; display:flex; justify-content:center; align-items:center; }
    .container { width:90%; max-width:700px; display:grid; grid-template-columns:1fr 1fr;
                 background:#fff; border-radius:12px; box-shadow:0px 6px 18px rgba(0,0,0,0.2); overflow:hidden; }
    .form-box { padding:40px; }
    .form-box h2 { text-align:center; margin-bottom:10px; color:#A30034; }
    .form-box p { text-align:center; font-size:14px; margin-bottom:20px; }
    .form-box input[type="password"] { width:100%; padding:12px; border:1px solid #ddd; border-radius:6px; margin-bottom:15px; }
    .form-box input[type="submit"] { width:100%; padding:12px; background:#A30034;
                                     color:#fff; font-size:16px; font-weight:bold; border:none;
                                     border-radius:6px; cursor:pointer; transition:0.3s; }
    .form-box input[type="submit"]:hover { background:#820028; }
    .image-box { background:url("https://cdn-icons-png.flaticon.com/512/179/179386.png") no-repeat center;
                 background-size:contain; background-color:#fbeaec; }
</style>
</head>
<body>
    <div class="container">
    <!-- Left side: Form -->
    <div class="form-box">
        <h2>Enter the OTP</h2>
        <p>We have sent a 6-digit OTP to <%=request.getAttribute("email")%></p>
        <form action="verifyOtp" method="post">
            <input type="password" name="otp"><br>
            <input type="submit" value="Verify OTP">
        </form>
    </div>

    <!-- Right side: Success Image -->
    <div style="background:url('https://cdn-icons-png.flaticon.com/512/845/845646.png') no-repeat center;
                background-size:contain; background-color:#fbeaec;">
    </div>
</div>

</body>
</html>
