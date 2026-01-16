package com.poly.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.RequestMapping;

import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@Controller
public class StudentController {
	@Autowired
	private HttpServletResponse response;
	@RequestMapping("/student/form")
	public String showForm() {
		
	return "student-form";
	}
	@RequestMapping("/student/save")
	public String saveData(HttpServletRequest rq, ModelMap model) {
	String name = rq.getParameter("name");
	String mark = rq.getParameter("mark");
	String major = rq.getParameter("major");
	
	model.addAttribute("name", name);
	model.addAttribute("mark",mark +" "+ "Điểm");
	model.addAttribute("major",major );
		Cookie cook = new Cookie("name", name);
		response.addCookie(cook);
	return "student-infor";
	}
}
