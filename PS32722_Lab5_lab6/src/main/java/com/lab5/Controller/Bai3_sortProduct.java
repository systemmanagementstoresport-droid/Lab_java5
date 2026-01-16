package com.lab5.Controller;


import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.data.domain.Sort.Direction;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.lab5.Dao.CategoryDAO;
import com.lab5.entity.Category;

@Controller
public class Bai3_sortProduct {
	@Autowired
	CategoryDAO dao;
	
	@RequestMapping("/category1/sort")
	public String index(Model model, @RequestParam("field") Optional<String> field) {
	    Sort sort;
	    if (field.isPresent()) {
	        String sortField = field.get();
	        switch (sortField) {
	            case "price_asc":
	                sort = Sort.by(Direction.ASC, "price");
	                break;
	            case "price_desc":
	                sort = Sort.by(Direction.DESC, "price");
	                break;
	            case "name_asc":
	                sort = Sort.by(Direction.ASC, "name");
	                break;
	            case "name_desc":
	                sort = Sort.by(Direction.DESC, "name");
	                break;
	            default:
	                sort = Sort.by(Direction.ASC, sortField);
	                break;
	        }
	    } else {
	        sort = Sort.by(Direction.ASC, "name");
	    }

	    List<Category> categories = dao.findAll(sort);
	    model.addAttribute("items", categories);
	    return "/sapxep/index";
	}

	
	@RequestMapping("/category/page")
	public String paginate(Model model, @RequestParam("page") Optional<Integer> page) {
		Pageable pageable = PageRequest.of(page.orElse(0), 2);
		Page<Category> pages = dao.findAll(pageable);
		model.addAttribute("page", pages);
		return "/phantrang/index";
	}
}
