<%@ page import="java.io.PrintWriter" %><%--
  Created by IntelliJ IDEA.
  User: kosmo
  Date: 25. 11. 3.
  Time: 오후 7:51
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%----%>
<%!
// class L05Jspparam extends HTTPServlet{}
// 전역
    private int a=10;
    private final String NAME="상수";

%>

<html>
<head>
    <title>jsp 문서에서 파라미터를 받아서 처리</title>
</head>
<body>
<h1>jsp 문서에 파라미터를 받아서 처리</h1>
<%
    String id=request.getParameter("id");
    String name=request.getParameter("name");
    out.println("<p>id : "+id+"</p>");
    out.println("<p>name : "+name+"</p>");
%>
<p><%="id : "+id%></p>
<p><%="name : "+name%></p>

</body>
</html>
