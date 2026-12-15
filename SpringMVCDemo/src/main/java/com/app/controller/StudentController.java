package com.app.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;

import com.app.entity.Student;

@Controller
@RequestMapping("/student")
public class StudentController {
	@RequestMapping("/showForm")
	public String showForm(Model theModel)
	{
		Student student = new Student();
		theModel.addAttribute("theStudent", student);
		return "student-form";
	}
	
	@RequestMapping("/process")
	public String processForm(@ModelAttribute("theStudent") Student theStudent)
	{
		System.out.println(theStudent);
		return "student-confirmation";
	}
}
