package com.tech.blog.entities;

// This class handles messages like error or success notifications
public class Message {

    private String content;   // The actual message text
    private String type;      // Type: "error", "success", etc.
    private String cssClass;  // CSS class for styling in JSP

    // Constructor
    public Message(String content, String type, String cssClass) {
        this.content = content;
        this.type = type;
        this.cssClass = cssClass;
    }

    // Getter and Setter for content
    public String getContent() {
        return content;
    }
    public void setContent(String content) {
        this.content = content;
    }

    // Getter and Setter for type
    public String getType() {
        return type;
    }
    public void setType(String type) {
        this.type = type;
    }

    // Getter and Setter for cssClass
    public String getCssClass() {
        return cssClass;
    }
    public void setCssClass(String cssClass) {
        this.cssClass = cssClass;
    }
}
