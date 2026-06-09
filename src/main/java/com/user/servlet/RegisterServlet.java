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

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		try {

			String name = req.getParameter("fname");
			String email = req.getParameter("email");
			String phno = req.getParameter("phno");
			String password = req.getParameter("password");
			String check = req.getParameter("check");
//		
//		System.out.println("name="+name);
//		System.out.println("email="+email);
//		System.out.println("phno="+phno);
//		System.out.println("password="+password);
//		System.out.println("check="+check);
			User user = new User();
			user.setName(name);
			user.setEmail(email);
			user.setPhoneNumber(phno);
			user.setPassword(password);

			HttpSession session = req.getSession();
			if (check != null) {
				UserDaoImpl impl = new UserDaoImpl(DBConnect.getConnection());
				boolean f2 = impl.checkUser(email);
				if (f2) {

					boolean f = impl.userRegister(user);
					if (f) {
						// System.out.println("User Register Successfully");
						session.setAttribute("succMsg", "Registeration Successfull...");
						resp.sendRedirect("register.jsp");

					} else {
//				System.out.println("user not registered");
						session.setAttribute("failedMsg", "Registeration Unccessfull...");
						resp.sendRedirect("register.jsp");
					}

				} else {
					session.setAttribute("failedMsg", "User Already Exist Try Another Email Id..");
					resp.sendRedirect("register.jsp");

				}
			} else {
				session.setAttribute("failedMsg", "Please Agree Terms & Conditions");
				resp.sendRedirect("register.jsp");
			}
		} catch (Exception e) {
			// TODO: handle exception
		}
	}
}
