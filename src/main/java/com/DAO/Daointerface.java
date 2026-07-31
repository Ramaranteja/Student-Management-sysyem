package com.DAO;



import java.util.List;

import com.Model.Adminloginmodel;
import com.Model.Enrollment;
import com.Model.LoginDetails;
import com.Model.Student;

public interface Daointerface {
	public String inserstudent(Student S);
	public boolean validateuser(LoginDetails l);
	public boolean validateadmin(Adminloginmodel al);
	public List<Student> getallstudents();
	public boolean deleteStudent(String username);
	public String enrollStudent(Enrollment e);
	public Student getStudent(String username);
	public boolean updateStudent(Student s);

}
