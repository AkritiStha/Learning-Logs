<%@ page import="com.learninglog.learninglogproject.user.model.User" %><%--
  Created by IntelliJ IDEA.
  User: Akriti
  Date: 4/2/2026
  Time: 11:07 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
</head>

<%
    User userObj = (User) session.getAttribute("user");
    if (userObj == null) {
        response.sendRedirect("login");
        return;
    }
    int userId = userObj.getId();

    String errorMsg = (String) request.getAttribute("error");
    String successMsg = (String) request.getAttribute("success");
%>
<body>
<div style="color: red;"><%= errorMsg != null ? errorMsg : "" %></div>
<div style="color: green;"><%= successMsg != null ? successMsg : "" %></div>
<a href="dashboard">Back to Dashboard</a>
<br><br>
<form method="post" action="topic">
    <input type="hidden" value="add" name="action">
    <label> Enter the topic name</label><br>
    <label>User Id</label>
    <input type="text" value="<%=userId%>" name="userid" readonly>
    <input type="text" name="topic-name">
    <button>Submit</button>


</form>

</body>
</html>
