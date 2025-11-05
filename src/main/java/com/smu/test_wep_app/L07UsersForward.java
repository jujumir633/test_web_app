package com.smu.test_wep_app;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/l07usersforward.do")
public class L07UsersForward extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Map<String,Object> user1=new HashMap<>();
        user1.put("name","경민");
        user1.put("age",39);
        user1.put("ismarried",true);
        Map<String,Object> user2=new HashMap<>();
        user2.put("name","가은");
        user2.put("age",40);
        user2.put("ismarried",false);
        Map<String,Object> user3=new HashMap<>();
        user3.put("name","영주");
        user3.put("age",30);
        user3.put("ismarried",true);
        List<Map<String,Object>> users=new ArrayList<>();
        users.add(user1);
        users.add(user2);
        users.add(user3);
        req.setAttribute("users",users);

        req.getRequestDispatcher("/WEB-INF/views/l07users.jsp")
                .forward(req,resp);

    }
}
