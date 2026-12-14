package com.javaweb.model;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

/**
 * Lưu trữ ngữ cảnh hội thoại và trang hiện tại của người dùng
 */
public class ConversationContext implements Serializable {
    private static final long serialVersionUID = 1L;

    private String currentPage;
    private String pageTitle;
    private Integer currentEntityId;
    private String currentEntityType;

    private List<SanPham> lastSearchResults = new ArrayList<>();
    private SanPham lastSelectedProduct;
    private Integer lastSelectedOrderId;

    private List<String> recentQueries = new ArrayList<>();
    private List<String> recentResponses = new ArrayList<>();

    public ConversationContext() {}

    public String getCurrentPage() {
        return currentPage;
    }

    public void setCurrentPage(String currentPage) {
        this.currentPage = currentPage;
    }

    public String getPageTitle() {
        return pageTitle;
    }

    public void setPageTitle(String pageTitle) {
        this.pageTitle = pageTitle;
    }

    public Integer getCurrentEntityId() {
        return currentEntityId;
    }

    public void setCurrentEntityId(Integer currentEntityId) {
        this.currentEntityId = currentEntityId;
    }

    public String getCurrentEntityType() {
        return currentEntityType;
    }

    public void setCurrentEntityType(String currentEntityType) {
        this.currentEntityType = currentEntityType;
    }

    public List<SanPham> getLastSearchResults() {
        return lastSearchResults;
    }

    public void setLastSearchResults(List<SanPham> lastSearchResults) {
        this.lastSearchResults = lastSearchResults != null ? lastSearchResults : new ArrayList<>();
    }

    public SanPham getLastSelectedProduct() {
        return lastSelectedProduct;
    }

    public void setLastSelectedProduct(SanPham lastSelectedProduct) {
        this.lastSelectedProduct = lastSelectedProduct;
    }

    public Integer getLastSelectedOrderId() {
        return lastSelectedOrderId;
    }

    public void setLastSelectedOrderId(Integer lastSelectedOrderId) {
        this.lastSelectedOrderId = lastSelectedOrderId;
    }

    public void addQuery(String query) {
        if (query != null) {
            recentQueries.add(query);
            if (recentQueries.size() > 10) {
                recentQueries.remove(0);
            }
        }
    }

    public void addResponse(String response) {
        if (response != null) {
            recentResponses.add(response);
            if (recentResponses.size() > 10) {
                recentResponses.remove(0);
            }
        }
    }

    public List<String> getRecentQueries() {
        return recentQueries;
    }

    public List<String> getRecentResponses() {
        return recentResponses;
    }
}
