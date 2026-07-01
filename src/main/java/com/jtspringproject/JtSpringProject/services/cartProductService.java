package com.jtspringproject.JtSpringProject.services;

import java.util.List;

import org.springframework.stereotype.Service;

import com.jtspringproject.JtSpringProject.dao.cartProductDao;
import com.jtspringproject.JtSpringProject.models.CartProduct;

@Service
public class cartProductService {

    private final cartProductDao cartProductDao;

    public cartProductService(cartProductDao cartProductDao) {
        this.cartProductDao = cartProductDao;
    }

    public CartProduct addCartProduct(CartProduct cartProduct) {
        return cartProductDao.addCartProduct(cartProduct);
    }

    public List<CartProduct> getCartProducts() {
        return cartProductDao.getCartProducts();
    }

    public void deleteCartProduct(Integer cartId, Integer productId) {
        cartProductDao.deleteCartProduct(cartId, productId);
    }
}