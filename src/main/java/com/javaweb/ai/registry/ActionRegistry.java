package com.javaweb.ai.registry;

import com.javaweb.model.NguoiDung;

import java.util.Arrays;
import java.util.Collections;
import java.util.HashSet;
import java.util.Set;

/**
 * ActionRegistry - Danh sách trắng (Whitelist) các hành động AI được phép thực hiện
 * Tuyệt đối không cho phép AI tự ý thực thi Javascript tùy tiện, URL ngoài danh sách, hay truy vấn DB tùy tiện.
 */
public class ActionRegistry {
    private static final ActionRegistry INSTANCE = new ActionRegistry();

    // Whitelist các Action ID được định nghĩa nghiêm ngặt
    public static final String ACTION_NAVIGATE = "NAVIGATE";
    public static final String ACTION_SEARCH_PRODUCTS = "SEARCH_PRODUCTS";
    public static final String ACTION_OPEN_PRODUCT = "OPEN_PRODUCT";
    public static final String ACTION_OPEN_ORDER = "OPEN_ORDER";
    public static final String ACTION_CHECK_STOCK = "CHECK_STOCK";
    public static final String ACTION_GUIDE_WORKFLOW = "GUIDE_WORKFLOW";
    public static final String ACTION_EXPLAIN_PAGE = "EXPLAIN_PAGE";

    private final Set<String> whitelistedActions = new HashSet<>(Arrays.asList(
            ACTION_NAVIGATE,
            ACTION_SEARCH_PRODUCTS,
            ACTION_OPEN_PRODUCT,
            ACTION_OPEN_ORDER,
            ACTION_CHECK_STOCK,
            ACTION_GUIDE_WORKFLOW,
            ACTION_EXPLAIN_PAGE
    ));

    private ActionRegistry() {}

    public static ActionRegistry getInstance() {
        return INSTANCE;
    }

    public boolean isWhitelisted(String action) {
        return action != null && whitelistedActions.contains(action.toUpperCase());
    }

    public boolean canExecute(String action, NguoiDung user, String targetUrl) {
        if (!isWhitelisted(action)) {
            return false;
        }

        // Kiểm tra an toàn điều hướng (Chỉ cho phép internal URL)
        if (ACTION_NAVIGATE.equalsIgnoreCase(action) || ACTION_OPEN_PRODUCT.equalsIgnoreCase(action) || ACTION_OPEN_ORDER.equalsIgnoreCase(action)) {
            if (targetUrl == null || targetUrl.trim().isEmpty()) {
                return false;
            }
            // Chặn protocol nguy hiểm
            String lower = targetUrl.toLowerCase().trim();
            if (lower.startsWith("javascript:") || lower.startsWith("data:") || lower.startsWith("//") || lower.contains("..")) {
                return false;
            }
            // Kiểm tra phân quyền truy cập Admin
            if (lower.contains("/admin/")) {
                return user != null && "Admin".equalsIgnoreCase(user.getVaiTro());
            }
        }

        return true;
    }

    public Set<String> getAllowedActions() {
        return Collections.unmodifiableSet(whitelistedActions);
    }
}
