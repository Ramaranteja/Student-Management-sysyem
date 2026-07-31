package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

import com.DAO.Daoclass;
import com.Model.Adminloginmodel;
import com.Model.Student;


@WebServlet("/Adminlogin")
public class Adminlogin extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
   
       
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String username=request.getParameter("username");
		String password=request.getParameter("password");
		Adminloginmodel al=new Adminloginmodel();
		al.setUsername(username);
		al.setPassword(password);
		 Daoclass dao = new Daoclass();
		 boolean status = dao.validateadmin(al);

		 if (status) {

			    HttpSession session = request.getSession();
			    session.setAttribute("username", username);

			    List<Student> students = dao.getallstudents();

			    request.setAttribute("students", students);

			    request.getRequestDispatcher("adminhome.jsp")
			           .forward(request, response);

			} else {

			    request.setAttribute("msg", "Invalid Username or Password");

			    request.getRequestDispatcher("adminlogin.jsp")
			           .forward(request, response);
			}
	}

}
