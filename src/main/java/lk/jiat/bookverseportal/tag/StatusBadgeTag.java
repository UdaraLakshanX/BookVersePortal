package lk.jiat.bookverseportal.tag;

import jakarta.servlet.jsp.JspException;
import jakarta.servlet.jsp.JspWriter;
import jakarta.servlet.jsp.tagext.TagSupport;

import java.io.IOException;

public class StatusBadgeTag extends TagSupport {
    private static final long serialVersionUID = 1L;

    private int copies;
    private String labelPrefix;

    public void setCopies(int copies) {
        this.copies = copies;
    }

    public void setLabelPrefix(String labelPrefix) {
        this.labelPrefix = labelPrefix;
    }

    @Override
    public int doStartTag() throws JspException {
        String statusText;
        String colorClasses;

        if (copies <= 0) {
            statusText = "Out of Stock";
            colorClasses = "bg-red-50 text-red-700 border-red-200 dark:bg-red-900/30 dark:text-red-300 dark:border-red-800";
        } else if (copies <= 2) {
            statusText = "Low Stock (" + copies + " left)";
            colorClasses = "bg-amber-50 text-amber-700 border-amber-200 dark:bg-amber-900/30 dark:text-amber-300 dark:border-amber-800";
        } else {
            statusText = "Available (" + copies + ")";
            colorClasses = "bg-emerald-50 text-emerald-700 border-emerald-200 dark:bg-emerald-900/30 dark:text-emerald-300 dark:border-emerald-800";
        }

        if (labelPrefix != null && !labelPrefix.trim().isEmpty()) {
            statusText = escapeHtml(labelPrefix.trim()) + ": " + statusText;
        }

        String html = "<span class=\"inline-block px-2 py-0.5 text-xs font-medium rounded-full border "
                + colorClasses + "\">" + statusText + "</span>";

        try {
            JspWriter out = pageContext.getOut();
            out.print(html);
        } catch (IOException e) {
            throw new JspException("Error rendering status badge tag", e);
        }

        return SKIP_BODY;
    }

    @Override
    public int doEndTag() throws JspException {
        // Reset optional attribute so pooled tag instances do not leak old values.
        this.labelPrefix = null;
        return EVAL_PAGE;
    }

    @Override
    public void release() {
        super.release();
        this.copies = 0;
        this.labelPrefix = null;
    }

    private String escapeHtml(String value) {
        return value.replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#39;");
    }
}
