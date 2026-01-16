package lab4jsp.bai2;

import java.io.File;


import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

import lab4jsp.bai1.CookieService;
import lab4jsp.bai1.ParamService;
import lab4jsp.bai1.SessionService;



@Controller
@RequestMapping("/account")
public class AccountController {

	@Autowired//lay cookie ra
	CookieService cookieService;
	@Autowired
	SessionService sessionService;
	@Autowired
	ParamService paramService;

	@GetMapping("/login")
	public String login1() {
		return "bai2/login";
	}

	@PostMapping("/login")
	public String login2(Model model, @RequestParam("attach") MultipartFile attch) {
		String username = paramService.getString("username", "");
		String password = paramService.getString("password", "");
		boolean rm = paramService.getBoolean("remember", false);

		if (username.equals("poly") && password.equals("123")) {
			if (rm) {//dung bo cookie luu vao may
				cookieService.add("user", username, 10);
				cookieService.add("pass", password, 10);
				cookieService.add("img", attch.getOriginalFilename(), 10);

			} else {//sai remove
				cookieService.remove("user");
				cookieService.remove("pass");
				cookieService.remove("img");
			}
			model.addAttribute("message", "login success");
		} else {
			model.addAttribute("message", "login failed");
		}
		File saveFile = paramService.save(attch, "photo");
		return "bai2/login";
	}
}
