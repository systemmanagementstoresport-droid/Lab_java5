package com.lab5.Dao;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.lab5.entity.OrderDetail;
import com.lab5.entity.Report;

public interface OrderDetailDAO extends JpaRepository<OrderDetail, Long> {
	@Query("SELECT new Report(d.product.category, sum(d.price*d.quantity), "
			+ " sum(d.quantity)) FROM OrderDetail d GROUP BY d.product.category")
	List<Report> revenueByCategory();
}