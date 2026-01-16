package com.poly.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import com.poly.module.User;

import jakarta.servlet.ServletContext;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@Controller
public class UserController {
	@Autowired
	HttpServletRequest rq;
	@Autowired
	private HttpServletRequest req;

	@Autowired
	private HttpSession session;

	@Autowired
	private ServletContext context;

	@Autowired
	private HttpServletResponse response;

	@RequestMapping("user")
	public String display() {
		return "user-form";
	}

	@PostMapping("create")
	public String sendDetail() {
		String username = rq.getParameter("username");
		String pass = rq.getParameter("password");
		User u = new User(username, pass);
		rq.setAttribute("USER", u);
		session.setAttribute("USER", u);

		// Set user attribute in ServletContext
		context.setAttribute("USER", u);

		// Add a cookie
		Cookie cookie = new Cookie("username", username);
		response.addCookie(cookie);
		return "detail";
	}
}
