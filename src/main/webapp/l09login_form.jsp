<%--
  Created by IntelliJ IDEA.
  User: kosmo
  Date: 25. 11. 4.
  Time: 오후 5:00
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>로그인양식</title>
</head>

<%
    String loginresultStr=request.getParameter("loginresult");
    if(loginresultStr!=null){
        try {
            boolean loginresult=Boolean.parseBoolean(loginresultStr);
            if(!loginresult){
        %>
        <script>
            alert("로그인 실패! 아이디 or 비밀번호 확인!!")
        </script>

        <%
            }
        }catch (Exception e){
            e.printStackTrace();
        }
    }
%>

<body>
<h1>로그인 양식</h1>
<h2>로그인 액션 시나리오</h2>
<ul>
    <li>1. l09login_form.jsp 에서 id와 pw를 입력하고 전송버튼을 누른다.</li>
    <li>2. 로그인 양식이 l09login_action.do 를 post로 호출한다</li>
    <li>3. 로그인 액션에서 입력한 id와 pw가 DB에 저장되어 있는지 확인한다
        id=kosmo_smu pw=1234 가 db 존재
    </li>
    <li>4. 해당 유저가 존재하면 로그인 성공, 존재하지 않으면 실패</li>
    <li>5. 성공이면 index.jsp로 이동, 실패하면 다시 l09login_form.jsp 로 이동</li>
</ul>
<hr>
<form action="./l09login_action.do" method="post">
    <p><label>
        <input type="text" name="id" value="kosmo_smu">
    </label></p>
    <p><label>
        <input type="password" name="pw" value="1234">
    </label></p>

    <p>
        <button type="submit">제출버튼</button>
        <button type="reset">리셋버튼</button>

    </p>



</form>



</body>
</html>
