package lk.jiat.bookverseportal.model;

import java.io.Serializable;

public class MemberBean implements Serializable {
    private static final long serialVersionUID = 1L;

    private String memberId;
    private String fullName;
    private String email;
    private String password;
    private String role;
    private String[] favoriteGenres;

    public MemberBean() {
    }

    public MemberBean(String memberId, String fullName, String email,
                      String password, String role, String[] favoriteGenres) {
        this.memberId = memberId;
        this.fullName = fullName;
        this.email = email;
        this.password = password;
        this.role = role;
        this.favoriteGenres = favoriteGenres;
    }

    public String getMemberId() {
        return memberId;
    }

    public void setMemberId(String memberId) {
        this.memberId = memberId;
    }

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }

    public String[] getFavoriteGenres() {
        return favoriteGenres;
    }

    public void setFavoriteGenres(String[] favoriteGenres) {
        this.favoriteGenres = favoriteGenres;
    }
}
