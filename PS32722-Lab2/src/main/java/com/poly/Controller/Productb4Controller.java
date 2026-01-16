package com.poly.Controller;

import java.util.Arrays;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.poly.Module.Product;

import jakarta.servlet.http.HttpServletRequest;
@RequestMapping("/sanpham")
@Controller
public class Productb4Controller {
	@Autowired 
	HttpServletRequest rq;
	@GetMapping("form3")
	public String form() {
		Product p = new Product();
		p.setName("SamSungA53");
		p.setPrice(8600000.0);
		p.setQuantity(12.0);
		rq.setAttribute("p",p);
		return "sanpham/form_b4";
	}

	@PostMapping("save")
	public String save(@ModelAttribute("p2") Product p) {
		return "sanpham/form_b4";
	}
	@ModelAttribute("products")
	public List<Product> getItems() {
		return Arrays.asList(new Product("S23", 800.0, 12.0), new Product("S22",  500.0, 3.0));
	}
	

}
