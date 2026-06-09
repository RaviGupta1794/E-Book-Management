package com.dao;

import java.util.List;

import com.entity.Book;

public interface BookDao {
	public boolean addBooks(Book book);

	public List<Book> getAllBooks();

	public Book getBookById(int id);

	public boolean updateEditBooks(Book book);

	public boolean deleteBook(int id);

	public List<Book> getNewBook();

	public List<Book> getRecentBook();

	public List<Book> getOldBook();

	public List<Book> getAllRecentBook();

	public List<Book> getAllNewBook();

	public List<Book> getAllOldBook();
	
	public List<Book> getBookByOld(String email,String category);
	
	public boolean oldBookDelete(String category ,String email,int id);
	
	public List<Book> getBySearch(String ch);
}
