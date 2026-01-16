package com.lab5.Dao;

import java.util.List;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.lab5.entity.Product;
import com.lab5.entity.Report;

public interface ProductDAO extends JpaRepository<Product, Integer> {

	@Query("SELECT o FROM Product o WHERE o.price BETWEEN ?1 AND ?2")
	List<Product> findByPrice(double minPrice, double maxPrice);

	List<Product> findByPriceBetween(double minPrice, double maxPrice);

	Page<Product> findAll(Pageable pageable);

	@Query("SELECT o FROM Product o WHERE o.name LIKE ?1")
	Page<Product> findByKeywords(String keywords, Pageable pageable);

	//bai5(dsl)
	Page<Product> findAllByNameLike(String keywords, Pageable pageable);
//	@Query("SELECT new Report(d.product.category, sum(d.price*d.quantity), "
//			+ " sum(d.quantity)) FROM OrderDetail d GROUP BY d.product.category")
//	List<Report> getInventoryByCategory();
	
	//bai3 hang tin kho
	@Query("SELECT new Report(o.category, sum(o.price), count(o)) " +
		       " FROM Product o" +
		       " GROUP BY o.category" +
		       " ORDER BY sum(o.price) DESC")
		List<Report> gettest();

	
///bai6
	Page <Product> findAllByIdIs(Integer keywords, Pageable pageable);
}
