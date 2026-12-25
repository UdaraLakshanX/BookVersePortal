package lk.jiat.bookverseportal.model;

import java.io.Serializable;

public class ReservationBean implements Serializable {
    private static final long serialVersionUID = 1L;

    private String reservationId;
    private String memberId;
    private String memberName;
    private String bookId;
    private String bookTitle;
    private String reservedDate;
    private String dueDate;
    private String status;

    public ReservationBean() {
    }

    public ReservationBean(String reservationId, String memberId, String memberName,
                           String bookId, String bookTitle, String reservedDate,
                           String dueDate, String status) {
        this.reservationId = reservationId;
        this.memberId = memberId;
        this.memberName = memberName;
        this.bookId = bookId;
        this.bookTitle = bookTitle;
        this.reservedDate = reservedDate;
        this.dueDate = dueDate;
        this.status = status;
    }

    public String getReservationId() {
        return reservationId;
    }

    public void setReservationId(String reservationId) {
        this.reservationId = reservationId;
    }

    public String getMemberId() {
        return memberId;
    }

    public void setMemberId(String memberId) {
        this.memberId = memberId;
    }

    public String getMemberName() {
        return memberName;
    }

    public void setMemberName(String memberName) {
        this.memberName = memberName;
    }

    public String getBookId() {
        return bookId;
    }

    public void setBookId(String bookId) {
        this.bookId = bookId;
    }

    public String getBookTitle() {
        return bookTitle;
    }

    public void setBookTitle(String bookTitle) {
        this.bookTitle = bookTitle;
    }

    public String getReservedDate() {
        return reservedDate;
    }

    public void setReservedDate(String reservedDate) {
        this.reservedDate = reservedDate;
    }

    public String getDueDate() {
        return dueDate;
    }

    public void setDueDate(String dueDate) {
        this.dueDate = dueDate;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}
