package lk.jiat.bookverseportal.model;

import java.io.Serializable;

public class BookBean implements Serializable {
    private static final long serialVersionUID = 1L;

    private String id;
    private String title;
    private String author;
    private String category;
    private String type;
    private int year;
    private int copies;
    private String isbn;
    private String description;

    public BookBean() {
    }

    public BookBean(String id, String title, String author, String category,
                    String type, int year, int copies, String isbn, String description) {
        this.id = id;
        this.title = title;
        this.author = author;
        this.category = category;
        this.type = type;
        this.year = year;
        this.copies = copies;
        this.isbn = isbn;
        this.description = description;
    }

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getAuthor() {
        return author;
    }

    public void setAuthor(String author) {
        this.author = author;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public String getType() {
        return type;
    }

    public void setType(String type) {
        this.type = type;
    }

    public int getYear() {
        return year;
    }

    public void setYear(int year) {
        this.year = year;
    }

    public int getCopies() {
        return copies;
    }

    public void setCopies(int copies) {
        this.copies = copies;
    }

    public String getIsbn() {
        return isbn;
    }

    public void setIsbn(String isbn) {
        this.isbn = isbn;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }
}
