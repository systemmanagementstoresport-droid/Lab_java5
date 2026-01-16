package com.lab3.model;

import java.util.List;

import javax.validation.constraints.DecimalMax;
import javax.validation.constraints.DecimalMin;
import javax.validation.constraints.Email;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotEmpty;
import javax.validation.constraints.NotNull;


public class Student {
	
	@NotBlank(message = "Enter your name")
	private String name;
	@NotBlank(message = "Enter email")
	@Email(message = "Invalid email format")
	private String email;
	@DecimalMin("0.0")
	@DecimalMax("10.0")
	@NotNull(message = "Enter your mark")
	private Double marks;
	@NotNull(message = "Choose your gender")
	private boolean gender;
	@NotNull(message = "Choose your faculty")
	private Faculty faculty;
	@NotEmpty(message = "Choose at least one hobby")
	private List<String> hobbies;

	public Student() {

	}

	public Student(String name, String email, Double marks, boolean gender, Faculty faculty, List<String> hobbies) {
		super();
		this.name = name;
		this.email = email;
		this.marks = marks;
		this.gender = gender;
		this.faculty = faculty;
		this.hobbies = hobbies;
	}

	public List<String> getHobbies() {
		return hobbies;
	}

	public void setHobbies(List<String> hobbies) {
		this.hobbies = hobbies;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public Double getMarks() {
		return marks;
	}

	public void setMarks(Double marks) {
		this.marks = marks;
	}

	public boolean isGender() {
		return gender;
	}

	public void setGender(boolean gender) {
		this.gender = gender;
	}

	public Faculty getFaculty() {
		return faculty;
	}

	public void setFaculty(Faculty faculty) {
		this.faculty = faculty;
	}

}
