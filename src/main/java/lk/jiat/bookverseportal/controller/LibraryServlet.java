package lk.jiat.bookverseportal.controller;

import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import lk.jiat.bookverseportal.data.LibraryDataStore;
import lk.jiat.bookverseportal.model.BookBean;
import lk.jiat.bookverseportal.model.MemberBean;
import lk.jiat.bookverseportal.model.ReservationBean;

import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class LibraryServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final int COOKIE_MAX_AGE = 7 * 24 * 60 * 60;

    @Override
    public void init() throws ServletException {
        super.init();
        ServletContext context = getServletContext();
        LibraryDataStore store = new LibraryDataStore();
        context.setAttribute("libraryStore", store);
        context.setAttribute("categoryLabels", store.getCategoryLabels());
    }

    private LibraryDataStore getStore() {
        ServletContext context = getServletContext();
        LibraryDataStore store = (LibraryDataStore) context.getAttribute("libraryStore");
        if (store == null) {
            store = new LibraryDataStore();
            context.setAttribute("libraryStore", store);
            context.setAttribute("categoryLabels", store.getCategoryLabels());
        }
        return store;
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null || action.trim().isEmpty()) {
            action = "home";
        } else {
            action = action.trim();
        }

        LibraryDataStore store = getStore();

        if ("books".equals(action)) {
            handleBooksList(req, resp, store);
        } else if ("details".equals(action)) {
            handleBookDetails(req, resp, store);
        } else if ("dashboard".equals(action)) {
            handleDashboard(req, resp, store);
        } else if ("staff".equals(action)) {
            handleStaffPanel(req, resp, store);
        } else if ("preferences".equals(action)) {
            req.getRequestDispatcher("/preferences.jsp").forward(req, resp);
        } else if ("logout".equals(action)) {
            handleLogout(req, resp);
        } else {
            req.getRequestDispatcher("/index.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");
        if (action == null) {
            action = "";
        } else {
            action = action.trim();
        }

        LibraryDataStore store = getStore();

        if ("login".equals(action)) {
            handleLogin(req, resp, store);
        } else if ("register".equals(action)) {
            handleRegister(req, resp, store);
        } else if ("reserve".equals(action)) {
            handleReserve(req, resp, store);
        } else if ("returnBook".equals(action)) {
            handleReturnBook(req, resp, store);
        } else if ("addBook".equals(action)) {
            handleAddBook(req, resp, store);
        } else if ("addAnnouncement".equals(action)) {
            handleAddAnnouncement(req, resp, store);
        } else if ("savePreferences".equals(action)) {
            handleSavePreferences(req, resp);
        } else {
            resp.sendRedirect(req.getContextPath() + "/library?action=home");
        }
    }

    private void handleBooksList(HttpServletRequest req, HttpServletResponse resp, LibraryDataStore store)
            throws ServletException, IOException {
        String keyword = req.getParameter("keyword");
        String category = req.getParameter("category");
        String[] types = req.getParameterValues("type");

        List<BookBean> filteredBooks = store.filterBooks(keyword, category, types);
        Map<String, Boolean> selectedTypeMap = new HashMap<String, Boolean>();
        if (types != null) {
            for (int i = 0; i < types.length; i++) {
                if (types[i] != null) {
                    selectedTypeMap.put(types[i], Boolean.TRUE);
                }
            }
        }

        req.setAttribute("filteredBooks", filteredBooks);
        req.setAttribute("selectedTypeMap", selectedTypeMap);
        req.getRequestDispatcher("/books.jsp").forward(req, resp);
    }

    private void handleBookDetails(HttpServletRequest req, HttpServletResponse resp, LibraryDataStore store)
            throws ServletException, IOException {
        String id = req.getParameter("id");
        BookBean book = store.findBookById(id);
        if (book == null) {
            resp.setStatus(HttpServletResponse.SC_NOT_FOUND);
            req.setAttribute("errorMessage", "The requested library item could not be found.");
            req.getRequestDispatcher("/error.jsp").forward(req, resp);
            return;
        }
        req.setAttribute("selectedBook", book);
        req.getRequestDispatcher("/book-details.jsp").forward(req, resp);
    }

    private void handleDashboard(HttpServletRequest req, HttpServletResponse resp, LibraryDataStore store)
            throws ServletException, IOException {
        MemberBean loggedUser = getLoggedUser(req);
        if (loggedUser != null) {
            req.setAttribute("userReservations", store.getReservationsByMember(loggedUser.getMemberId()));
        }
        req.getRequestDispatcher("/dashboard.jsp").forward(req, resp);
    }

    private void handleStaffPanel(HttpServletRequest req, HttpServletResponse resp, LibraryDataStore store)
            throws ServletException, IOException {
        MemberBean loggedUser = getLoggedUser(req);
        if (loggedUser == null || !"STAFF".equalsIgnoreCase(loggedUser.getRole())) {
            req.setAttribute("errorMessage", "Please sign in with a staff account to access the staff panel.");
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
            return;
        }
        req.setAttribute("allMembers", store.getMembers());
        req.setAttribute("allReservations", store.getAllReservations());
        req.getRequestDispatcher("/staff-panel.jsp").forward(req, resp);
    }

    private void handleLogout(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        HttpSession session = req.getSession(false);
        if (session != null) {
            session.invalidate();
        }
        resp.sendRedirect(req.getContextPath() + "/index.jsp?msg=loggedout");
    }

    private void handleLogin(HttpServletRequest req, HttpServletResponse resp, LibraryDataStore store)
            throws ServletException, IOException {
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String remember = req.getParameter("remember");

        if (isBlank(email) || isBlank(password)) {
            req.setAttribute("errorMessage", "Please enter both email address and password.");
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
            return;
        }

        MemberBean user = store.authenticate(email, password);
        if (user == null) {
            req.setAttribute("errorMessage", "Invalid email address or password.");
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
            return;
        }

        HttpSession session = req.getSession(true);
        session.setAttribute("loggedUser", user);

        Cookie emailCookie;
        if ("on".equals(remember)) {
            emailCookie = new Cookie("rememberedEmail", email.trim());
            emailCookie.setMaxAge(COOKIE_MAX_AGE);
        } else {
            emailCookie = new Cookie("rememberedEmail", "");
            emailCookie.setMaxAge(0);
        }
        emailCookie.setHttpOnly(true);
        emailCookie.setPath(getCookiePath(req));
        resp.addCookie(emailCookie);

        if ("STAFF".equalsIgnoreCase(user.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/library?action=staff");
        } else {
            resp.sendRedirect(req.getContextPath() + "/library?action=dashboard");
        }
    }

    private void handleRegister(HttpServletRequest req, HttpServletResponse resp, LibraryDataStore store)
            throws ServletException, IOException {
        String fullName = req.getParameter("fullName");
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String[] favoriteGenres = req.getParameterValues("favoriteGenres");

        if (isBlank(fullName) || isBlank(email) || !email.contains("@") || password == null || password.length() < 4) {
            req.setAttribute("errorMessage", "Provide a name, valid email address, and password of at least 4 characters.");
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
            return;
        }

        if (store.findMemberByEmail(email) != null) {
            req.setAttribute("errorMessage", "An account with that email address already exists.");
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
            return;
        }

        if (favoriteGenres == null) {
            favoriteGenres = new String[0];
        }

        MemberBean newMember = new MemberBean(null, fullName.trim(), email.trim(), password, "MEMBER", favoriteGenres);
        MemberBean saved = store.registerMember(newMember);
        if (saved == null) {
            req.setAttribute("errorMessage", "Unable to complete registration. Please try again.");
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
            return;
        }

        HttpSession session = req.getSession(true);
        session.setAttribute("loggedUser", saved);
        resp.sendRedirect(req.getContextPath() + "/library?action=dashboard&msg=registered");
    }

    private void handleReserve(HttpServletRequest req, HttpServletResponse resp, LibraryDataStore store)
            throws ServletException, IOException {
        MemberBean loggedUser = getLoggedUser(req);
        if (loggedUser == null) {
            req.setAttribute("errorMessage", "Please sign in to reserve library items.");
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
            return;
        }

        String bookId = req.getParameter("bookId");
        BookBean book = store.findBookById(bookId);
        if (book == null) {
            resp.setStatus(HttpServletResponse.SC_NOT_FOUND);
            req.setAttribute("errorMessage", "The selected book was not found.");
            req.getRequestDispatcher("/error.jsp").forward(req, resp);
            return;
        }

        int maxLimit = getMaxBorrowLimit();
        int activeCount = store.countActiveReservations(loggedUser.getMemberId());
        if (activeCount >= maxLimit) {
            req.setAttribute("selectedBook", book);
            req.setAttribute("errorMessage", "Borrow limit reached (" + maxLimit + " active items). Return an item first.");
            req.getRequestDispatcher("/book-details.jsp").forward(req, resp);
            return;
        }

        if (book.getCopies() <= 0) {
            req.setAttribute("selectedBook", book);
            req.setAttribute("errorMessage", "No copies are currently available for reservation.");
            req.getRequestDispatcher("/book-details.jsp").forward(req, resp);
            return;
        }

        ReservationBean created = store.reserveBook(loggedUser, bookId);
        if (created == null) {
            req.setAttribute("selectedBook", book);
            req.setAttribute("errorMessage", "Could not complete reservation. Please try again.");
            req.getRequestDispatcher("/book-details.jsp").forward(req, resp);
            return;
        }

        resp.sendRedirect(req.getContextPath() + "/library?action=dashboard&msg=reserved");
    }

    private void handleReturnBook(HttpServletRequest req, HttpServletResponse resp, LibraryDataStore store)
            throws ServletException, IOException {
        MemberBean loggedUser = getLoggedUser(req);
        if (loggedUser == null) {
            req.setAttribute("errorMessage", "Please sign in to manage reservations.");
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
            return;
        }

        String reservationId = req.getParameter("reservationId");
        boolean returned = store.returnReservation(reservationId, loggedUser);
        String msg = returned ? "returned" : "error";

        if ("STAFF".equalsIgnoreCase(loggedUser.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/library?action=staff&msg=" + msg);
        } else {
            resp.sendRedirect(req.getContextPath() + "/library?action=dashboard&msg=" + msg);
        }
    }

    private void handleAddBook(HttpServletRequest req, HttpServletResponse resp, LibraryDataStore store)
            throws ServletException, IOException {
        MemberBean loggedUser = getLoggedUser(req);
        if (loggedUser == null || !"STAFF".equalsIgnoreCase(loggedUser.getRole())) {
            req.setAttribute("errorMessage", "Staff authorization is required to add catalog items.");
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
            return;
        }

        String title = req.getParameter("title");
        String author = req.getParameter("author");
        String isbn = req.getParameter("isbn");
        String category = req.getParameter("category");
        String type = req.getParameter("type");
        String yearStr = req.getParameter("year");
        String copiesStr = req.getParameter("copies");
        String description = req.getParameter("description");

        Map<String, String> categories = store.getCategoryLabels();
        int year;
        int copies;
        try {
            year = Integer.parseInt(yearStr == null ? "" : yearStr.trim());
            copies = Integer.parseInt(copiesStr == null ? "" : copiesStr.trim());
        } catch (NumberFormatException e) {
            forwardStaffError(req, resp, store, "Year and copies must be valid whole numbers.");
            return;
        }

        if (isBlank(title) || isBlank(author) || isBlank(isbn) || isBlank(type)
                || category == null || !categories.containsKey(category.trim())
                || year < 1800 || year > 2030 || copies < 0) {
            forwardStaffError(req, resp, store, "Please fill all required book fields with valid values (year 1800-2030, copies 0+).");
            return;
        }

        String cleanDescription = description == null ? "" : description.trim();
        BookBean book = new BookBean(null, title.trim(), author.trim(), category.trim(),
                type.trim(), year, copies, isbn.trim(), cleanDescription);
        store.addBook(book);
        resp.sendRedirect(req.getContextPath() + "/library?action=staff&msg=bookAdded");
    }

    private void handleAddAnnouncement(HttpServletRequest req, HttpServletResponse resp, LibraryDataStore store)
            throws ServletException, IOException {
        MemberBean loggedUser = getLoggedUser(req);
        if (loggedUser == null || !"STAFF".equalsIgnoreCase(loggedUser.getRole())) {
            req.setAttribute("errorMessage", "Staff authorization is required to post announcements.");
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
            return;
        }

        String title = req.getParameter("title");
        String message = req.getParameter("message");
        if (isBlank(title) || isBlank(message)) {
            forwardStaffError(req, resp, store, "Both announcement title and message are required.");
            return;
        }

        store.addAnnouncement(title, message);
        resp.sendRedirect(req.getContextPath() + "/library?action=staff&msg=announcementAdded");
    }

    private void handleSavePreferences(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String theme = req.getParameter("theme");
        if (!"dark".equals(theme)) {
            theme = "light";
        }

        String itemsPerPage = req.getParameter("itemsPerPage");
        if (!"4".equals(itemsPerPage) && !"6".equals(itemsPerPage) && !"8".equals(itemsPerPage)) {
            itemsPerPage = "6";
        }

        Cookie themeCookie = new Cookie("displayTheme", theme);
        themeCookie.setHttpOnly(true);
        themeCookie.setMaxAge(COOKIE_MAX_AGE);
        themeCookie.setPath(getCookiePath(req));
        resp.addCookie(themeCookie);

        HttpSession session = req.getSession(true);
        session.setAttribute("itemsPerPage", itemsPerPage);
        resp.sendRedirect(req.getContextPath() + "/library?action=preferences&msg=saved");
    }

    private void forwardStaffError(HttpServletRequest req, HttpServletResponse resp,
                                   LibraryDataStore store, String message) throws ServletException, IOException {
        req.setAttribute("errorMessage", message);
        req.setAttribute("allMembers", store.getMembers());
        req.setAttribute("allReservations", store.getAllReservations());
        req.getRequestDispatcher("/staff-panel.jsp").forward(req, resp);
    }

    private MemberBean getLoggedUser(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        if (session == null) {
            return null;
        }
        return (MemberBean) session.getAttribute("loggedUser");
    }

    private int getMaxBorrowLimit() {
        String param = getServletContext().getInitParameter("maxBorrowLimit");
        if (param == null) {
            return 5;
        }
        try {
            return Integer.parseInt(param.trim());
        } catch (NumberFormatException e) {
            return 5;
        }
    }

    private String getCookiePath(HttpServletRequest req) {
        String path = req.getContextPath();
        return (path == null || path.isEmpty()) ? "/" : path;
    }

    private boolean isBlank(String value) {
        return value == null || value.trim().isEmpty();
    }
}
