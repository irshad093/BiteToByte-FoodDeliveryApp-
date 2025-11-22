<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Byte2Bite - Generate OTP</title>
<style>
    body { margin:0; font-family:Arial,sans-serif; background:#f9f9f9;
           height:100vh; display:flex; justify-content:center; align-items:center; }
    .container { width:90%; max-width:900px; display:grid; grid-template-columns:1fr 1fr;
                 background:#fff; border-radius:12px; box-shadow:0px 6px 18px rgba(0,0,0,0.2); overflow:hidden; }
    .form-box { padding:40px; }
    .form-box h2 { text-align:center; margin-bottom:20px; color:#A30034; }
    .form-box table { width:100%; }
    .form-box td { padding:10px 5px; }
    .form-box input[type="email"] { width:100%; padding:12px; border:1px solid #ddd; border-radius:6px; }
    .form-box input[type="submit"] { width:100%; padding:12px; margin-top:15px; background:#A30034;
                                     color:#fff; font-size:16px; font-weight:bold; border:none;
                                     border-radius:6px; cursor:pointer; transition:0.3s; }
    .form-box input[type="submit"]:hover { background:#820028; }
    .form-box a { display:block; margin-top:15px; text-align:center; color:#A30034; text-decoration:none; font-size:14px; }
    .form-box a:hover { text-decoration:underline; }
    .image-box { background:url("https://cdn-icons-png.flaticon.com/512/190/190411.png") no-repeat center;
                 background-size:contain; background-color:#fbeaec; }
</style>
</head>
<body>
    <div class="container">
    <!-- Left side: Image -->
    <div style="background:url('https://cdn-icons-png.flaticon.com/512/189/189792.png') no-repeat center;
                background-size:contain; background-color:#fbeaec;">
    </div>

    <!-- Right side: Form -->
    <div class="form-box">
        <h2>Enter Registered Email ID to get OTP!</h2>
        <form action="sendOtp" method="post">
            <table>
                <tr>
                    <td>Email Id</td>
                    <td><input type="email" name="email"></td>
                </tr>
                <tr>
                    <td></td>
                    <td><input type="submit" value="Generate OTP"></td>
                </tr>
            </table>
        </form>
        <a href="signIn.jsp">Not Registered? Register Here</a>
    </div>
</div>

</body>
</html>
