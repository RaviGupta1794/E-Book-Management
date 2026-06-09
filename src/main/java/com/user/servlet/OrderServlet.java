package com.user.servlet;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.BookOrderImpl;
import com.dao.CartDaoImpl;
import com.db.DBConnect;
import com.entity.BookOrder;
import com.entity.Cart;
import com.mysql.cj.Session;

@WebServlet("/order")
public class OrderServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		try {
			int id = Integer.parseInt(req.getParameter("id"));
			String name = req.getParameter("username");
			String email = req.getParameter("email");
			String phno = req.getParameter("phno");
			String address = req.getParameter("address");
			String landmark = req.getParameter("landmark");
			String city = req.getParameter("city");
			String state = req.getParameter("state");
			String pincode = req.getParameter("pincode");
			
			String paymentType = req.getParameter("payment");

			String fullAddress = address + "," + landmark + "," + city + "," + state + "," + pincode;

			// System.out.println(name+" "+email+" "+phno+" "+fullAddress+" "+paymentType);

			CartDaoImpl daoImpl = new CartDaoImpl(DBConnect.getConnection());

			List<Cart> blist = daoImpl.getBookByUser(id);
			HttpSession session=req.getSession();
			
			
			if(blist.isEmpty()) {
				session.setAttribute("failedMsg", "Add Item..");
				resp.sendRedirect("checkout.jsp");
				
			}else {
				BookOrderImpl orderImpl = new BookOrderImpl(DBConnect.getConnection());
				

				BookOrder b = null;
				ArrayList<BookOrder> orderList=new ArrayList<BookOrder>();
				Random r=new Random();
				
				for (Cart cart : blist) {
					b=new BookOrder();
					
	               b.setOrderId("BOOK-ORD-OO"+r.nextInt(1000));
	               b.setUsername(name);
	               b.setEmail(email);
	               b.setPhno(phno);
	               b.setFullAddress(fullAddress);
	               b.setBookName(cart.getBookName());
	               b.setAuthor(cart.getAuthor());
	               b.setPrice(cart.getPrice()+"");
	               b.setPaymentType(paymentType);
	               
	               orderList.add(b);
	              
				}

				if ("noselect".equals(paymentType)) {
					session.setAttribute("failedMsg", "Choose Payment Method..");
					resp.sendRedirect("checkout.jsp");
				} else {
					boolean f=orderImpl.saveOrder(orderList);
					
					if(f) {
						resp.sendRedirect("order_success.jsp");
					}else {
						session.setAttribute("failedMsg", "Your Order Failed..");
						resp.sendRedirect("checkout.jsp");
					}
				}
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
	}
}
