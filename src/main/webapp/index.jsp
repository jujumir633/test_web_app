<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <style>
        hr{
            border: 2px solid darkcyan;
        }
    </style>
    <title>JSP - Hello World</title>
</head>
<body>

<h1><%= "서블릿수업" %></h1>
<br/>
<a href="hello-servlet">Hello Servlet</a>

<hr>
<a href="./l01servlet.do">L01Servlet</a>

<hr>



<h2>L02Request</h2>
<h3>파라미터 요청처리</h3>
<a href="./l02request.do?a=10&b=20&c=30">L02Request 주소창 끝에 ?a=10&b=20&c=30 입력</a>
<br>
<a href="./l02request.do?a=20&b=30&c=40">L02Request 주소창 끝에 ?a=20&b=30&c=40 입력</a>
<br>
<a href="./l02request.do?a=20">L02Request 주소창 끝에 ?a=20 만 입력</a>
<br>
<hr>




<h2>L03Post</h2>
<H3>post 요청처리(dopost)</H3>
<ul>
    <li>ulr 로 서버에 리소스를 요청할때 요청하는 클라이언트의 정보를 포함하는 곳 요청본문해더에 쿼리스트링을 포함함!</li>
    <li>요청 헤더는
        클라이언트(브라우저 또는 프로그램)가 서버에 요청을 보낼 때 함께 전달하는 추가 정보입니다.
        즉, “요청의 부가 설명서”라고 할 수 있습니다.</li>
</ul>
<form action="./l03post.do" method="post">
    <p>
        <label>유저아이디 : <input type="text" name="userId" value="smu777"></label>
    </p>
    <p>
        <label>비밀번호 : <input type="password" name="userPw" value="1234"></label>
    </p>

    <p>
        <button type="submit">로그인</button>
        누르면 form action 으로 L03post로 퀘리스트링 전달
    </p>
</form>



<hr>
<h2>L04jsp  JSP(자바서버페이지)</h2>
<p><a href="./l04jsp.jsp">jsp 문서 호출</a></p>
<hr>



<h2>L05jspParam</h2>
<p><a href="./l05jspparam.jsp?id=a_1234&name=경민">jsp 파라미터 전달 및 호출</a></p>

<div>
    <h3>l05jspparam.jsp 를 post 방식으로 호출</h3>
    <form action="./l05jspparam.jsp" method="post">
        <p>
            <lable>id : <input name="id" value="id_test_123" type="text"></lable>
        </p>
        <p>
            <lable>name : <input name="name" value="경민코딩" type="text"></lable>
        </p>

        <p><button type="submit">제출</button>누르면 l05jspparam.jsp 로 post방식으로 전달</p>
        <p><button type="reset">리셋</button></p>
        <p><input type="submit" value="제출2"> input type=submit 하면 위와 동일</p>
    </form>
</div>
<hr>


<h2>L06forward 로 jsp 를 뷰로 사용하자!!</h2>
<%
    String contextpath=request.getContextPath();
%>


<p><a href="<%=contextpath%>/l06forward.do">l06forward (포워드)</a></p>
<p>1. L06Forward 서블릿 만듬 @WebServlet(주소 xxxx 않함!!!!) --->  2. web.xml 에 경로 지정</p>
<p>3. L06Forward로 가기위해  String contextpath=request.getContextPath(); 후 </p>
<p>4."a href="%=contextpath%" l06forward (포워드)" a  로 지정가능</p>
<p>5. req.getRequestDispatcher("/WEB-INF/views/L06forwardview.jsp")
    .forward(req,resp); 요 코드로 바로 L06forwardview.jsp 로 바로 이동</p>
<p>6. L06Forward(서블릿) 의 내용을 L06forwardview.jsp 로 전달하기위해 </p>
<p>7.L06Forward(서블릿) 에서 req.setAttribute("namess",names); 으로 전달 </p>
<p>8. 받는 쪽 L06forwardview.jsp 에서는 Object namessObj=request.getAttribute("namess"); 으로받음</p>
<p>9. Object로 전달 받기 때문에 다시 Sring으로 형변환 List(String) names=(List (String)) namessObj</p>
<br>
<p>****************포워드는 해당페이지의 완료되지않은 작업을 req 로 넘겨 다음 jsp에서 완성*************</p>

<br>
<h2>L07 usersForward-2번째</h2>
<p><a href="l07usersforward.do">L07usersForward</a></p>

<hr>

<h2>L08리다이렉트 : 서버 내부에서 다른 페이지로 이동(302)</h2>
<p><a href="l08redirect.do">리다이렉트(메인서버로 이동 코드 작성됨!)</a>서블릿->메인jsp로 이동</p>

<h2>L09리다이렉트 : 로그인폼</h2>
<p><a href="l09login_form.jsp">로그인폼</a></p>
<p>누르면 l09login_form.jsp -->L09login_Action--->index.jsp 또는 login_form.jsp 로이동 됨</p>

<%
    String loginresultStr=request.getParameter("loginresult");
    try {
        boolean loginresult=Boolean.parseBoolean(loginresultStr);
        if(loginresult){
            //out.println("<script>alert('로그인성공!'</script>");
%>
<script>
    alert("로그인 성공!!")
</script>

<%
        }
    }catch (Exception e){e.printStackTrace();}
%>

<hr>
<h2>L10Cookie 브라우저에 남기는 데이터 쿠키</h2>
<p>서버의 응답으로 브라우저에 저장되며 브라우저가 서버에 요청할때마다 따라다님</p>
<p><a href="l10cookie.do">L10 쿠키만들기</a></p>
<br>
<p><a href="l10get_cookie.do">L10 쿠키 가져오기</a></p>
<br>
<p><a href="l11cookie_home.jsp">L11 쿠키 팝업 홈</a></p>
<br>
<p><a href="l12js_cookie_home.jsp">L12 자바스크립트 쿠키 팝업 홈</a></p>
<hr>

<h2>서버에 유지되는 객체 세션</h2>
    <p>브라우저에 남겨놓은 고유 아이디로 세션을 찾아서 동적리소스에서 사용!!</p>
    <p><a href="l13add_session.do">L13 세션저장(userId=smu1234, userPw=7777</a></p>
<br>
    <%
    String loginuserId=null;
    Integer loginuserPw=null;
    Object loginUserIdObj=session.getAttribute("userId");
    Object loginUserPwObj=session.getAttribute("userPw");
    try{
        if(loginUserIdObj!=null)loginuserId=(String) loginUserIdObj;
        if(loginUserPwObj!=null)loginuserPw=(Integer) loginUserPwObj;
    }catch (Exception e){e.printStackTrace();}

    %>

    <p>로그인한 유저(<%=loginuserId%>/<%=loginuserPw%>)</p>

    <p><a href="l13remove_session.do">L13세션삭제(로그아웃)</a></p>







<br><br><br><br><br><br><br><br><br><br><br><br><br>
</body>
</html>