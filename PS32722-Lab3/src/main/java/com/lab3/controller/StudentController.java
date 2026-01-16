package com.lab3.controller;

import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.ServletContext;
import javax.servlet.http.HttpServletRequest;
import javax.validation.Valid;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.validation.Errors;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

import com.lab3.model.Faculty;
import com.lab3.model.Student;

@Controller
public class StudentController {
	@Autowired
	ServletContext servletContext;
	@Autowired
	HttpServletRequest req;
	
	private static final String URL = "C:/Users/Admin/Documents/workspace-spring-tool-suite-4-4.15.3.RELEASE/Lab3/";
	
	@RequestMapping("/student/form")
	public String getForm(@ModelAttribute("sv") Student student) {
		student.setName("Nguyen Kieu A");
		student.setEmail("kieua5566@fpt.edu.vn");
		student.setMarks(9.0);
		student.setGender(false);
		student.setHobbies(Arrays.asList("Music"));
		student.setFaculty(new Faculty("IT","CNTT"));
		return "student/form";
	}
	//put Errors errors after @ModelAttribute 
	@RequestMapping("/student/save")
	public String save(@Valid @ModelAttribute("sv") Student sv,
					Errors errors,
					@RequestParam("attach-file") MultipartFile multipartFile
					) throws IllegalStateException,IOException{
		if(errors.hasErrors()) {
			req.setAttribute("errorMessage", "Some fields are not valid!");
			return "student/form";
		} else {
			sv.setName(sv.getName());
			sv.setEmail(sv.getEmail());
			sv.setMarks(sv.getMarks());
			sv.setGender(sv.isGender());
			sv.setHobbies(sv.getHobbies());
			sv.setFaculty(sv.getFaculty());
			if(!multipartFile.isEmpty()) {
				String filename = multipartFile.getOriginalFilename();
				File file = new File(URL + "docs/" + filename);
				if(!file.exists()) {
					file.mkdirs();
				}
				multipartFile.transferTo(file);
				req.setAttribute
				("message", "Save file successfully! File name: " 
				+ multipartFile.getOriginalFilename());
				System.out.println(file.getAbsolutePath());
			}
			return "student/form";
		}
	}
	
	@ModelAttribute("genders")
	public Map<Boolean, String> getGenders() {
		Map<Boolean, String> gendersMap = new HashMap<>();
		gendersMap.put(true, "Male");
		gendersMap.put(false, "Female");
		return gendersMap;
	}
	
	@ModelAttribute("hobbies")
	public List<String> getHobbies() {
		return Arrays.asList("Travelling","Music","Food","Sleep","Other");
	}
	
	@ModelAttribute("faculties")
	public List<Faculty> getFaculties() {
		List<Faculty> faculties = new ArrayList<>();
		faculties.add(new Faculty("IT","CNTT"));
		faculties.add(new Faculty("HT","DLNHKS"));
		faculties.add(new Faculty("DN","QLDN"));
		return faculties;
	}
}
