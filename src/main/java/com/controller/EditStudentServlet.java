package com.controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import com.DAO.Daoclass;
import com.Model.Student;


@WebServlet("/EditStudentServlet")
public class EditStudentServlet extends HttpServlet {
//	private static final long serialVersionUID = 1L;


	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		  String username=request.getParameter("username");

	        Daoclass dao=new Daoclass();

	        Student s=dao.getStudent(username);

	        request.setAttribute("student", s);

	        RequestDispatcher rd=request.getRequestDispatcher("edit.jsp");

	        rd.forward(request,response);
	}

}
