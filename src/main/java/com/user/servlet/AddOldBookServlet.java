package com.user.servlet;

import java.io.File;
import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import com.dao.BookDaoImpl;
import com.db.DBConnect;
import com.entity.Book;

@WebServlet("/add_old_books")
@MultipartConfig
public class AddOldBookServlet extends HttpServlet {
//
	//
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		try {
			String bookName=req.getParameter("bname");
			String author=req.getParameter("author");
			String price=req.getParameter("price");
			String categories="Old";
			String status="Active";
			Part part=req.getPart("bimg");
			String fileName=part.getSubmittedFileName();
			String userEmail=req.getParameter("user");
			
			Book book=new Book(bookName,author,price,categories,status,fileName,userEmail); 
			
			BookDaoImpl impl=new BookDaoImpl(DBConnect.getConnection());
			
		 
			boolean f=impl.addBooks(book);
			HttpSession session=req.getSession();
			
			if(f) {
				 String path=  getServletContext().getRealPath("")+"book";
				 
				  File file=new File(path);
				  
				  part.write(path+File.separator+fileName);
				//  System.out.println(path);
				
				
				session.setAttribute("succMsg", "Book Add Successfully...");
				resp.sendRedirect("sell_book.jsp");
			}else {
				session.setAttribute("failedMsg", "Something Wrong On Server...");
				resp.sendRedirect("sell_book.jsp");
			}
			
			
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
}
