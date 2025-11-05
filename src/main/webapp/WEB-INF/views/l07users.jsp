<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %><%--
  Created by IntelliJ IDEA.
  User: kosmo
  Date: 25. 11. 4.
  Time: 오후 3:05
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>users</title>
</head>
<body>
    <%
    Object usersObj=request.getAttribute("users");
        List<Map<String,Object>> users=(List<Map<String,Object>>) usersObj;
    %>
    <h1>조회한 유저 내역</h1>
    <table border="1">
        <thead>
        <tr>
            <th>이름</th>
            <th>나이</th>
            <th>결혼</th>

        </tr>
        </thead>
        <tbody>
            <%for(Map<String,Object> u : users){ %>
            <tr>
                <td><%=u.get("name")%></td>
                <td><%=u.get("age")%></td>
                <td><%=(boolean)u.get("ismarried")?"O":"X"%></td>
            </tr>
            <%}%>

        </tbody>
    </table>

</body>
</html>
