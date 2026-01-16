package lab4jsp.bai5;

import org.springframework.beans.factory.annotation.Autowired;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import lab4jsp.bai4.ShoppingCartService;



@Controller
@RequestMapping("/cart")
public class ShoppingCartController {
	@Autowired
	ShoppingCartService cartService;
	@GetMapping("/view")
	public String view(Model model) {
		model.addAttribute("cart", cartService);
		model.addAttribute("countCart",cartService.getCount());
		model.addAttribute("amount", cartService.getAmount());
		return "bai5/cart";
	}
	
	@GetMapping("/add/{id}")
	public String add(@PathVariable("id") Integer id) {
		cartService.add(id);
		return "redirect:/cart/view";
	}
	
	@GetMapping("/clear")
	public String clear() {
		cartService.clear();
		return "redirect:/cart/view";
	}
	
	@PostMapping("/delete/{id}")
	public String delete(@PathVariable("id") Integer id) {
		cartService.remove(id);
		return "redirect:/cart/view";
	}
	
	@PostMapping("/update/{id}")
	public String update(@PathVariable("id") Integer id, @RequestParam("qty") Integer qty) {
		if (qty == 0) {
			cartService.remove(id);
		} else {
			cartService.update(id, qty);
		}
		return "redirect:/cart/view";
	}
	
	
}
