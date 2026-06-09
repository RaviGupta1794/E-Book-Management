package com.user.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.BookDaoImpl;
import com.dao.CartDaoImpl;
import com.db.DBConnect;
import com.entity.Book;
import com.entity.Cart;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
     try {
		int bid=Integer.parseInt(req.getParameter("bid"));
		int uid=Integer.parseInt(req.getParameter("uid"));
		
		BookDaoImpl daoImpl=new BookDaoImpl(DBConnect.getConnection());
		Book book=daoImpl.getBookById(bid);
		
		Cart cart=new Cart();
		cart.setBid(bid);
		cart.setUserid(uid);
		cart.setBookName(book.getBookName());
		cart.setAuthor(book.getAuthor());
		cart.setPrice(Double.parseDouble(book.getPrice()));
		cart.setTotalPrice(Double.parseDouble(book.getPrice()));
		
		CartDaoImpl cartDaoImpl=new CartDaoImpl(DBConnect.getConnection());
		boolean f=cartDaoImpl.addCart(cart);
		
		HttpSession session=req.getSession();
		
		if(f) {
			session.setAttribute("addCart", "Book Added to Cart");
			resp.sendRedirect("allnew.jsp");
		}else {
			session.setAttribute("failedCart", "Something wrong on server");
			resp.sendRedirect("allnew.jsp");
		}
		
	} catch (Exception e) {
		e.printStackTrace();
	}
	}

}
