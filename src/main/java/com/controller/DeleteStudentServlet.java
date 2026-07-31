package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import com.DAO.Daoclass;

@WebServlet("/DeleteStudentServlet")
public class DeleteStudentServlet extends HttpServlet {
//	private static final long serialVersionUID = 1L;
       
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String username=request.getParameter("username");
		System.out.println(username);
		Daoclass dao=new Daoclass();
		boolean status=dao.deleteStudent(username);
		if(status) {
			 response.sendRedirect("Adminhome");
		}
		else {
			 response.getWriter().println("Student deletion failed.");
		}
		
		
		
	}

}
