<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %><%--
  Created by IntelliJ IDEA.
  User: kosmo
  Date: 25. 11. 4.
  Time: 오후 12:00
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>유저이름 조회</title>
</head>
<body>
    <%
        Object namessObj=request.getAttribute("namess");
        List<String> names=(List<String>) namessObj;
        out.println(names);


    %>
    <h1>유저 이름 조회</h1>
    <hr>
    <ul>
        <%
        for(String namey : names){%>
            <li>이름은 <%=namey%></li>
        <%}%>
    </ul>

</body>
</html>
