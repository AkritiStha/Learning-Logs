<%--
  Created by IntelliJ IDEA.
  User: Akriti
  Date: 3/19/2026
  Time: 11:16 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
</head>
<body>
Register Page
<%
    String error = (String) request.getAttribute("error");
    if(error == null){
        error="";
    }
    String success = (String) request.getAttribute("success");
    if(success == null){
        success="";
    }
%>
<div style="color: red;"><%= error %></div>
<div style="color: green;"><%= success %></div>

    <form method="post" action="register">
        <div class="input-fields">
            <label>Full Name</label>
            <input type="text" name="fullname" required>
        </div>
        <div class="input-fields">
            <label>Email</label>
            <input type="text" name="email" required>
        </div>
        <div class="input-fields">
            <label>Password</label>
            <input type="text" name="password" required>
        </div>
        <div>
            <button>Register</button>
        </div>
    </form>
</body>
</html>
