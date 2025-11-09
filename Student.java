package com.example.model;

import jakarta.xml.bind.annotation.XmlRootElement;
// import javax.xml.bind.annotation.XmlRootElement; // Use this ONLY if you are on Tomcat 9

@XmlRootElement
public class Student {
    private String username;
    private String password;
    private String name;

    // You MUST have an empty constructor for JAXB
    public Student() {}

    public Student(String username, String password, String name) {
        this.username = username;
        this.password = password;
        this.name = name;
    }

    // Getters and Setters are required
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
}