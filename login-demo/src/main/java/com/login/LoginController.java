package com.login;

import java.util.HashMap;
import java.util.Map;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.servlet.ModelAndView;

@Controller
public class LoginController 
{
	Map<String, String> userList = new HashMap<String, String>();
	public LoginController()
	{
		userList.put("amit123", "amit");
		userList.put("manoj123", "manoj");
		userList.put("imran123", "imran");
	}
	@GetMapping("/login-form")  
	public String getLoginForm()
	{
		return "login-page";
	}
	
	@PostMapping("/authenticate-user") 
	public ModelAndView authenticateUser(String username, String password)
	{
		ModelAndView mv = new ModelAndView();
		if(!userList.containsKey(username))
		{
			mv.addObject("msg", "User with username "+username+" does not exist");
			mv.addObject("user", username);
			mv.setViewName("login-page");
			return mv;
		}
		String existingPassword = userList.get(username);
		if(!password.equals(existingPassword))
		{
			mv.addObject("msg", "Password is wrong");
			mv.addObject("user", username);
			mv.setViewName("login-page");
			return mv;
		}
		mv.setViewName("home-page");
		return mv;
	}
}
