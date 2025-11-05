package com.smu.test_wep_app;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/l10get_cookie.do")

public class L10getCookie extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    // userName 쿠키
    // localhost:8888/[cotext-path]/* :브라우저가 해당 요청을 할때 쿠키가 따라다님
        resp.setContentType("text/html;charset=utf-8");
        PrintWriter out = resp.getWriter();

        Cookie[] cookies=req.getCookies();
        if(cookies!=null){
            for(Cookie c:cookies){
                out.println("<p>");
                out.println(c.getName());
                out.println(":");
                out.println(c.getValue());
                out.println("</p>");
            }
        }


    }
}
