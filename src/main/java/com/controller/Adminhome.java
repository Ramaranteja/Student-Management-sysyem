package com.controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

import com.DAO.Daoclass;
import com.Model.Student;


@WebServlet("/Adminhome")
public class Adminhome extends HttpServlet {
//	private static final long serialVersionUID = 1L;
       
    
    
        

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		Daoclass dao = new Daoclass();

        List<Student> students = dao.getallstudents();

        request.setAttribute("students", students);

        RequestDispatcher rd =
                request.getRequestDispatcher("adminhome.jsp");

        rd.forward(request, response);
    }
		
	}


