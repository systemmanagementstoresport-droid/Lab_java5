package lab4jsp.bai4;

import java.util.Collection;

import java.util.HashMap;
import java.util.Map;

import org.springframework.stereotype.Service;

import lab4jsp.model.Item;
import lab4jsp.utils.Products;


@Service
public class ShoppingCartServiceImpl implements ShoppingCartService{
	Map<Integer,Item> map = new HashMap<Integer, Item>();
	@Override
	public Item add(Integer id) {
		Item item = map.get(id);
		if(item == null) {
			item = Products.item.get(id);
			item.setQty(1);
			map.put(id, item);//them
		}else {
			item = Products.item.get(id);
			item.setQty(item.getQty() + 1);
		}
		return item;
	}

	@Override
	public void remove(Integer id) {
		// TODO Auto-generated method stub
		map.remove(id);
		
	}

	@Override
	public Item update(Integer id,int qty) {
		Item item = map.get(id);
		item.setQty(qty);
		return item;
	}

	@Override
	public void clear() {
		// TODO Auto-generated method stub
		map.clear();
	}

	@Override
	public Collection<Item> getItems() {
		// TODO Auto-generated method stub
		return map.values();
	}

	@Override
	public int getCount() {
		// TODO Auto-generated method stub
		return (int) map.values().stream().mapToDouble(item -> item.getPrice()).sum();
	}

	@Override
	public double getAmount() {
		// TODO Auto-generated method stub
		return map.values().stream().mapToDouble(item -> item.getPrice()* item.getQty()).sum();
	}

}
