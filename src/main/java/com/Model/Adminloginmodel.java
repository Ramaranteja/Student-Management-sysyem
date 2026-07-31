package com.Model;

public class Adminloginmodel {
	String username;
	String password;
	public Adminloginmodel(){
		
	}
	public Adminloginmodel(String un,String ps) {
		this.username=un;
		this.password=ps;
		
	}
	public String getUsername() {
		return username;
	}
	public void setUsername(String username) {
		this.username = username;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}

}
