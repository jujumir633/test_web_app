package com.smu.test_wep_app;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.List;

// @WebServlet("/l06forward.do")
// DD(배포서술자 web.xml) : 서블릿의 url 등록!!

public class L06Forward extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        System.out.println("안녕 난 jsp를 forward할거야!!");
        // List<String> name=userService.readName();
        List<String> names=new ArrayList<>();
        names.add("경만");
        names.add("범쭌");
        names.add("찌형");
        names.add("해지");
        names.add("가은");
        names.add("현태");
//        resp.setContentType("text/html;charset=UTF-8");
//        PrintWriter out = resp.getWriter();
//        out.println("<ul>");
//        for(String namelist : names){
//            out.println("<li>"+namelist+"</li>");
//        }
//        out.println("</ul>");
        req.setAttribute("namess",names); //object 니깐 형변환해야됨
        req.getRequestDispatcher("/WEB-INF/views/L06forwardview.jsp")
                 .forward(req,resp);



    }
}
