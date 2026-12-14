package com.javaweb.model;

import java.io.Serializable;

/**
 * Thẻ hành động tương tác 1-click sâu trong AI Copilot Chat (Deep-linking)
 */
public class AICopilotActionCard implements Serializable {
    private static final long serialVersionUID = 1L;

    private String title;
    private String description;
    private String url;
    private String ctaText = "Đi đến trang này ngay ➔";
    private String badge = "Gợi ý hàng đầu";
    private String icon = "bi-arrow-right-circle";

    public AICopilotActionCard() {}

    public AICopilotActionCard(String title, String description, String url, String ctaText, String badge, String icon) {
        this.title = title;
        this.description = description;
        this.url = url;
        if (ctaText != null && !ctaText.trim().isEmpty()) {
            this.ctaText = ctaText;
        }
        if (badge != null && !badge.trim().isEmpty()) {
            this.badge = badge;
        }
        if (icon != null && !icon.trim().isEmpty()) {
            this.icon = icon;
        }
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getUrl() {
        return url;
    }

    public void setUrl(String url) {
        this.url = url;
    }

    public String getCtaText() {
        return ctaText;
    }

    public void setCtaText(String ctaText) {
        this.ctaText = ctaText;
    }

    public String getBadge() {
        return badge;
    }

    public void setBadge(String badge) {
        this.badge = badge;
    }

    public String getIcon() {
        return icon;
    }

    public void setIcon(String icon) {
        this.icon = icon;
    }
}

