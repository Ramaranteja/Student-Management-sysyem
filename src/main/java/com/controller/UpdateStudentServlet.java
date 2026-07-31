package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import com.DAO.Daoclass;
import com.Model.Student;


@WebServlet("/UpdateStudentServlet")
public class UpdateStudentServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
   
   
        
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {		
		Student s=new Student();

        s.setUsername(request.getParameter("username"));
        s.setFirstname(request.getParameter("firstname"));
        s.setLastname(request.getParameter("lastname"));
        s.setPassword(request.getParameter("password"));

        Daoclass dao=new Daoclass();

        boolean status=dao.updateStudent(s);

        if(status){

            response.sendRedirect("Adminhome");

        }else{

            response.getWriter().println("Update Failed");

        }
		
	}

}
