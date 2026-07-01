package com.jtspringproject.JtSpringProject.dao;

import java.util.Collections;
import java.util.List;

import org.hibernate.SessionFactory;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import com.jtspringproject.JtSpringProject.models.CartProduct;
import com.jtspringproject.JtSpringProject.models.Product;

@Repository
public class cartProductDao {

    private final SessionFactory sessionFactory;

    public cartProductDao(SessionFactory sessionFactory) {
        this.sessionFactory = sessionFactory;
    }

    @Transactional
    public CartProduct addCartProduct(CartProduct cartProduct) {
        this.sessionFactory.getCurrentSession().save(cartProduct);
        return cartProduct;
    }

    @Transactional
    public List<CartProduct> getCartProducts() {

        return this.sessionFactory
                .getCurrentSession()
                .createQuery("from CartProduct", CartProduct.class)
                .list();
    }

    @Transactional
    public List<Product> getProductByCartID(Integer cart_id) {

        String sql =
                "SELECT product_id FROM cart_product WHERE cart_id = :cart_id";

        List<Integer> productIds =
                this.sessionFactory
                        .getCurrentSession()
                        .createNativeQuery(sql)
                        .setParameter("cart_id", cart_id)
                        .list();

        if (productIds.isEmpty()) {
            return Collections.emptyList();
        }

        sql =
                "SELECT * FROM product WHERE product_id IN (:product_ids)";

        return this.sessionFactory
                .getCurrentSession()
                .createNativeQuery(sql, Product.class)
                .setParameter("product_ids", productIds)
                .list();
    }

    @Transactional
    public void updateCartProduct(CartProduct cartProduct) {
        this.sessionFactory.getCurrentSession().update(cartProduct);
    }

    @Transactional
    public void deleteCartProduct(CartProduct cartProduct) {
        this.sessionFactory.getCurrentSession().delete(cartProduct);
    }

    // REMOVE ITEM FROM CART
    @Transactional
    public void deleteCartProduct(Integer cartId, Integer productId) {

        String sql =
                "DELETE FROM CART_PRODUCT WHERE cart_id = :cartId AND product_id = :productId";

        this.sessionFactory
                .getCurrentSession()
                .createNativeQuery(sql)
                .setParameter("cartId", cartId)
                .setParameter("productId", productId)
                .executeUpdate();
    }
}