package lk.jiat.bookverseportal.data;

import lk.jiat.bookverseportal.model.BookBean;
import lk.jiat.bookverseportal.model.MemberBean;
import lk.jiat.bookverseportal.model.ReservationBean;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class LibraryDataStore {
    private final Map<String, String> categoryLabels = new LinkedHashMap<String, String>();
    private final List<BookBean> books = new ArrayList<BookBean>();
    private final List<MemberBean> members = new ArrayList<MemberBean>();
    private final List<ReservationBean> reservations = new ArrayList<ReservationBean>();
    private final List<Map<String, String>> announcements = new ArrayList<Map<String, String>>();

    private int nextBookNumber = 9;
    private int nextMemberNumber = 2;
    private int nextReservationNumber = 3;

    public LibraryDataStore() {
        loadCategories();
        loadBooks();
        loadMembers();
        loadReservations();
        loadAnnouncements();
    }

    private void loadCategories() {
        categoryLabels.put("programming", "Programming & Software");
        categoryLabels.put("database", "Databases & Data");
        categoryLabels.put("science", "Science & Research");
        categoryLabels.put("history", "History & Culture");
        categoryLabels.put("literature", "Literature & Fiction");
    }

    private void loadBooks() {
        books.add(new BookBean("B001", "Clean Code", "Robert C. Martin",
                "programming", "Book", 2008, 4, "978-0132350884",
                "Practical habits and guidelines for writing readable, maintainable software."));
        books.add(new BookBean("B002", "Java: The Complete Reference", "Herbert Schildt",
                "programming", "Book", 2021, 2, "978-1260463415",
                "Comprehensive handbook covering core Java syntax, libraries, and modern language features."));
        books.add(new BookBean("B003", "Fundamentals of Database Systems", "Ramez Elmasri",
                "database", "Book", 2015, 3, "978-0133970777",
                "Structured introduction to ER modeling, relational algebra, SQL, and database design."));
        books.add(new BookBean("B004", "Software Craft Weekly", "K. Bandara",
                "programming", "Journal", 2026, 0, "ISSN-2612-7741",
                "Weekly peer notes on testing, refactoring, and dependable engineering practices."));
        books.add(new BookBean("B005", "Popular Science Digest", "Vidya Media Desk",
                "science", "Magazine", 2026, 5, "ISSN-1804-9120",
                "Accessible monthly coverage of astronomy, ecology, and everyday applied science."));
        books.add(new BookBean("B006", "Practical SQL Handbook", "Tharindu Jayasinghe",
                "database", "E-Resource", 2025, 6, "978-955-2041-18",
                "Digital workbook with worked examples for joins, indexing, and reporting queries."));
        books.add(new BookBean("B007", "Ceylon Heritage Notes", "S. Wickramasinghe",
                "history", "Book", 2019, 1, "978-955-6312-09",
                "Collected essays documenting historic sites, trade routes, and local traditions."));
        books.add(new BookBean("B008", "Gamperaliya (English Edition)", "Martin Wickramasinghe",
                "literature", "Book", 2013, 3, "978-955-5520-44",
                "Classic Sri Lankan novel portraying social change in a quiet southern village."));
    }

    private void loadMembers() {
        members.add(new MemberBean("M001", "Kavindu Madushanka", "kavindu@bookverse.lk",
                "member123", "MEMBER", new String[]{"programming", "science"}));
        members.add(new MemberBean("S001", "Dilini Rathnayake", "dilini@bookverse.lk",
                "staff123", "STAFF", new String[]{"literature", "history"}));
    }

    private void loadReservations() {
        reservations.add(new ReservationBean("R001", "M001", "Kavindu Madushanka",
                "B002", "Java: The Complete Reference", "2026-12-12", "2026-12-26", "Borrowed"));
        reservations.add(new ReservationBean("R002", "M001", "Kavindu Madushanka",
                "B003", "Fundamentals of Database Systems", "2026-11-20", "2026-12-04", "Returned"));
    }

    private void loadAnnouncements() {
        announcements.add(createAnnouncement("2026-12-22",
                "Exam Week Extended Hours",
                "Reading desks and the pickup counter remain open until 8:30 PM on weekdays during the semester exam period."));
        announcements.add(createAnnouncement("2026-12-14",
                "Print & Digital Copy Limits",
                "Members may hold up to 5 active titles across print books, journals, and e-resources at the same time."));
        announcements.add(createAnnouncement("2026-12-05",
                "Weekend System Maintenance",
                "Online holds may pause briefly on Sunday between 7:00 AM and 8:00 AM for routine catalogue indexing."));
    }

    private Map<String, String> createAnnouncement(String date, String title, String message) {
        Map<String, String> item = new HashMap<String, String>();
        item.put("date", date);
        item.put("title", title);
        item.put("message", message);
        return item;
    }

    public synchronized Map<String, String> getCategoryLabels() {
        return new LinkedHashMap<String, String>(categoryLabels);
    }

    public synchronized List<BookBean> getBooks() {
        return new ArrayList<BookBean>(books);
    }

    public synchronized List<BookBean> filterBooks(String keyword, String category, String[] types) {
        List<BookBean> result = new ArrayList<BookBean>();
        String cleanKeyword = keyword == null ? "" : keyword.trim().toLowerCase();
        String cleanCategory = category == null ? "" : category.trim().toLowerCase();

        for (int i = 0; i < books.size(); i++) {
            BookBean book = books.get(i);

            if (!cleanKeyword.isEmpty()) {
                String title = book.getTitle() == null ? "" : book.getTitle().toLowerCase();
                String author = book.getAuthor() == null ? "" : book.getAuthor().toLowerCase();
                String isbn = book.getIsbn() == null ? "" : book.getIsbn().toLowerCase();
                if (!title.contains(cleanKeyword) && !author.contains(cleanKeyword) && !isbn.contains(cleanKeyword)) {
                    continue;
                }
            }

            if (!cleanCategory.isEmpty() && !"all".equals(cleanCategory)) {
                String bookCat = book.getCategory() == null ? "" : book.getCategory().toLowerCase();
                if (!bookCat.equals(cleanCategory)) {
                    continue;
                }
            }

            if (types != null && types.length > 0) {
                boolean typeMatches = false;
                for (int j = 0; j < types.length; j++) {
                    if (types[j] != null && types[j].equalsIgnoreCase(book.getType())) {
                        typeMatches = true;
                        break;
                    }
                }
                if (!typeMatches) {
                    continue;
                }
            }

            result.add(book);
        }
        return result;
    }

    public synchronized BookBean findBookById(String id) {
        if (id == null) {
            return null;
        }
        for (int i = 0; i < books.size(); i++) {
            BookBean book = books.get(i);
            if (id.equals(book.getId())) {
                return book;
            }
        }
        return null;
    }

    public synchronized BookBean addBook(BookBean book) {
        String newId = String.format("B%03d", nextBookNumber);
        nextBookNumber++;
        book.setId(newId);
        books.add(book);
        return book;
    }

    public synchronized List<MemberBean> getMembers() {
        return new ArrayList<MemberBean>(members);
    }

    public synchronized MemberBean findMemberByEmail(String email) {
        if (email == null) {
            return null;
        }
        String target = email.trim().toLowerCase();
        for (int i = 0; i < members.size(); i++) {
            MemberBean member = members.get(i);
            if (member.getEmail() != null && member.getEmail().toLowerCase().equals(target)) {
                return member;
            }
        }
        return null;
    }

    public synchronized MemberBean authenticate(String email, String password) {
        if (email == null || password == null) {
            return null;
        }
        MemberBean member = findMemberByEmail(email);
        if (member != null && password.equals(member.getPassword())) {
            return member;
        }
        return null;
    }

    public synchronized MemberBean registerMember(MemberBean member) {
        if (member == null || findMemberByEmail(member.getEmail()) != null) {
            return null;
        }
        String newId = String.format("M%03d", nextMemberNumber);
        nextMemberNumber++;
        member.setMemberId(newId);
        if (member.getRole() == null || member.getRole().trim().isEmpty()) {
            member.setRole("MEMBER");
        }
        members.add(member);
        return member;
    }

    public synchronized List<ReservationBean> getReservationsByMember(String memberId) {
        List<ReservationBean> result = new ArrayList<ReservationBean>();
        if (memberId == null) {
            return result;
        }
        for (int i = 0; i < reservations.size(); i++) {
            ReservationBean res = reservations.get(i);
            if (memberId.equals(res.getMemberId())) {
                result.add(res);
            }
        }
        return result;
    }

    public synchronized List<ReservationBean> getAllReservations() {
        return new ArrayList<ReservationBean>(reservations);
    }

    public synchronized int countActiveReservations(String memberId) {
        int count = 0;
        if (memberId == null) {
            return 0;
        }
        for (int i = 0; i < reservations.size(); i++) {
            ReservationBean res = reservations.get(i);
            if (memberId.equals(res.getMemberId()) && !"Returned".equalsIgnoreCase(res.getStatus())) {
                count++;
            }
        }
        return count;
    }

    public synchronized ReservationBean reserveBook(MemberBean member, String bookId) {
        if (member == null || bookId == null) {
            return null;
        }
        BookBean book = findBookById(bookId);
        if (book == null || book.getCopies() <= 0) {
            return null;
        }

        book.setCopies(book.getCopies() - 1);
        LocalDate today = LocalDate.now();
        LocalDate due = today.plusDays(14);
        String newId = String.format("R%03d", nextReservationNumber);
        nextReservationNumber++;

        ReservationBean reservation = new ReservationBean(
                newId,
                member.getMemberId(),
                member.getFullName(),
                book.getId(),
                book.getTitle(),
                today.toString(),
                due.toString(),
                "Borrowed"
        );
        reservations.add(0, reservation);
        return reservation;
    }

    public synchronized boolean returnReservation(String reservationId, MemberBean actor) {
        if (reservationId == null || actor == null) {
            return false;
        }
        for (int i = 0; i < reservations.size(); i++) {
            ReservationBean res = reservations.get(i);
            if (reservationId.equals(res.getReservationId())) {
                if ("Returned".equalsIgnoreCase(res.getStatus())) {
                    return false;
                }
                boolean isStaff = "STAFF".equalsIgnoreCase(actor.getRole());
                boolean isOwner = actor.getMemberId() != null && actor.getMemberId().equals(res.getMemberId());
                if (!isStaff && !isOwner) {
                    return false;
                }

                res.setStatus("Returned");
                BookBean book = findBookById(res.getBookId());
                if (book != null) {
                    book.setCopies(book.getCopies() + 1);
                }
                return true;
            }
        }
        return false;
    }

    public synchronized List<Map<String, String>> getAnnouncements() {
        List<Map<String, String>> copy = new ArrayList<Map<String, String>>();
        for (int i = 0; i < announcements.size(); i++) {
            copy.add(new HashMap<String, String>(announcements.get(i)));
        }
        return copy;
    }

    public synchronized void addAnnouncement(String title, String message) {
        String date = LocalDate.now().toString();
        announcements.add(0, createAnnouncement(date, title.trim(), message.trim()));
    }

    public synchronized int getTotalBooksCount() {
        return books.size();
    }

    public synchronized int getAvailableCopiesTotal() {
        int total = 0;
        for (int i = 0; i < books.size(); i++) {
            total += books.get(i).getCopies();
        }
        return total;
    }

    public synchronized int getActiveReservationsCount() {
        int count = 0;
        for (int i = 0; i < reservations.size(); i++) {
            if (!"Returned".equalsIgnoreCase(reservations.get(i).getStatus())) {
                count++;
            }
        }
        return count;
    }

    public synchronized int getTotalMembersCount() {
        return members.size();
    }
}
