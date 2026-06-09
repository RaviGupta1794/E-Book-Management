package com.user.servlet;
import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.UserDaoImpl;
import com.db.DBConnect;
import com.entity.User;

@WebServlet("/updateprofile")
public class UpdateProfile extends HttpServlet{
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		try {
			int id=Integer.parseInt(req.getParameter("id"));
			String name=req.getParameter("fname");
			String email=req.getParameter("email");
			String phno=req.getParameter("phno");
			String pass=req.getParameter("password");
			
			User user=new User();
			user.setId(id);            
			user.setName(name);
			user.setEmail(email);
			user.setPhoneNumber(phno);
			
			HttpSession session=req.getSession();
			UserDaoImpl dao=new UserDaoImpl(DBConnect.getConnection());
			boolean f=dao.checkPassword(id, pass);
			if(f) {
				boolean f2= dao.updateProfile(user);
				if(f2) {
					session.setAttribute("succMsg", "Pofile Update Successfully...");
					resp.sendRedirect("edit_profile.jsp");
				}else {
					session.setAttribute("failedMsg", "Something Wrong on Server...");
					resp.sendRedirect("edit_profile.jsp");
				}
			}else {
				session.setAttribute("failedMsg", "Your Passwored is Incorrect...");
				resp.sendRedirect("edit_profile.jsp");
			}
		} catch (Exception e) {
			
		}
	}

}
