<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:useBean id="regForm" class="lk.jiat.bookverseportal.model.MemberBean" scope="request">
    <jsp:setProperty name="regForm" property="*" />
</jsp:useBean>
<jsp:setProperty name="regForm" property="password" value="" />

<jsp:include page="/includes/header.jsp">
    <jsp:param name="pageTitle" value="Register" />
    <jsp:param name="activePage" value="register" />
</jsp:include>

<div class="max-w-3xl mx-auto grid grid-cols-1 md:grid-cols-5 bg-white dark:bg-stone-900 border border-stone-200 dark:border-stone-800 rounded overflow-hidden">
    <div class="md:col-span-2 bg-emerald-900 text-stone-100 p-6 flex flex-col justify-between gap-6">
        <div>
            <p class="text-xs text-amber-300 font-medium mb-2">Membership</p>
            <h1 class="text-2xl font-bold text-white mb-2">Join BookVerse</h1>
            <p class="text-sm text-stone-200 leading-relaxed">
                Create a free student reader profile to place holds on up to
                <c:out value="${initParam.maxBorrowLimit}" /> items and track returns online.
            </p>
        </div>

        <div class="border-t border-emerald-800 pt-4 text-xs text-stone-200 space-y-1">
            <p class="font-semibold text-amber-200">Desk Hours</p>
            <p><c:out value="${initParam.libraryHours}" /></p>
            <p class="text-stone-300"><c:out value="${initParam.supportEmail}" /></p>
        </div>
    </div>

    <div class="md:col-span-3 p-6 sm:p-8">
        <h2 class="text-xl font-semibold text-stone-900 dark:text-stone-100 mb-1">Register Reader Account</h2>
        <p class="text-sm text-stone-600 dark:text-stone-400 mb-5">Fill in your details below to get started.</p>

        <c:if test="${not empty requestScope.errorMessage}">
            <div class="mb-4 rounded border border-rose-200 bg-rose-50 px-4 py-3 text-sm text-rose-800 dark:border-rose-900 dark:bg-rose-950/40 dark:text-rose-300">
                <p><c:out value="${requestScope.errorMessage}" /></p>
                <c:if test="${not empty regForm.email}">
                    <p class="mt-1 text-xs">
                        Attempted email: <span class="font-medium"><c:out value="${regForm.email}" /></span>
                    </p>
                </c:if>
            </div>
        </c:if>

        <form method="post" action="${pageContext.request.contextPath}/library" class="space-y-4">
            <input type="hidden" name="action" value="register">

            <div>
                <label for="fullName" class="block text-xs font-medium text-stone-700 dark:text-stone-300 mb-1">Full Name</label>
                <input type="text" id="fullName" name="fullName" required
                       value="<c:out value='${regForm.fullName}' />"
                       placeholder="e.g. Kavindu Madushanka"
                       class="w-full rounded border border-stone-300 dark:border-stone-700 bg-stone-50 dark:bg-stone-950 px-3 py-2 text-sm text-stone-900 dark:text-stone-100 focus:outline-none focus:ring-2 focus:ring-emerald-700">
            </div>

            <div>
                <label for="email" class="block text-xs font-medium text-stone-700 dark:text-stone-300 mb-1">Email Address</label>
                <input type="email" id="email" name="email" required
                       value="<c:out value='${regForm.email}' />"
                       placeholder="you@example.lk"
                       class="w-full rounded border border-stone-300 dark:border-stone-700 bg-stone-50 dark:bg-stone-950 px-3 py-2 text-sm text-stone-900 dark:text-stone-100 focus:outline-none focus:ring-2 focus:ring-emerald-700">
            </div>

            <div>
                <label for="password" class="block text-xs font-medium text-stone-700 dark:text-stone-300 mb-1">Password</label>
                <input type="password" id="password" name="password" required minlength="4"
                       placeholder="At least 4 characters"
                       class="w-full rounded border border-stone-300 dark:border-stone-700 bg-stone-50 dark:bg-stone-950 px-3 py-2 text-sm text-stone-900 dark:text-stone-100 focus:outline-none focus:ring-2 focus:ring-emerald-700">
            </div>

            <div>
                <span class="block text-xs font-medium text-stone-700 dark:text-stone-300 mb-2">Reading Interests (optional)</span>
                <div class="grid grid-cols-1 sm:grid-cols-2 gap-2 text-sm text-stone-700 dark:text-stone-300">
                    <c:forEach var="entry" items="${applicationScope.categoryLabels}">
                        <c:set var="isChecked" value="false" scope="page" />
                        <c:forEach var="g" items="${paramValues.favoriteGenres}">
                            <c:if test="${g eq entry.key}">
                                <c:set var="isChecked" value="true" scope="page" />
                            </c:if>
                        </c:forEach>
                        <label class="inline-flex items-center gap-2">
                            <input type="checkbox" name="favoriteGenres"
                                   value="<c:out value='${entry.key}' />"
                                   ${isChecked ? 'checked' : ''}
                                   class="rounded border-stone-300 text-emerald-800 focus:ring-emerald-700">
                            <span><c:out value="${entry.value}" /></span>
                        </label>
                    </c:forEach>
                </div>

                <c:if test="${not empty paramValues.favoriteGenres}">
                    <p class="mt-2 text-xs text-stone-500 dark:text-stone-400">
                        Selected:
                        <c:forEach var="g" items="${paramValues.favoriteGenres}" varStatus="st">
                            <c:out value="${applicationScope.categoryLabels[g]}" /><c:if test="${not st.last}">, </c:if>
                        </c:forEach>
                    </p>
                </c:if>
            </div>

            <button type="submit"
                    class="w-full px-4 py-2 rounded bg-emerald-800 hover:bg-emerald-900 dark:bg-emerald-700 dark:hover:bg-emerald-600 text-white text-sm font-medium">
                Create Account
            </button>
        </form>

        <p class="mt-5 text-sm text-stone-600 dark:text-stone-400">
            Already registered?
            <a href="${pageContext.request.contextPath}/login.jsp"
               class="text-emerald-800 hover:underline dark:text-emerald-400 font-medium">
                Sign in
            </a>
        </p>
    </div>
</div>

<jsp:include page="/includes/footer.jsp" />
