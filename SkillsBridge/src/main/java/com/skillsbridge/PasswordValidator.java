package com.skillsbridge;

import java.util.regex.Pattern;

public class PasswordValidator {

    // Regex Explanation:
    // (?=.*[0-9])    -> At least one digit
    // (?=.*[a-z])    -> At least one lowercase letter
    // (?=.*[A-Z])    -> At least one uppercase letter
    // (?=.*[@#$%^&+=!._-]) -> At least one special symbol
    // (?=\S+$)       -> No white spaces
    // .{8,}          -> At least 8 characters long
    private static final String PASSWORD_PATTERN = 
        "^(?=.*[0-9])(?=.*[a-z])(?=.*[A-Z])(?=.*[@#$%^&+=!._-])(?=\\S+$).{8,}$";

    private static final Pattern pattern = Pattern.compile(PASSWORD_PATTERN);

    public static boolean isValid(String password) {
        if (password == null) {
            return false;
        }
        return pattern.matcher(password).matches();
    }
}