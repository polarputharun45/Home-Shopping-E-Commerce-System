package com.jtspringproject.JtSpringProject.controller;

import java.util.List;

import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.jtspringproject.JtSpringProject.models.Cart;
import com.jtspringproject.JtSpringProject.models.CartProduct;
import com.jtspringproject.JtSpringProject.models.Product;
import com.jtspringproject.JtSpringProject.models.User;
import com.jtspringproject.JtSpringProject.services.cartProductService;
import com.jtspringproject.JtSpringProject.services.cartService;
import com.jtspringproject.JtSpringProject.services.productService;
import com.jtspringproject.JtSpringProject.services.userService;

@Controller
public class CartController {

    private final cartService cartService;
    private final cartProductService cartProductService;
    private final productService productService;
    private final userService userService;

    public CartController(cartService cartService,
                          cartProductService cartProductService,
                          productService productService,
                          userService userService) {

        this.cartService = cartService;
        this.cartProductService = cartProductService;
        this.productService = productService;
        this.userService = userService;
    }

    // ================= CART PAGE =================

    @GetMapping("/cart")
    public String cartPage(Model model) {

        List<CartProduct> cartProducts =
                cartProductService.getCartProducts();

        double total = 0;

        for (CartProduct cp : cartProducts) {
            total += cp.getProduct().getPrice();
        }

        model.addAttribute("cartProducts", cartProducts);
        model.addAttribute("totalAmount", total);

        return "cart";
    }

    // ================= ADD TO CART =================

    @GetMapping("/addToCart")
    public String addToCart(@RequestParam("id") int productId) {

        String username = SecurityContextHolder
                .getContext()
                .getAuthentication()
                .getName();

        User user = userService.getUserByUsername(username);

        Product product = productService.getProduct(productId);

        Cart cart = new Cart();
        cart.setCustomer(user);

        cart = cartService.addCart(cart);

        CartProduct cartProduct = new CartProduct(cart, product);

        cartProductService.addCartProduct(cartProduct);

        System.out.println("Added Product = " + product.getName());

        return "redirect:/cart";
    }

    // ================= REMOVE FROM CART =================

    @GetMapping("/removeFromCart")
    public String removeFromCart(
            @RequestParam("cartId") Integer cartId,
            @RequestParam("productId") Integer productId) {

        cartProductService.deleteCartProduct(cartId, productId);

        System.out.println("Removed Product ID = " + productId);

        return "redirect:/cart";
    }

    // ================= CHECKOUT =================

    @GetMapping("/checkout")
    public String checkoutPage(Model model) {

        List<CartProduct> cartProducts =
                cartProductService.getCartProducts();

        double total = 0;

        for (CartProduct cp : cartProducts) {
            total += cp.getProduct().getPrice();
        }

        model.addAttribute("totalAmount", total);

        return "checkout";
    }

    // ================= PAYMENT =================

    @PostMapping("/processPayment")
    public String processPayment(
            @RequestParam("paymentMethod") String paymentMethod) {

        System.out.println("Payment Method = " + paymentMethod);

        return "redirect:/success";
    }

    // ================= SUCCESS PAGE =================

    @GetMapping("/success")
    public String successPage() {
        return "success";
    }
}