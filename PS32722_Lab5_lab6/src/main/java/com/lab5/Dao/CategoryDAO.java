package com.lab5.Dao;


import org.springframework.data.jpa.repository.JpaRepository;

import com.lab5.entity.Category;



public interface CategoryDAO extends JpaRepository<Category, String>{

}
