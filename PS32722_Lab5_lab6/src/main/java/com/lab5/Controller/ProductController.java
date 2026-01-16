package com.lab5.Controller;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.lab5.Dao.ProductDAO;
import com.lab5.Service.SessionService;
import com.lab5.entity.Product;
import com.lab5.entity.Report;
import com.lab5.model.Session;

@Controller
public class ProductController {
	@Autowired
	ProductDAO dao;

	@Autowired
	SessionService session;

	@RequestMapping("/product/search")
	public String search(Model model, @RequestParam("min") Optional<Double> min,
			@RequestParam("max") Optional<Double> max) {
		double minPrice = min.orElse(Double.MIN_VALUE);
		double maxPrice = max.orElse(Double.MAX_VALUE);
		List<Product> items = dao.findByPrice(minPrice, maxPrice);
		model.addAttribute("items", items);
		return "product/search";
	}

///Bai 2
	@RequestMapping("/product/search-and-page")
	public String searchAndPage(Model model, @RequestParam("keywords") Optional<String> kw,
			@RequestParam("p") Optional<Integer> p) {
		String kwords = kw.orElse(session.get("keywords", ""));
		session.set("keywords", kwords);
		Pageable pageable = PageRequest.of(p.orElse(0), 3);
		Page<Product> pages = dao.findByKeywords("%" + kwords + "%", pageable);
		model.addAttribute("page", pages);
		return "product/search-and-page";
	}

	// Bai3
	@RequestMapping("/report/inventory-by-category")
	public String inventory(Model model) {
		List<Report> items = dao.gettest();
		model.addAttribute("items", items);
		return "report/inventory-by-category";
	}

	// bai5 SEARCH & PAGE (DSL)
	@RequestMapping("/product/search-and-page1")
	public String searchAndPage1(Model model, @RequestParam("keywords") Optional<String> kw,
			@RequestParam("p") Optional<Integer> p) {
		String kwords = kw.orElse(session.get("keywords", ""));
		session.set("keywords", kwords);
		Pageable pageable = PageRequest.of(p.orElse(0), 5);
		Page<Product> page = dao.findAllByNameLike("%" + kwords + "%", pageable);
		model.addAttribute("page", page);
		return "product/search-and-page1";
	}

	// bai6 search theo id or name
	@RequestMapping("/product/search-and-page2")
	public String searchAndPage2(Model model, @RequestParam("keywords") Optional<String> kw,
			@RequestParam("p") Optional<Integer> p) {
		String kwords = kw.orElse(session.get("keywords", ""));
		session.set("keywords", kwords);
		Pageable pageable = PageRequest.of(p.orElse(0), 5);
		Page<Product> page;
		try {
			Integer numberkword = Integer.parseInt(kwords);
			page = dao.findAllByIdIs(numberkword, pageable);
		} catch (Exception e) {
			page = dao.findAllByNameLike("%" + kwords + "%", pageable);
		}
		model.addAttribute("page", page);
		return "product/find_Id_or_name";
	}

}
