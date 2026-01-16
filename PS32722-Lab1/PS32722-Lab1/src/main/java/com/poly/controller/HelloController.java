package com.poly.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import jakarta.servlet.http.HttpServletRequest;


@Controller
public class HelloController {
	//http://localhost:8080/hello
	//@RequestMapping(value="/",method = RequestMethod.GET)
	public String showHello1() {
		return "helloword";
	}
	
	@RequestMapping("/hello")
	public String showHello() {
		return "helloword";
	}
	
	@GetMapping("/helloName")
	public String helloName() {
		
		return "helloword";
		
	}
	
	@GetMapping("/display")
	
	public String displayName(HttpServletRequest rq) {
		String  name = rq.getParameter("name");
		System.out.println("==>"+name);
		rq.setAttribute("name", name);
		return "display";
	}
	
}
