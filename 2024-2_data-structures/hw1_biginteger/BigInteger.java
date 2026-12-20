import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class BigInteger {
    public static final String QUIT_COMMAND = "quit";
    public static final String MSG_INVALID_INPUT = "Wrong Input";
    public static final Pattern EXPRESSION_PATTERN = Pattern.compile("(\\D*\\d+)(\\D)(\\D*\\d+)");
    int[] num;
    char sign = '+';
    int[] answer;

    public BigInteger(int[] num1) {
        int i = 0;
        while (i < num1.length && num1[i] == 0) i++;

        if (i == num1.length) {
            answer = new int[]{0};
            sign = '=';
        } else {
            answer = new int[num1.length - i];
            for (int j = 0; j < answer.length; j++)
                answer[j] = num1[j + i];
        }
    }

    public BigInteger(String s) {
        Matcher matcher = Pattern.compile("([+-]*)([0-9]+)").matcher(s);
        matcher.find();
        sign = matcher.group(1).equals("-") ? '-' : '+';
        String digits = matcher.group(2).replaceFirst("^0+(?=\\d)", "");
        num = new int[digits.length()];
        for (int i = 0; i < digits.length(); i++) {
            num[i] = Character.getNumericValue(digits.charAt(digits.length() - 1 - i));
        }
    }

    public BigInteger add(BigInteger big) {
        if (this.sign == big.sign) {
            int[] result = new int[Math.max(num.length, big.num.length) + 1];
            int carry = 0;
            for (int i = 0; i < result.length; i++) {
                int sum = carry + (i < num.length ? num[i] : 0) + (i < big.num.length ? big.num[i] : 0);
                result[i] = sum % 10;
                carry = sum / 10;
            }
            return new BigInteger(reverseArray(result)).setSign(this.sign);
        } else {
            return this.subtract(big.negate());
        }
    }

    public BigInteger subtract(BigInteger big) {
        if (this.sign != big.sign) {
            return this.add(big.negate());
        }

        if (this.compareTo(big) < 0) {
            BigInteger result = big.subtract(this);
            result.sign = this.sign == '-' ? '+' : '-';
            return result;
        }

        int[] result = new int[num.length];
        int borrow = 0;

        for (int i = 0; i < big.num.length; i++) {
            if (num[i] - borrow >= big.num[i]) {
                result[i] = num[i] - borrow - big.num[i];
                borrow = 0;
            } else {
                result[i] = 10 + num[i] - borrow - big.num[i];
                borrow = 1;
            }
        }

        for (int j = big.num.length; j < num.length; j++) {
            if (num[j] - borrow >= 0) {
                result[j] = num[j] - borrow;
                borrow = 0;
            } else {
                result[j] = 10 + num[j] - borrow;
                borrow = 1;
            }
        }

        return new BigInteger(reverseArray(result)).setSign(this.sign);
    }

    public BigInteger multiply(BigInteger big) {
        int[] result = new int[num.length + big.num.length];

        for (int i = 0; i < num.length; i++) {
            int carry = 0;
            for (int j = 0; j < big.num.length; j++) {
                int product = num[i] * big.num[j] + result[i + j] + carry;
                result[i + j] = product % 10;
                carry = product / 10;
            }
            result[i + big.num.length] += carry;
        }

        return new BigInteger(reverseArray(result)).setSign((this.sign == big.sign) ? '+' : '-');
    }

    private BigInteger negate() {
        this.sign = (this.sign == '-') ? '+' : '-';
        return this;
    }

    private BigInteger setSign(char sign) {
        this.sign = sign;
        return this;
    }

    @Override
    public String toString() {
        if (answer.length == 1 && answer[0] == 0) {
            return "0";
        }
        StringBuilder sb = new StringBuilder();
        for (int value : answer) {
            sb.append(value);
        }
        return sign == '-' ? "-" + sb.toString() : sb.toString();
    }

    static BigInteger evaluate(String input) throws IllegalArgumentException {
        input = input.replaceAll(" ", "");
        Matcher matcher = EXPRESSION_PATTERN.matcher(input);
        matcher.find();

        BigInteger num1 = new BigInteger(matcher.group(1));
        BigInteger num2 = new BigInteger(matcher.group(3));
        String operator = matcher.group(2);

        if (operator.equals("+")) {
            return num1.add(num2);
        } else if (operator.equals("-")) {
            return num1.subtract(num2);
        } else {
            return num1.multiply(num2);
        }
    }

    public int compareTo(BigInteger big) {
        if (this.num.length != big.num.length) {
            return this.num.length - big.num.length;
        }
        for (int i = this.num.length - 1; i >= 0; i--) {
            if (this.num[i] != big.num[i]) {
                return this.num[i] - big.num[i];
            }
        }
        return 0;
    }

    public static void main(String[] args) throws Exception {
        try (InputStreamReader isr = new InputStreamReader(System.in)) {
            try (BufferedReader reader = new BufferedReader(isr)) {
                boolean done = false;
                while (!done) {
                    String input = reader.readLine();
                    if (input == null) break;
                    try {
                        done = processInput(input);
                    } catch (IllegalArgumentException e) {
                        System.err.println(MSG_INVALID_INPUT);
                    }
                }
            }
        }
    }

    static boolean processInput(String input) throws IllegalArgumentException {
        boolean quit = isQuitCmd(input);
        if (quit)
            return true;
        else {
            BigInteger result = evaluate(input);
            System.out.println(result.toString());
            return false;
        }
    }

    static boolean isQuitCmd(String input) {
        return input.equalsIgnoreCase(QUIT_COMMAND);
    }

    private int[] reverseArray(int[] array) {
        int[] reversed = new int[array.length];
        for (int i = 0; i < array.length; i++) {
            reversed[i] = array[array.length - 1 - i];
        }
        return reversed;
    }
}
