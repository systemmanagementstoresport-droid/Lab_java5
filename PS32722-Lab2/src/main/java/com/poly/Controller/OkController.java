package com.poly.Controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import jakarta.servlet.http.HttpServletRequest;
@RequestMapping("ctrl")
@Controller
public class OkController {
	@Autowired
	HttpServletRequest rq;
	
	@RequestMapping("ok")
	public String ok() {
		return "ok";
	}
	
	@PostMapping("ok")
	public String m1() {
		rq.setAttribute("message", "m1() Method");
		return "ok";
	}
	
	@GetMapping("ok")
	public String m2() {
		rq.setAttribute("message", "m2() Method");
		return "ok";
	}
	@RequestMapping(value = "ok", params = "x")
	public String m3() {
		rq.setAttribute("message", "m3() Method");
		return "ok";
	}
}
