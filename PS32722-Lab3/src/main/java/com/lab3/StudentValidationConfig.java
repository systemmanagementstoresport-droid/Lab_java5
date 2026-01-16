package com.lab3;

import org.springframework.context.MessageSource;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.support.ReloadableResourceBundleMessageSource;

@Configuration
public class StudentValidationConfig {
	@Bean("StudentValidation")
	public MessageSource getMessageSource() {
		ReloadableResourceBundleMessageSource reloadableResourceBundleMessageSource
		= new ReloadableResourceBundleMessageSource();
		reloadableResourceBundleMessageSource.setBasename("classpath:messages/student.properties");
		reloadableResourceBundleMessageSource.setDefaultEncoding("utf-8");
		return reloadableResourceBundleMessageSource;
	}
}
