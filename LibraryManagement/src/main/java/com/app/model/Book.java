package com.app.model;

import java.io.Serializable;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import lombok.Data;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Data
@Setter
@Getter
@NoArgsConstructor
@Entity
@Table
public class Book implements Serializable{
	@Id
	@GeneratedValue(strategy=GenerationType.IDENTITY)
	private int id;
	@Column(name="book_name")
	private String BookName;
	@Column(name="book_author")
	private String BookAuthor;
	@Column(name="book_price")
	private float BookPrice;
	
	public Book(String bookName, String bookAuthor, float bookPrice) {
		super();
		BookName = bookName;
		BookAuthor = bookAuthor;
		BookPrice = bookPrice;
	}
	
	
}
