package com.javaweb.controller;

import jakarta.servlet.annotation.WebServlet;

/**
 * Forwarder / Alias cho WishlistServlet (hỗ trợ cả đường dẫn số nhiều /wishlists)
 */
@WebServlet(name = "WishlistsServlet", urlPatterns = {"/wishlists"})
public class WishlistsServlet extends WishlistServlet {
    private static final long serialVersionUID = 1L;
}
