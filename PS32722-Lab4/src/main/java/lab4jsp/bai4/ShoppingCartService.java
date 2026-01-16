package lab4jsp.bai4;

import java.util.Collection;

import lab4jsp.model.Item;

public interface ShoppingCartService {
	Item add(Integer id);
	void remove(Integer id);
	Item update(Integer id, int qty);
	void clear();
	Collection<Item> getItems();
	int getCount();
	double getAmount();
}
