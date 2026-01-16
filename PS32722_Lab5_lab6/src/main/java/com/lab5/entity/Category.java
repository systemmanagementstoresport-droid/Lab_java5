package com.lab5.entity;
import java.io.Serializable;
import java.util.Date;
import java.util.List;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.Id;
import javax.persistence.OneToMany;
import javax.persistence.Table;
import javax.persistence.Temporal;
import javax.persistence.TemporalType;
import javax.validation.constraints.Min;
import javax.validation.constraints.NotEmpty;

import com.fasterxml.jackson.annotation.JsonIgnore;

import lombok.Data;
import net.bytebuddy.implementation.bind.annotation.Empty;
@SuppressWarnings("serial")
@Data
@Entity 
@Table(name = "Categories")
public class Category implements Serializable{
	@Id
	String id;
	@NotEmpty(message="Ko duoc bo trong")
	String name;
	@Min(value = 0, message = "Giá không được âm")
	Double price;
	@Temporal(TemporalType.DATE)
	@Column(name = "Createdate")
	private Date createDate = new Date();
	String image;
	@JsonIgnore
	@OneToMany(mappedBy = "category")
	List<Product> products;
	
	   @Override
	    public String toString() {
	        return "Category{id=" + id + ", name='" + name + "'}";
	        // Bạn có thể thêm sản phẩm bằng cách dùng một stream nếu cần
	        // return "Category{id=" + id + ", name='" + name + "', products=" + products.stream().map(Product::getId).collect(Collectors.toList()) + "}";
	    }
}
