package com.lab5.Controller;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.lab5.Dao.ProductDAO;
import com.lab5.Service.SessionService;
import com.lab5.entity.Product;

@Controller
public class SearchNameandIDController {
	@Autowired
	ProductDAO dao;

	@Autowired
	SessionService session;

	@RequestMapping("/product/search1")
	public String search(Model model, @RequestParam("min") Optional<Double> min,
			@RequestParam("max") Optional<Double> max) {
		double minPrice = min.orElse(Double.MIN_VALUE);
		double maxPrice = max.orElse(Double.MAX_VALUE);
		List<Product> items = dao.findByPriceBetween(minPrice, maxPrice);
		model.addAttribute("items", items);
		return "product/search1";
	}
}
