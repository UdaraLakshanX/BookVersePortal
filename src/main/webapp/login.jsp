<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="/includes/header.jsp">
    <jsp:param name="pageTitle" value="Login" />
    <jsp:param name="activePage" value="login" />
</jsp:include>

<div class="max-w-3xl mx-auto grid grid-cols-1 md:grid-cols-5 bg-white dark:bg-stone-900 border border-stone-200 dark:border-stone-800 rounded overflow-hidden">
    <div class="md:col-span-2 bg-emerald-900 text-stone-100 p-6 flex flex-col justify-between gap-6">
        <div>
            <p class="text-xs text-amber-300 font-medium mb-2">Reader Access</p>
            <h1 class="text-2xl font-bold text-white mb-2">BookVerse Desk</h1>
            <p class="text-sm text-stone-200 leading-relaxed">
                Sign in to place holds on shelf copies, review active due dates, and check your past returns.
            </p>
        </div>

        <div class="border-t border-emerald-800 pt-4 text-xs text-stone-200 space-y-1.5">
            <p class="font-semibold text-amber-200">Demo Accounts</p>
            <p>
                <span class="text-stone-300">Member:</span><br>
                <code class="font-mono text-white">kavindu@bookverse.lk</code> / <code class="font-mono text-white">member123</code>
            </p>
            <p>
                <span class="text-stone-300">Staff:</span><br>
                <code class="font-mono text-white">dilini@bookverse.lk</code> / <code class="font-mono text-white">staff123</code>
            </p>
        </div>
    </div>

    <div class="md:col-span-3 p-6 sm:p-8">
        <h2 class="text-xl font-semibold text-stone-900 dark:text-stone-100 mb-1">Sign In</h2>
        <p class="text-sm text-stone-600 dark:text-stone-400 mb-5">Enter your registered email address and password.</p>

        <c:if test="${not empty param.redirectMsg}">
            <div class="mb-4 rounded border border-amber-200 bg-amber-50 px-4 py-3 text-sm text-amber-900 dark:border-amber-900 dark:bg-amber-950/40 dark:text-amber-200">
                <c:out value="${param.redirectMsg}" />
            </div>
        </c:if>

        <c:if test="${not empty requestScope.errorMessage}">
            <div class="mb-4 rounded border border-rose-200 bg-rose-50 px-4 py-3 text-sm text-rose-800 dark:border-rose-900 dark:bg-rose-950/40 dark:text-rose-300">
                <c:out value="${requestScope.errorMessage}" />
            </div>
        </c:if>

        <form method="post" action="${pageContext.request.contextPath}/library" class="space-y-4">
            <input type="hidden" name="action" value="login">

            <div>
                <label for="email" class="block text-xs font-medium text-stone-700 dark:text-stone-300 mb-1">Email Address</label>
                <input type="email" id="email" name="email" required
                       value="<c:out value='${not empty param.email ? param.email : cookie.rememberedEmail.value}' />"
                       placeholder="you@bookverse.lk"
                       class="w-full rounded border border-stone-300 dark:border-stone-700 bg-stone-50 dark:bg-stone-950 px-3 py-2 text-sm text-stone-900 dark:text-stone-100 focus:outline-none focus:ring-2 focus:ring-emerald-700">
            </div>

            <div>
                <label for="password" class="block text-xs font-medium text-stone-700 dark:text-stone-300 mb-1">Password</label>
                <input type="password" id="password" name="password" required
                       class="w-full rounded border border-stone-300 dark:border-stone-700 bg-stone-50 dark:bg-stone-950 px-3 py-2 text-sm text-stone-900 dark:text-stone-100 focus:outline-none focus:ring-2 focus:ring-emerald-700">
            </div>

            <label class="inline-flex items-center gap-2 text-sm text-stone-700 dark:text-stone-300">
                <input type="checkbox" name="remember"
                       ${not empty cookie.rememberedEmail.value ? 'checked' : ''}
                       class="rounded border-stone-300 text-emerald-800 focus:ring-emerald-700">
                <span>Remember my email</span>
            </label>

            <button type="submit"
                    class="w-full px-4 py-2 rounded bg-emerald-800 hover:bg-emerald-900 dark:bg-emerald-700 dark:hover:bg-emerald-600 text-white text-sm font-medium">
                Sign In
            </button>
        </form>

        <p class="mt-5 text-sm text-stone-600 dark:text-stone-400">
            New reader?
            <a href="${pageContext.request.contextPath}/register.jsp"
               class="text-emerald-800 hover:underline dark:text-emerald-400 font-medium">
                Create an account
            </a>
        </p>
    </div>
</div>

<jsp:include page="/includes/footer.jsp" />
