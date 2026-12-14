package com.javaweb.ai.registry;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Metadata thông tin một trang trong hệ thống
 */
public class PageInfo {
    private String url;
    private String name;
    private String purpose;
    private List<String> allowedRoles = new ArrayList<>();
    private List<String> features = new ArrayList<>();
    private List<String> relatedEntities = new ArrayList<>();
    private List<String> allowedActions = new ArrayList<>();
    private List<String> navigablePages = new ArrayList<>();
    private Map<String, String> keyUiElements = new HashMap<>();

    public PageInfo() {}

    public PageInfo(String url, String name, String purpose) {
        this.url = url;
        this.name = name;
        this.purpose = purpose;
    }

    public String getUrl() {
        return url;
    }

    public void setUrl(String url) {
        this.url = url;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getPurpose() {
        return purpose;
    }

    public void setPurpose(String purpose) {
        this.purpose = purpose;
    }

    public List<String> getAllowedRoles() {
        return allowedRoles;
    }

    public void setAllowedRoles(List<String> allowedRoles) {
        this.allowedRoles = allowedRoles;
    }

    public List<String> getFeatures() {
        return features;
    }

    public void setFeatures(List<String> features) {
        this.features = features;
    }

    public List<String> getRelatedEntities() {
        return relatedEntities;
    }

    public void setRelatedEntities(List<String> relatedEntities) {
        this.relatedEntities = relatedEntities;
    }

    public List<String> getAllowedActions() {
        return allowedActions;
    }

    public void setAllowedActions(List<String> allowedActions) {
        this.allowedActions = allowedActions;
    }

    public List<String> getNavigablePages() {
        return navigablePages;
    }

    public void setNavigablePages(List<String> navigablePages) {
        this.navigablePages = navigablePages;
    }

    public Map<String, String> getKeyUiElements() {
        return keyUiElements;
    }

    public void setKeyUiElements(Map<String, String> keyUiElements) {
        this.keyUiElements = keyUiElements;
    }

    public boolean isRoleAllowed(String userRole) {
        if (allowedRoles == null || allowedRoles.isEmpty() || allowedRoles.contains("All")) {
            return true;
        }
        if (userRole == null) {
            return allowedRoles.contains("Guest") || allowedRoles.contains("All");
        }
        return allowedRoles.stream().anyMatch(r -> r.equalsIgnoreCase(userRole));
    }
}
