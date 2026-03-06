package com.example.demo.entity;

import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "ai_search_history")
public class AISearchHistory {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String mood;
    private LocalDateTime searchTime;

    @Column(columnDefinition = "TEXT")
    private String suggestedProducts;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getMood() {
        return mood;
    }

    public void setMood(String mood) {
        this.mood = mood;
    }

    public LocalDateTime getSearchTime() {
        return searchTime;
    }

    public void setSearchTime(LocalDateTime searchTime) {
        this.searchTime = searchTime;
    }

    public String getSuggestedProducts() {
        return suggestedProducts;
    }

    public void setSuggestedProducts(String suggestedProducts) {
        this.suggestedProducts = suggestedProducts;
    }
}
