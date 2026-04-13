<%--
  Created by IntelliJ IDEA.
  User: Akriti
  Date: 3/28/2026
  Time: 9:31 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page import="com.learninglog.learninglogproject.user.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Dashboard</title>
</head>
<body>
Dashboard Page
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        user = new User();
    }
%>

    <form>
        <div class="input-fields">
            <label>ID</label>
            <input type="text" value="<%= user.getId() == 0 ? "" : user.getId() %>" readonly>
        </div>
        <div class="input-fields">
            <label>Full Name</label>
            <input type="text" value="<%= user.getName() != null ? user.getName() : "" %>" readonly>
        </div>
        <div class="input-fields">
            <label>Email</label>
            <input type="text" value="<%= user.getEmail() != null ? user.getEmail() : "" %>" readonly>
        </div>
    </form>
    
    <br><a href="topic">Add Topic</a> | <a href="topic?action=list">View Topics</a><br><br><a href="login">Logout</a>
</body>
</html>

