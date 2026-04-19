<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<html>
<head>
    <title>Title</title>
</head>
<body>
${error}
${success}
Topic List
<table border="1">
    <tr>
        <th>Id</th>
        <th>Name</th>
        <th>UserId</th>
        <th>CreatedDate</th>
        <th>Action</th>
    </tr>
    <tbody>
    <c:forEach var="t" items="${topics}">
        <tr>

            <td>${t.id}</td>
            <td>${t.name}</td>
            <td>${t.userId}</td>
            <td>${t.createdAt}</td>
            <td>
                <a href="topic?action=edit&id=${obj.getId()}">Edit</a> |
                <a href="topic?action=delete&id=${obj.getId()}">Delete</a>
            </td>
        </tr>
    </c:forEach>
    </tbody>
</table>
</body>
</html>