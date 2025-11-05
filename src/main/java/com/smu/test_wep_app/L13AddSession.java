package com.smu.test_wep_app;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/l13add_session.do")
public class L13AddSession extends HelloServlet{
    @Override
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession();
        session.setAttribute("userId","smu1234");
        session.setAttribute("userPw",7777);
        // 서버에 저장된 세션 객체에 정보를 바로 추가!!
        // session : 브라우저 종료 JSESSIONID 쿠키가 사라져서 해당 세션을 찾을수 없음
        // session : 30분 재접속 없으면 삭제
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        out.println("<h1>세션 저장 완료!!</h1>");
    }
}
