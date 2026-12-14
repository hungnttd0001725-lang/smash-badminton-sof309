package com.javaweb.model;

public class Banner {
    private int id;
    private String title;
    private String imageUrl;
    private String link;
    private boolean active;

    public Banner() {}

    public Banner(int id, String title, String imageUrl, String link, boolean active) {
        this.id = id;
        this.title = title;
        this.imageUrl = imageUrl;
        this.link = link;
        this.active = active;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }
    public String getLink() { return link; }
    public void setLink(String link) { this.link = link; }
    public boolean isActive() { return active; }
    public void setActive(boolean active) { this.active = active; }

}

