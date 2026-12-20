import java.io.*;
import java.util.Stack;

public class CalculatorTest {
    public static void main(String[] args) {
        BufferedReader reader = new BufferedReader(new InputStreamReader(System.in));
        while (true) {
            try {
                String inputLine = reader.readLine();
                if (inputLine == null || inputLine.equals("q")) break;
                command(inputLine);
            } catch (Exception e) {
                System.out.println("ERROR");
            }
        }
    }

    private static int getOrder(char op) { // 연산자의 순서 (중요도에 따라)
        switch (op) {
            case '+':
            case '-': return 1;
            case '*':
            case '/':
            case '%': return 2;
            case '~': return 3;
            case '^': return 4;
            default: return -1;
        }
    }

    private static boolean isRightAssociative(char op) {
        return op == '^' || op == '~';
    } //우측 결합성 확인

    private static long compute(char op, long left, long right) { //연산 수행
        switch (op) {
            case '+': return left + right;
            case '-': return left - right;
            case '*': return left * right;
            case '/':
                if (right == 0) throw new ArithmeticException("Divide by zero");
                return left / right;
            case '%':
                if (right == 0) throw new ArithmeticException("Modulo by zero");
                return left % right;
            case '^':
                if (left == 0 && right < 0) throw new ArithmeticException("Invalid power");
                return power(left, right);
            default: throw new IllegalArgumentException("Unknown operator");
        }
    }

    // 정수 거듭제곱
    private static long power(long base, long exp) {
        if (exp < 0) {
            // |base| >= 2 이면 정수 나눗셈 결과는 0, base가 1 또는 -1이면 1 또는 ±1
            if (base == 1) return 1;
            if (base == -1) return (exp % 2 == 0) ? 1 : -1;
            return 0;
        }
        long result = 1;
        while (exp > 0) {
            if ((exp & 1) == 1) result *= base;
            base *= base;
            exp >>= 1;
        }
        return result;
    }

    private static void command(String inputLine) { // 후위 펴기식으로 전환 후 확인
        StringBuilder postfix = new StringBuilder();
        Stack<Character> ops = new Stack<>();
        int openParenthesis = 0;
        boolean expectingOperand = true;

        try {
            for (int i = 0; i < inputLine.length(); i++) {
                char sym = inputLine.charAt(i);

                if (Character.isWhitespace(sym)) {
                    continue;
                } else if (Character.isDigit(sym)) {
                    if (!expectingOperand) throw new IllegalArgumentException("Missing operator");
                    postfix.append(sym);
                    while (i + 1 < inputLine.length() && Character.isDigit(inputLine.charAt(i + 1))) {
                        i++;
                        postfix.append(inputLine.charAt(i));
                    }
                    postfix.append(" ");
                    expectingOperand = false;
                } else if (sym == '(') {
                    if (!expectingOperand) throw new IllegalArgumentException("Missing operator");
                    ops.push(sym);
                    openParenthesis++;
                    expectingOperand = true;
                } else if (sym == ')') {
                    if (expectingOperand) throw new IllegalArgumentException("Missing operand");
                    openParenthesis--;
                    if (openParenthesis < 0) throw new IllegalArgumentException("Mismatched parentheses");
                    while (!ops.isEmpty() && ops.peek() != '(') {
                        postfix.append(ops.pop()).append(" ");
                    }
                    if (ops.isEmpty() || ops.pop() != '(') {
                        throw new IllegalArgumentException("Mismatched parentheses");
                    }
                    expectingOperand = false;
                } else if ("+-*/%^".indexOf(sym) >= 0) {
                    if (expectingOperand && sym == '-') {
                        ops.push('~');
                    } else if (expectingOperand) {
                        throw new IllegalArgumentException("Missing operand");
                    } else {
                        while (!ops.isEmpty() && (
                                (getOrder(sym) < getOrder(ops.peek())) ||
                                        (getOrder(sym) == getOrder(ops.peek()) && !isRightAssociative(sym))
                        )) {
                            postfix.append(ops.pop()).append(" ");
                        }
                        ops.push(sym);
                        expectingOperand = true;
                    }
                } else {
                    throw new IllegalArgumentException("Invalid character: " + sym);
                }
            }

            // 남아있는 연산자들을 팝 시킴
            while (!ops.isEmpty()) {
                char top = ops.pop();
                if (top == '(' || top == ')') {
                    throw new IllegalArgumentException("Mismatched parentheses");
                }
                postfix.append(top).append(" ");
            }

            // 괄호 불일치 및 식이 연산자로 끝나는 경우를 확인함
            if (openParenthesis != 0 || expectingOperand) {
                throw new IllegalArgumentException("Mismatched parentheses");
            }

            long result = evaluatePostfix(postfix.toString().trim());
            System.out.println(postfix.toString().trim());
            System.out.println(result);

        } catch (Exception e) {
            System.out.println("ERROR");
        }
    }

    private static long evaluatePostfix(String expression) { //후위 표기식을 가지고 연산 수행
        Stack<Long> numbers = new Stack<>();

        for (int i = 0; i < expression.length(); i++) {
            char token = expression.charAt(i);

            if (Character.isDigit(token)) {
                long number = 0;
                while (i < expression.length() && Character.isDigit(expression.charAt(i))) {
                    number = number * 10 + (expression.charAt(i) - '0');
                    i++;
                }
                i--;
                numbers.push(number);
            } else if ("+-*/%^".indexOf(token) >= 0) {
                long b = numbers.pop();
                long a = numbers.pop();
                numbers.push(compute(token, a, b));
            } else if (token == '~') {
                numbers.push(-numbers.pop());
            }
        }
        if (numbers.size() != 1) throw new IllegalArgumentException("Invalid expression");
        return numbers.pop();
    }
}
