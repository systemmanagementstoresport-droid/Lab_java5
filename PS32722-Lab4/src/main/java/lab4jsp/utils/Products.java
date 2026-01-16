package lab4jsp.utils;

import java.util.HashMap;

import java.util.Map;

import lab4jsp.model.Item;

public class Products {
	public static Map<Integer, Item> item = new HashMap<Integer, Item>();
	static {
		item.put(1, new Item(1, "Laptop X", 23000.0, 0, "1.webp"));
		item.put(2, new Item(2, "Laptop 11", 25000.0, 0, "2.webp"));
		item.put(3, new Item(3, "Laptop 12", 27000.0, 0, "3.webp"));
		item.put(4, new Item(4, "Laptop 13", 29000.0, 0, "4.webp"));
		item.put(5, new Item(5, "Laptop 14", 44000.0, 0, "5.webp"));
		item.put(6, new Item(6, "Laptop 15", 55000.0, 0, "6.webp"));
	}
}
