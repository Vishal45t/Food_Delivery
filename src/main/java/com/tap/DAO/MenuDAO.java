package com.tap.DAO;

import java.util.List;
import com.tap.Model.Menu;

public interface MenuDAO {

    Menu getMenu(int menuId);

    List<Menu> getAllMenus();

    List<Menu> getMenusByRestaurantId(int restaurantId);
}