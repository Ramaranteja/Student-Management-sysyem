package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import com.DAO.Daoclass;
import com.Model.Enrollment;


@WebServlet("/EnrollServlet")
public class EnrollServlet extends HttpServlet {
//	private static final long serialVersionUID = 1L;
       
  
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		HttpSession session=request.getSession(false);

        String username=(String)session.getAttribute("username");

        Enrollment e=new Enrollment();

        e.setUsername(username);
        e.setStudentname(request.getParameter("studentname"));
        e.setEmail(request.getParameter("email"));
        e.setPhone(request.getParameter("phone"));
        e.setCourse(request.getParameter("course"));
        e.setBatch(request.getParameter("batch"));
        e.setMode(request.getParameter("mode"));

        Daoclass dao=new Daoclass();

        String status=dao.enrollStudent(e);

        if(status.equals("success")){

//            request.setAttribute("msg","Course Enrolled Successfully");
        	

        	    request.setAttribute("msg", "Course Enrolled Successfully!");

        	    request.getRequestDispatcher("home.jsp")
        	           .forward(request, response);
        	

        }else{

            request.setAttribute("msg","Enrollment Failed");

        }

        request.getRequestDispatcher("enroll.jsp").forward(request,response);

    
	}

}
