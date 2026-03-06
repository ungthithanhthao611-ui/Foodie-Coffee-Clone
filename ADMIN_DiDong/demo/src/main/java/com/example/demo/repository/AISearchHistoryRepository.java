package com.example.demo.repository;

import com.example.demo.entity.AISearchHistory;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface AISearchHistoryRepository extends JpaRepository<AISearchHistory, Long> {
}
