package com.admin.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.BookDaoImpl;
import com.db.DBConnect;
import com.entity.Book;

@WebServlet("/edit_books")
public class EditBookServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		try {
			int id=Integer.parseInt(req.getParameter("bid"));
			String bookName = req.getParameter("bname");
			String author = req.getParameter("author");
			String price = req.getParameter("price");
			String status = req.getParameter("status");
			
			Book book=new Book();
			book.setBookId(id);
			book.setBookName(bookName);
			book.setAuthor(author);
			book.setPrice(price);
			book.setStatus(status);
			
			BookDaoImpl  daoImpl=new BookDaoImpl(DBConnect.getConnection());
			boolean f=daoImpl.updateEditBooks(book);
			HttpSession session=req.getSession();

			if(f) {
				session.setAttribute("succMsg", "Book Updated Successfully...");
				resp.sendRedirect("admin/all_books.jsp");
				
			}else {
				session.setAttribute("failedMsg", "Something Wrong on Server...");
				resp.sendRedirect("admin/all_books.jsp");
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
}
