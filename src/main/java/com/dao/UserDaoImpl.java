package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.entity.User;

public class UserDaoImpl implements UserDao {

	private Connection connection = null;

	public UserDaoImpl(Connection connection) {
		super();
		this.connection = connection;
	}

	@Override
	public boolean userRegister(User user) {
		boolean f = false;
		try {
			String sql = "insert into user_details(name,email,phno,password) values(?,?,?,?)";
			PreparedStatement ps = connection.prepareStatement(sql);
			ps.setString(1, user.getName());
			ps.setString(2, user.getEmail());
			ps.setString(3, user.getPhoneNumber());
			ps.setString(4, user.getPassword());
			int i = ps.executeUpdate();
			if (i == 1) {
				f = true;
			}
		} catch (Exception e) {
			// TODO: handle exceptio
			e.printStackTrace();
		}

		return f;
	}

	@Override
	public User userLogin(String email, String password) {
		User user = null;
		try {
             String sql="select * from user_details where email=? and password=?";
             PreparedStatement ps=connection.prepareStatement(sql);
             ps.setString(1, email);
             ps.setString(2, password);
			
             ResultSet rs=ps.executeQuery();
			 while(rs.next()) {
				 user=new User();
				 user.setId(rs.getInt(1));
				 user.setName(rs.getString(2));
				 user.setEmail(rs.getString(3));
				 user.setPhoneNumber(rs.getString(4));
				 user.setPassword(rs.getString(5));
				 user.setAddress(rs.getString(6));
				 user.setLandmark(rs.getString(7));
				 user.setCity(rs.getString(8));
				 user.setState(rs.getString(9));
				// user.setPincode(rs.getString(10));
			 }
			
		} catch (Exception e) {
			e.printStackTrace();
		}

		return user;
	}

	@Override
	public boolean checkPassword(int id,String pass) {
		boolean f=false;
		try {
			String sql="select * from user_details where id=? and password=?";
			PreparedStatement ps=connection.prepareStatement(sql);
			ps.setInt(1, id);
			ps.setString(2, pass);
			
			ResultSet rs=ps.executeQuery();
			while(rs.next()) {
				f=true;
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		return f;
	}

	@Override
	public boolean updateProfile(User user) {
		boolean f = false;
		try {
			String sql = "update user_details set name=?,email=?,phno=? where id=?";
			PreparedStatement ps = connection.prepareStatement(sql);
			ps.setString(1, user.getName());
			ps.setString(2, user.getEmail());
			ps.setString(3, user.getPhoneNumber());
			ps.setInt(4, user.getId());
			int i = ps.executeUpdate();
			if (i == 1) {
				f = true;
			}
		} catch (Exception e) {
			
			e.printStackTrace();
		}

		return f;
	}

	@Override
	public boolean checkUser(String email) {
		boolean f=true;
		
		try {
			String sql="select * from user_details where email=?";
			PreparedStatement ps=connection.prepareStatement(sql);
			ps.setString(1, email);
			ResultSet rs=ps.executeQuery();
			while(rs.next()) {
				f=false;
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		
		return f;
	}
	

	

	

}
