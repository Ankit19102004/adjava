package com.app;

import java.util.Scanner;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;
import org.hibernate.query.Query;

import com.app.entity.Instructorr;
import com.app.entity.InstructorDetailss;

public class App {
	public static void main(String[] args) {
		Scanner sc = new Scanner(System.in);
		SessionFactory sessionFactory = new Configuration().configure("hibernate.cfg.xml").addAnnotatedClass(Instructorr.class).addAnnotatedClass(InstructorDetailss.class).buildSessionFactory();
		
		Session session = sessionFactory.openSession();
		session.beginTransaction();
		
		//persist
//		InstructorDetailss instructorDetails = new InstructorDetailss("mv.com","reading", null);
//		Instructorr instructor = new Instructorr("Anshika","Palewar",instructorDetails);
//		session.persist(instructor);
		
		//delete
//		System.out.println("Enter Instructor id: ");
//    	int id = sc.nextInt();
//    	Instructor instructor1 = session.get(Instructor.class, id);
//    	System.out.println(instructor1);
//    	session.remove(instructor1);
//    	System.out.println("Student with: "+instructor1.getId()+"deleted!!");
    	
    	Query<InstructorDetailss> query=session.createQuery("from InstructorDetailss where hobby = :hobby");
    	query.setParameter("hobby","reading");
    	query.getResultList().forEach(x->System.out.println(x));
    	
		session.getTransaction().commit();
		session.close();
		sessionFactory.close();
	}
}
