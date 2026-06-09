package com.dao;

import com.entity.User;

public interface UserDao {
	public boolean userRegister(User user);

	public User userLogin(String email, String password);
	
	public boolean checkPassword(int id,String pass);
	
	public boolean updateProfile(User user);
	
	public boolean checkUser(String email);

}
