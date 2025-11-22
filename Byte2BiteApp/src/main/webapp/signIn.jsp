<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Byte2Bite - Sign Up</title>
<style>
    body {
        margin: 0;
        font-family: Arial, sans-serif;
        background-color: #f9f9f9;
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .container {
        width: 90%;
        max-width: 1000px;
        display: grid;
        grid-template-columns: 1fr 1fr;
        background: #fff;
        border-radius: 12px;
        box-shadow: 0px 6px 18px rgba(0,0,0,0.2);
        overflow: hidden;
    }

    /* Left side - form */
    .form-box {
        padding: 40px;
    }

    .form-box h2 {
        text-align: center;
        margin-bottom: 20px;
        color: #A30034;
    }

    .form-box table {
        width: 100%;
    }

    .form-box td {
        padding: 10px 5px;
    }

    .form-box input[type="text"],
    .form-box input[type="email"],
    .form-box input[type="password"] {
        width: 100%;
        padding: 12px;
        border: 1px solid #ddd;
        border-radius: 6px;
        font-size: 14px;
    }

    .form-box input[type="submit"] {
        width: 100%;
        padding: 12px;
        margin-top: 15px;
        background-color: #A30034;
        color: #fff;
        font-size: 16px;
        font-weight: bold;
        border: none;
        border-radius: 6px;
        cursor: pointer;
        transition: 0.3s;
    }

    .form-box input[type="submit"]:hover {
        background-color: #820028;
    }

    .form-box a {
        display: block;
        margin-top: 15px;
        text-align: center;
        color: #A30034;
        text-decoration: none;
        font-size: 14px;
    }

    .form-box a:hover {
        text-decoration: underline;
    }

    /* Right side - image */
    .image-box {
        background: url("https://cdn-icons-png.flaticon.com/512/3075/3075977.png") no-repeat center;
        background-size: contain;
        background-color: #fbeaec;
    }
</style>
</head>
<body>
    <div class="container">
        <!-- Form -->
        <div class="form-box">
            <h2>Sign Up</h2>
            <form action="signUpServlet">
                <table>
                    <tr>
                        <td>Username</td>
                        <td><input type="text" name="username" required></td>
                    </tr>
                    <tr>
                        <td>Email ID</td>
                        <td><input type="email" name="email" required></td>
                    </tr>
                    <tr>
                        <td>Password</td>
                        <td><input type="password" name="password" required></td>
                    </tr>
                    <tr>
                        <td>Phone</td>
                        <td><input type="text" name="phonenumber" required></td>
                    </tr>
                    <tr>
                        <td>Address</td>
                        <td><input type="text" name="address" required></td>
                    </tr>
                </table>
                <input type="submit" value="Sign Up">
            </form>
            <a href="login.jsp">Already registered? Login here</a>
        </div>

        <!-- Image -->
        <div class="image-box"></div>
    </div>
</body>
</html>
