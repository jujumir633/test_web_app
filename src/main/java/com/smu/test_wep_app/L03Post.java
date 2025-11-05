package com.smu.test_wep_app;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/l03post.do")
public class L03Post extends HttpServlet {
    //method 가 POST 인 양식 데이터를 처리
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String userID=req.getParameter("userId");
        String userPW=req.getParameter("userPw");
        System.out.println(userID);
        System.out.println(userPW);
        String msg="로그인실패";
        if(userID.equals("smu777") && userPW.equals("1234")){
            msg="로그인성공";
        }
        resp.setCharacterEncoding("UTF-8");
        resp.setContentType("text/html;charset=UTF-8");
        resp.getWriter().write("<h1>"+msg+"</h1>");

    }
}
