
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>쿠키로 하루동안 뜨지 않는 팝업 광고창</title>
</head>
<body>
    <h1>쿠키로 하루동안 뜨지 않는 팝업 광고창</h1>
    <p>일주일간 보지 않기로 생성한 hidepopup 이 없을때 팝업창이 뜬다</p>
    <%
     Cookie[] cookies=request.getCookies();
     Cookie hidepopup=null;
     if(cookies!=null){
         for(Cookie k:cookies){
             if(k.getName().equals("hidepopup")){
                 hidepopup=k;
                 break;
             }
         }
     }
     if(hidepopup==null || !hidepopup.getValue().equals("1")){
        %>
     }


    %>
    <script>
        const popup=window.open("","popup","width=400,height=400");
        popup.document.write(`
                <h1>광고입니다</h1>
                <a href="./l11add_cookie.do">일주일간 보지 않기</a>

    `);

    </script>
<%}%>


</body>
</html>
