package org.springdemo.lab11;

import jakarta.persistence.*;

@Entity
public class Project {

    @Id
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "proj_seq_gen")
    @SequenceGenerator(name = "proj_seq_gen", sequenceName = "project_seq", allocationSize = 1)
    private Long id;

    private String title;

    // Constructors
    public Project() {}

    public Project(String title) {
        this.title = title;
    }

    // Getters and Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
}