package com.smu.test_wep_app;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/l11add_cookie.do")
public class L11AddCookie extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Cookie hidepopupCookie = new Cookie("hidepopup", "1");
        hidepopupCookie.setPath(req.getContextPath());
        hidepopupCookie.setMaxAge(60*2);
        resp.addCookie(hidepopupCookie);
        resp.setContentType("text/html;charset=UTF-8");
        PrintWriter out = resp.getWriter();
        out.println("1주일간 안보기 쿠키생성완료");
        out.println("<script>setTimeout(()=>{window.close()},1000)</script>");
    }
}
