package com.DAO;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.utility.DbConnection;
import com.Model.Adminloginmodel;
import com.Model.Enrollment;
import com.Model.LoginDetails;
import com.Model.Student;

public class Daoclass implements Daointerface {
	   Connection con;

	@Override
	public String inserstudent(Student s) {
		String status="fail";
		
		try {
			con=DbConnection.getconnection();
			PreparedStatement pt=con.prepareStatement("insert into student values(?,?,?,?)");
			pt.setString(1, s.getUsername());
			pt.setString(2, s.getFirstname());
			pt.setString(3, s.getLastname());
			pt.setString(4, s.getPassword());
		
			 int n=pt.executeUpdate();
			 if(n>0) {
				 status="sucessful";
				 System.out.println(n+"rows effected");
			 }
			 else {
				 status="fail";
				 System.out.println("check once code");
			 }
			
			
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		return status;
	}

	

	@Override
	public boolean validateuser(LoginDetails l) {
		boolean status=false;
		try {
		con=DbConnection.getconnection();
		PreparedStatement pt = con.prepareStatement(
                "SELECT * FROM student WHERE username=? AND password=?");

        pt.setString(1, l.getUsername());
        pt.setString(2, l.getPassword());

        ResultSet rs = pt.executeQuery();

        if (rs.next()) {
            status = true;
        }

    } catch (Exception e) {
        e.printStackTrace();
    }

    return status;
}
	
	
	
	public boolean validateadmin(Adminloginmodel al){
		boolean status=false;
	try {
	con=DbConnection.getconnection();
	PreparedStatement pt = con.prepareStatement(
            "SELECT * FROM admin WHERE username=? AND password=?");

    pt.setString(1, al.getUsername());
    pt.setString(2, al.getPassword());

    ResultSet rs = pt.executeQuery();

    if (rs.next()) {
        status = true;
    }

} catch (Exception e) {
    e.printStackTrace();
}

return status;
		
	}



	@Override
	public List<Student> getallstudents() {
		List<Student> lt=new ArrayList<Student>();
		try {
			
			con=DbConnection.getconnection();
			PreparedStatement pt = con.prepareStatement(
	                "SELECT * FROM student ");

	       
	        ResultSet rs = pt.executeQuery();
	        

	         while (rs.next()) {
	        	Student s=new Student();
	        	s.setUsername(rs.getString(1));
	        	s.setFirstname(rs.getString(2));
	        	s.setLastname(rs.getString(3));
	        	s.setPassword(rs.getString(4));
	        	lt.add(s);
	        	
	        	
	        	
	            
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

		
		
		
		
		
		return lt;
		
		
		
		
	}



	@Override
	public boolean deleteStudent(String username) {
		boolean status=false;
		try {

	        con = DbConnection.getconnection();

	        PreparedStatement ps = con.prepareStatement(
	                "DELETE FROM student WHERE username=?");

	        ps.setString(1, username);

	        int i = ps.executeUpdate();

	        if(i > 0) {
	            status = true;
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }
		
		
		
		
		return status;
	}



	@Override
	public String enrollStudent(Enrollment e) {
		String status="failed";
		try{

	        Connection con=DbConnection.getconnection();

	        PreparedStatement ps=con.prepareStatement(
	        "insert into enrollment(username,studentname,email,phone,course,batch,mode) values(?,?,?,?,?,?,?)");

	        ps.setString(1,e.getUsername());
	        ps.setString(2,e.getStudentname());
	        ps.setString(3,e.getEmail());
	        ps.setString(4,e.getPhone());
	        ps.setString(5,e.getCourse());
	        ps.setString(6,e.getBatch());
	        ps.setString(7,e.getMode());

	        int i=ps.executeUpdate();

	        if(i>0){

	            status="success";

	        }

	    }catch(Exception ex){

	        ex.printStackTrace();

	    }

	    return status;
		
	}



	@Override
	public Student getStudent(String username) {
		Student s=new Student();

	    try{

	        con=DbConnection.getconnection();

	        PreparedStatement ps=
	        con.prepareStatement("select * from student where username=?");

	        ps.setString(1, username);

	        ResultSet rs=ps.executeQuery();

	        if(rs.next()){

	           

	            s.setUsername(rs.getString("username"));
	            s.setFirstname(rs.getString("firstname"));
	            s.setLastname(rs.getString("lastname"));
	            s.setPassword(rs.getString("password"));

	        }

	    }catch(Exception e){

	        e.printStackTrace();

	    }

	    return s;
		
	}



	@Override
	public boolean updateStudent(Student s) {
		boolean status=false;
		try{

	        con=DbConnection.getconnection();

	        PreparedStatement ps=
	        con.prepareStatement(
	        "update student set firstname=?,lastname=?,password=? where username=?");

	        ps.setString(1,s.getFirstname());
	        ps.setString(2,s.getLastname());
	        ps.setString(3,s.getPassword());
	        ps.setString(4,s.getUsername());

	        int i=ps.executeUpdate();

	        if(i>0){

	            status=true;

	        }

	    }catch(Exception e){

	        e.printStackTrace();

	    }
		return status;
	}
	
	
		
	}
	
	


	


