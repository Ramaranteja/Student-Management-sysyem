package com.Model;

public class Enrollment {
	private int id;
    private String username;
    private String studentname;
    private String email;
    private String phone;
    private String course;
    private String batch;
    private String mode;
    public Enrollment() {
    	
    }
	public Enrollment(int id, String username, String studentname, String email, String phone, String course,
			String batch, String mode) {
		super();
		this.id = id;
		this.username = username;
		this.studentname = studentname;
		this.email = email;
		this.phone = phone;
		this.course = course;
		this.batch = batch;
		this.mode = mode;
	}
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public String getUsername() {
		return username;
	}
	public void setUsername(String username) {
		this.username = username;
	}
	public String getStudentname() {
		return studentname;
	}
	public void setStudentname(String studentname) {
		this.studentname = studentname;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public String getPhone() {
		return phone;
	}
	public void setPhone(String phone) {
		this.phone = phone;
	}
	public String getCourse() {
		return course;
	}
	public void setCourse(String course) {
		this.course = course;
	}
	public String getBatch() {
		return batch;
	}
	public void setBatch(String batch) {
		this.batch = batch;
	}
	public String getMode() {
		return mode;
	}
	public void setMode(String mode) {
		this.mode = mode;
	}

}
