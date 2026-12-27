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
            statusText = "All Borrowed";
            colorClasses = "bg-rose-50 text-rose-800 border-rose-200 dark:bg-rose-950/50 dark:text-rose-300 dark:border-rose-900";
        } else if (copies <= 2) {
            statusText = "Few Left (" + copies + ")";
            colorClasses = "bg-amber-50 text-amber-800 border-amber-200 dark:bg-amber-950/50 dark:text-amber-300 dark:border-amber-900";
        } else {
            statusText = "On Shelf (" + copies + ")";
            colorClasses = "bg-emerald-50 text-emerald-800 border-emerald-200 dark:bg-emerald-950/50 dark:text-emerald-300 dark:border-emerald-900";
        }

        if (labelPrefix != null && !labelPrefix.trim().isEmpty()) {
            statusText = escapeHtml(labelPrefix.trim()) + ": " + statusText;
        }

        String html = "<span class=\"inline-block px-2 py-0.5 text-xs font-medium rounded border "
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
