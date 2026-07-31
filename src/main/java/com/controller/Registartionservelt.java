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


@WebServlet("/Registartionservelt")
public class Registartionservelt extends HttpServlet {
//	private static final long serialVersionUID = 1L;
    
    
        
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String username=request.getParameter("username");
		String firstname=request.getParameter("firstname");
		String lastname=request.getParameter("lastname");
		String password=request.getParameter("password");
		Student s=new Student();
		s.setUsername(username);
		s.setFirstname(firstname);
		s.setLastname(lastname);
		s.setPassword(password);
		Daoclass d=new Daoclass();
		String status=d.inserstudent(s);
		if(status.equals("sucessful")) {
			RequestDispatcher rd=request.getRequestDispatcher("login.jsp");
			rd.forward(request, response);
			
			
		}
		else {
			RequestDispatcher rd=request.getRequestDispatcher("index.jsp");
			rd.forward(request, response);
			
			
		}
		
	}

}
