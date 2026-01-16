package com.poly.Controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import org.springframework.ui.Model;

@Controller
public class ParamController {
	@RequestMapping("/param/form")
public String display() {
	return"form";
}
	@RequestMapping("/param/save/{x}")
	public String save(Model model,@RequestParam("y") String y, @PathVariable("x") String x ){
		model.addAttribute("x", x);
		model.addAttribute("y", y);
		return "form";
	}
}
