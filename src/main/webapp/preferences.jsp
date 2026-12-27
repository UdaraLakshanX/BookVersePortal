<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<c:set var="pageNote" value="Display settings saved to your browser cookie and session." scope="page" />

<jsp:include page="/includes/header.jsp">
    <jsp:param name="pageTitle" value="Settings" />
    <jsp:param name="activePage" value="preferences" />
</jsp:include>

<div class="border-b border-stone-200 dark:border-stone-800 pb-3 mb-6">
    <h1 class="text-2xl font-bold text-stone-900 dark:text-stone-100">Reading &amp; Display Settings</h1>
    <p class="text-sm text-stone-600 dark:text-stone-300 mt-0.5">Choose your preferred reading theme and list length.</p>
</div>

<c:if test="${param.msg eq 'saved'}">
    <div class="mb-5 rounded border border-emerald-200 bg-emerald-50 px-4 py-3 text-sm text-emerald-900 dark:border-emerald-900 dark:bg-emerald-950/40 dark:text-emerald-200">
        <c:out value="${pageScope.pageNote}" />
    </div>
</c:if>

<section class="bg-white dark:bg-stone-900 border border-stone-200 dark:border-stone-800 rounded p-6 mb-6">
    <h2 class="text-lg font-semibold text-stone-900 dark:text-stone-100 mb-4">Appearance &amp; Pagination</h2>
    <c:set var="currentTheme" value="${cookie.displayTheme.value eq 'dark' ? 'dark' : 'light'}" scope="page" />
    <c:set var="currentLimit" value="${empty sessionScope.itemsPerPage ? '8' : sessionScope.itemsPerPage}" scope="page" />

    <form method="post" action="${pageContext.request.contextPath}/library" class="space-y-5 max-w-md">
        <input type="hidden" name="action" value="savePreferences">

        <div>
            <span class="block text-xs font-medium text-stone-700 dark:text-stone-300 mb-2">Reading Theme</span>
            <div class="flex items-center gap-6 text-sm text-stone-700 dark:text-stone-200">
                <label class="inline-flex items-center gap-2">
                    <input type="radio" name="theme" value="light"
                           ${currentTheme eq 'light' ? 'checked' : ''}
                           class="text-emerald-800 focus:ring-emerald-700">
                    <span>Light</span>
                </label>
                <label class="inline-flex items-center gap-2">
                    <input type="radio" name="theme" value="dark"
                           ${currentTheme eq 'dark' ? 'checked' : ''}
                           class="text-emerald-800 focus:ring-emerald-700">
                    <span>Dark</span>
                </label>
            </div>
        </div>

        <div>
            <label for="itemsPerPage" class="block text-xs font-medium text-stone-700 dark:text-stone-300 mb-1">
                Titles Shown Per Page
            </label>
            <select id="itemsPerPage" name="itemsPerPage"
                    class="w-full rounded border border-stone-300 dark:border-stone-700 bg-stone-50 dark:bg-stone-950 px-3 py-2 text-sm text-stone-900 dark:text-stone-100 focus:outline-none focus:ring-2 focus:ring-emerald-700">
                <option value="4" ${currentLimit eq '4' ? 'selected' : ''}>4 titles</option>
                <option value="6" ${currentLimit eq '6' ? 'selected' : ''}>6 titles</option>
                <option value="8" ${currentLimit eq '8' ? 'selected' : ''}>8 titles</option>
            </select>
        </div>

        <button type="submit"
                class="px-4 py-2 rounded bg-emerald-800 hover:bg-emerald-900 dark:bg-emerald-700 dark:hover:bg-emerald-600 text-white text-sm font-medium">
            Save Settings
        </button>
    </form>
</section>

