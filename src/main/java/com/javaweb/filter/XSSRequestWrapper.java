package com.javaweb.filter;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletRequestWrapper;
import java.util.regex.Pattern;

public class XSSRequestWrapper extends HttpServletRequestWrapper {

    private static final Pattern[] XSS_PATTERNS = new Pattern[]{
        // Script tags with contents
        Pattern.compile("<script>(.*?)</script>", Pattern.CASE_INSENSITIVE),
        Pattern.compile("src[\r\n]*=[\r\n]*\\\'(.*?)\\\'", Pattern.CASE_INSENSITIVE | Pattern.MULTILINE | Pattern.DOTALL),
        Pattern.compile("src[\r\n]*=[\r\n]*\\\"(.*?)\\\"", Pattern.CASE_INSENSITIVE | Pattern.MULTILINE | Pattern.DOTALL),
        Pattern.compile("</script>", Pattern.CASE_INSENSITIVE),
        Pattern.compile("<script(.*?)>", Pattern.CASE_INSENSITIVE | Pattern.MULTILINE | Pattern.DOTALL),
        // eval(...) expressions
        Pattern.compile("eval\\((.*?)\\)", Pattern.CASE_INSENSITIVE | Pattern.MULTILINE | Pattern.DOTALL),
        // expression(...) expressions
        Pattern.compile("expression\\((.*?)\\)", Pattern.CASE_INSENSITIVE | Pattern.MULTILINE | Pattern.DOTALL),
        // javascript:... expressions
        Pattern.compile("javascript:", Pattern.CASE_INSENSITIVE),
        // vbscript:... expressions
        Pattern.compile("vbscript:", Pattern.CASE_INSENSITIVE),
        // onload/onerror attributes
        Pattern.compile("on(load|error|click|mouseover|submit|focus|blur)\\s*=", Pattern.CASE_INSENSITIVE | Pattern.MULTILINE | Pattern.DOTALL)
    };

    private static final java.util.Set<String> PASSWORD_PARAMS = new java.util.HashSet<>(java.util.Arrays.asList(
        "password",
        "confirmpassword",
        "matkhau",
        "currentpassword",
        "oldpassword",
        "newpassword",
        "confirmnewpassword",
        "adminresetpassword",
        "adminresetconfirmpassword"
    ));

    private boolean isPasswordParameter(String parameter) {
        if (parameter == null) return false;
        String lower = parameter.toLowerCase();
        return PASSWORD_PARAMS.contains(lower) || lower.contains("password") || lower.contains("matkhau");
    }

    public XSSRequestWrapper(HttpServletRequest request) {
        super(request);
    }

    @Override
    public String[] getParameterValues(String parameter) {
        String[] values = super.getParameterValues(parameter);
        if (values == null) {
            return null;
        }
        if (isPasswordParameter(parameter)) {
            return values;
        }
        int count = values.length;
        String[] encodedValues = new String[count];
        for (int i = 0; i < count; i++) {
            encodedValues[i] = sanitize(values[i]);
        }
        return encodedValues;
    }

    @Override
    public String getParameter(String parameter) {
        String value = super.getParameter(parameter);
        if (isPasswordParameter(parameter)) {
            return value;
        }
        return sanitize(value);
    }

    @Override
    public java.util.Map<String, String[]> getParameterMap() {
        java.util.Map<String, String[]> originalMap = super.getParameterMap();
        if (originalMap == null) {
            return null;
        }
        java.util.Map<String, String[]> sanitizedMap = new java.util.HashMap<>();
        for (java.util.Map.Entry<String, String[]> entry : originalMap.entrySet()) {
            String key = entry.getKey();
            String[] values = entry.getValue();
            if (values != null) {
                if (isPasswordParameter(key)) {
                    sanitizedMap.put(key, values);
                } else {
                    String[] sanitizedValues = new String[values.length];
                    for (int i = 0; i < values.length; i++) {
                        sanitizedValues[i] = sanitize(values[i]);
                    }
                    sanitizedMap.put(key, sanitizedValues);
                }
            } else {
                sanitizedMap.put(key, null);
            }
        }
        return java.util.Collections.unmodifiableMap(sanitizedMap);
    }

    @Override
    public String getHeader(String name) {
        String value = super.getHeader(name);
        return sanitize(value);
    }

    public static String sanitize(String input) {
        if (input == null) {
            return null;
        }
        String cleaned = input;
        for (Pattern pattern : XSS_PATTERNS) {
            cleaned = pattern.matcher(cleaned).replaceAll("");
        }
        return cleaned;
    }

    public static String stripXSS(String input) {
        return sanitize(input);
    }
}
