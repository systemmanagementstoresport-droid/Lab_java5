package lab4jsp.bai5;

import org.springframework.beans.factory.annotation.Autowired;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import lab4jsp.utils.Products;

@Controller
@RequestMapping("/item")
public class ItemController {
	@Autowired
	lab4jsp.bai4.ShoppingCartService cartService;
	@GetMapping("/index")
	public String index(Model model) {
		model.addAttribute("item", Products.item.values());
		model.addAttribute("count", cartService.getCount());
		return "bai5/index";
	}
}
