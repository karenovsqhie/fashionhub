<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Login - FashionHub</title>
    <style>
        body {
            margin: 0;
            background: #F4F2EE;
            font-family: 'Helvetica Neue', sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .container {
            background: white;
            padding: 55px;
            width: 420px;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.12);
            text-align: center;
            letter-spacing: 0.5px;
        }

        .title {
            font-size: 32px;
            font-weight: 300;
            letter-spacing: 3px;
            margin-bottom: 30px;
        }

        input {
            width: 100%;
            padding: 15px;
            margin: 10px 0;
            border: none;
            background: #F7F6F4;
            border-radius: 12px;
            font-size: 15px;
        }

        button {
            width: 100%;
            padding: 15px;
            margin-top: 18px;
            border: none;
            border-radius: 12px;
            background: #000;
            color: #fff;
            cursor: pointer;
            font-weight: 500;
            letter-spacing: 1.5px;
            transition: .3s;
        }

        button:hover {
            background: #333;
        }

        .text {
            margin-top: 18px;
            font-size: 14px;
        }

        a {
            color: #000;
            text-decoration: none;
            font-weight: 600;
        }

        .error { color: #C0392B; font-size: 14px; margin-bottom: 10px; }
        .success { color: #27AE60; font-size: 14px; margin-bottom: 10px; }
    </style>
</head>

<body>

<div class="container">

    <div class="title">LOGIN</div>

    <% if (request.getAttribute("error") != null) { %>
        <p class="error"><%= request.getAttribute("error") %></p>
    <% } %>

    <% if (request.getAttribute("success") != null) { %>
        <p class="success"><%= request.getAttribute("success") %></p>
    <% } %>

    <form action="auth" method="POST">
        <input type="text" name="username" placeholder="Username" required />
        <input type="password" name="password" placeholder="Password" required />
        <button type="submit" name="action" value="login">MASUK</button>
    </form>

    <div class="text">
        Belum punya akun? <a href="register.jsp">Register</a>
    </div>

</div>

</body>
</html>
