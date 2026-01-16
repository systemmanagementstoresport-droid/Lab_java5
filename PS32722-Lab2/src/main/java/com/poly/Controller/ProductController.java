package com.poly.Controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.poly.Module.Product;

@RequestMapping("product")
@Controller
public class ProductController {
	@GetMapping("form")
	public String form() {
		return "form2";
	}

	@PostMapping("save")
	public String save(Model model, @RequestParam("name") String name, @RequestParam("price") double price,
			@RequestParam("quantity") double quantity) {
		if (name.isEmpty() ) {
	        model.addAttribute("error", "Name are required fields");
	        return "form2";
	    }
		if (price < 0 || quantity<0 ) {
            model.addAttribute("error", "Price and quantity must be non-negative values");
            return "form2";

		}
		Product pr = new Product(name, price, quantity);
		model.addAttribute("name", "Sản Phẩm: " + pr.getName());
		model.addAttribute("price", "Giá: " + pr.getPrice());
		model.addAttribute("quantity", "Số Lượng: " + pr.getQuantity());
		return "form2";
	}

}