<details class="bg-white dark:bg-stone-900 border border-stone-200 dark:border-stone-800 rounded">
    <summary class="cursor-pointer px-5 py-3.5 text-sm font-semibold text-stone-800 dark:text-stone-100 select-none hover:bg-stone-50 dark:hover:bg-stone-800/60 rounded">
        Browser &amp; Support Details (click to view)
    </summary>
    <div class="px-5 pb-5 pt-2 border-t border-stone-200 dark:border-stone-800 overflow-x-auto">
        <table class="w-full text-sm text-left border-collapse">
            <thead>
                <tr class="border-b border-stone-200 dark:border-stone-800 text-xs font-medium text-stone-500 dark:text-stone-400">
                    <th class="py-2 pr-4 w-1/3">Detail</th>
                    <th class="py-2">Value</th>
                </tr>
            </thead>
            <tbody class="divide-y divide-stone-200 dark:divide-stone-800">
                <tr>
                    <td class="py-2.5 pr-4 font-medium text-stone-700 dark:text-stone-300">Display Theme</td>
                    <td class="py-2.5 font-mono text-xs text-stone-800 dark:text-stone-200">
                        <c:out value="${empty cookie.displayTheme.value ? 'light (default)' : cookie.displayTheme.value}" />
                    </td>
                </tr>
                <tr>
                    <td class="py-2.5 pr-4 font-medium text-stone-700 dark:text-stone-300">Remembered Email</td>
                    <td class="py-2.5 font-mono text-xs text-stone-800 dark:text-stone-200">
                        <c:out value="${empty cookie['rememberedEmail'].value ? 'Not saved' : cookie['rememberedEmail'].value}" />
                    </td>
                </tr>
                <tr>
                    <td class="py-2.5 pr-4 font-medium text-stone-700 dark:text-stone-300">Items Per Page</td>
                    <td class="py-2.5 font-mono text-xs text-stone-800 dark:text-stone-200">
                        <c:out value="${empty sessionScope.itemsPerPage ? '8 (default)' : sessionScope.itemsPerPage}" />
                    </td>
                </tr>
                <tr>
                    <td class="py-2.5 pr-4 font-medium text-stone-700 dark:text-stone-300">Library Name</td>
                    <td class="py-2.5 text-stone-800 dark:text-stone-200">
                        <c:out value="${initParam.libraryName}" />
                    </td>
                </tr>
                <tr>
                    <td class="py-2.5 pr-4 font-medium text-stone-700 dark:text-stone-300">Borrowing Limit</td>
                    <td class="py-2.5 text-stone-800 dark:text-stone-200">
                        <c:out value="${initParam['maxBorrowLimit']}" /> active holds
                    </td>
                </tr>
                <tr>
                    <td class="py-2.5 pr-4 font-medium text-stone-700 dark:text-stone-300">Signed-In Reader</td>
                    <td class="py-2.5 text-stone-800 dark:text-stone-200">
                        <c:out value="${empty sessionScope.loggedUser ? 'Guest' : sessionScope.loggedUser.fullName}" />
                    </td>
                </tr>
                <tr>
                    <td class="py-2.5 pr-4 font-medium text-stone-700 dark:text-stone-300">Request Method &amp; Protocol</td>
                    <td class="py-2.5 font-mono text-xs text-stone-800 dark:text-stone-200">
                        <c:out value="${pageContext.request.method}" /> / <c:out value="${pageContext.request.protocol}" />
                    </td>
                </tr>
                <tr>
                    <td class="py-2.5 pr-4 font-medium text-stone-700 dark:text-stone-300">Server &amp; Session Timeout</td>
                    <td class="py-2.5 font-mono text-xs text-stone-800 dark:text-stone-200 break-all">
                        <c:out value="${pageContext.servletContext.serverInfo}" /> / <c:out value="${pageContext.session.maxInactiveInterval}" /> seconds
                    </td>
                </tr>
                <tr>
                    <td class="py-2.5 pr-4 font-medium text-stone-700 dark:text-stone-300">Browser</td>
                    <td class="py-2.5 font-mono text-xs text-stone-800 dark:text-stone-200 break-all">
                        <c:out value="${header['User-Agent']}" />
                    </td>
                </tr>
                <tr>
                    <td class="py-2.5 pr-4 font-medium text-stone-700 dark:text-stone-300">Host</td>
                    <td class="py-2.5 font-mono text-xs text-stone-800 dark:text-stone-200">
                        <c:out value="${header.host}" />
                    </td>
                </tr>
                <tr>
                    <td class="py-2.5 pr-4 font-medium text-stone-700 dark:text-stone-300">Preferred Languages</td>
                    <td class="py-2.5 font-mono text-xs text-stone-800 dark:text-stone-200">
                        <c:choose>
                            <c:when test="${not empty headerValues['Accept-Language']}">
                                <c:forEach var="lang" items="${headerValues['Accept-Language']}" varStatus="st">
                                    <c:out value="${lang}" /><c:if test="${not st.last}"> | </c:if>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>Not sent</c:otherwise>
                        </c:choose>
                    </td>
                </tr>
                <tr>
                    <td class="py-2.5 pr-4 font-medium text-stone-700 dark:text-stone-300">Status Note</td>
                    <td class="py-2.5 text-stone-800 dark:text-stone-200">
                        <c:out value="${pageScope.pageNote}" />
                    </td>
                </tr>
            </tbody>
        </table>
    </div>
</details>

<jsp:include page="/includes/footer.jsp" />
