package com.smu.test_wep_app;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/l09login_action.do")
public class L09login_Action extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String id=req.getParameter("id");
        String pwStr=req.getParameter("pw");
        String existid="kosmo_smu";
        String existpw="1234";
        boolean loginresult=false;

        if(id.equals(existid) && pwStr.equals(existpw)) {
            loginresult=true;
        }

        if(loginresult) {
            resp.sendRedirect("./index.jsp?loginresult=true");
        }else  {
            resp.sendRedirect("./l09login_form.jsp?loginresult=false");
        }


    }
}
