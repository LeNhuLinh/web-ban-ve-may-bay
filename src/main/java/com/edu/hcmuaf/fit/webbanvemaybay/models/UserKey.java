package com.edu.hcmuaf.fit.webbanvemaybay.models;

import java.time.LocalDateTime;

public class UserKey {
    private int id;
    private int userId;
    private String publicKey;
    private int status;
    private LocalDateTime createdAt;


    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }
    public String getPublicKey() { return publicKey; }
    public void setPublicKey(String publicKey) { this.publicKey = publicKey; }
    public int getStatus() { return status; }
    public void setStatus(int status) { this.status = status; }
    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }
}