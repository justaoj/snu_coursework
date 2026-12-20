import time
import random
import sys

# reused or helper asset functions for both multiplication types - removed from karatsuba since it emulates grade school adding vertically therefore useless overhead but it still works if you replace the simple addition and subtraction parts in the karatsuba algorithm with the ac, bd, z calculations
# if the algorithm for karatsuba wants to emulate a 'real person' doing it like the grade math method then supposedly it could reduce some parts of 'skepticism' in the process where it adds
# the grade school algorithm is much more 'down to earth' and similar to the human process as compared to the karatsuba as a result.

def add_strings(s1, s2):
    result = ""
    carry = 0
    i, j = len(s1) - 1, len(s2) - 1
    while i >= 0 or j >= 0 or carry:
        val1 = int(s1[i]) if i >= 0 else 0
        val2 = int(s2[j]) if j >= 0 else 0
        current_sum = val1 + val2 + carry
        result = str(current_sum % 10) + result
        carry = current_sum // 10
        i -= 1
        j -= 1
    return result

def subtract_strings(s1, s2):
    result = ""
    borrow = 0
    i, j = len(s1) - 1, len(s2) - 1
    while i >= 0:
        val1 = int(s1[i])
        val2 = int(s2[j]) if j >= 0 else 0
        sub = val1 - val2 - borrow
        if sub < 0:
            sub += 10
            borrow = 1
        else:
            borrow = 0
        result = str(sub) + result
        i -= 1
        j -= 1
    return result.lstrip('0') or "0"

# ---------------------------------------------------------------------
def basic_multiply(x, y):
    str_x = str(x)
    str_y = str(y)
    # converts input to strings since .split doesn't work in python - to access individual digits
    if str_x == "0" or str_y == "0":
        return "0"
    # if either input is a 0, result is 0. Could mess up with time complexity as it's an edge case, but it will be implemented for both algorithms. Very low chance for anomalies are random number generated. the only case where it would cause an error is when 1 digit is selected as input length
    sum_rows = []
    for i, digit_y in enumerate(
            reversed(str_y)):  # reversed input as 1s digit multiplied carries onto the next 10s, then 10s to 100s etc.
        carry = 0
        mid_sum = ""
        for digit_x in reversed(str_x):
            product = int(digit_x) * int(digit_y) + carry  # eg 123*456 --> first iteration would be 123*6, it does 3*6 +0 to get 18
            mid_sum = str(product % 10) + mid_sum  # 18 is then % to obtain 8 - this is the mid_sum
            carry = product // 10  # carry becomes 1
        if carry > 0:
            mid_sum = str(carry) + mid_sum  # if there was a previous carry then add on to midsum.
        sum_rows.append(
            mid_sum + '0' * i)  # iterate through the numbers and add 0 at the end eg 123*5 will be done second iteration, it will yield a result which needs to be multiplied by 10 since its not *5 but actually *50
    total_sum = "0"
    for partial_sums in sum_rows:  # modified code since column addition needs to be 'emulated' for grade school multiplication process
        total_sum = add_strings(total_sum, partial_sums)

    return total_sum

# ---------------------------------------------------------------------
def karatsuba(x, y):
    str_x = str(x)
    str_y = str(y)

    if str_x == "0" or str_y == "0":
        return "0"

    n = max(len(str_x),len(str_y))  # n is the length of both integers, if either integers are single digits, carry our grade school as it doesnt apply

    if n <= 1:
        return str(int(x)*int(y))

    if n % 2:  # checks if integer has odd number of digits eg 12345, then adds 1 0 at the front to make it an 'even-number of digit' integer eg 012345. then increment n by 1
        n += 1
    str_x = str_x.zfill(n)
    str_y = str_y.zfill(n)

    m = n // 2
    x1, x2 = str_x[:m], str_x[m:]
    y1, y2 = str_y[:m], str_y[m:]

    # carrying out the ac, bd, and z functions for the xy = ac*10^n + (z-ac-bd)*10^(n/2) + bd, recursive call (divide and conquer) so it does single digit karatsuba first using gradeschool mulitply then traverses up
    ac = karatsuba(int(x1), int(y1))
    bd = karatsuba(int(x2), int(y2))
    z = karatsuba(int(x1) + int(x2), int(y1) + int(y2))

    term1 = ac + '0' * (2 * m)

    term2 = str(int(z)- (int(ac)+int(bd))) + '0'* m
    product = str(int(term1) + int(term2) + int(bd))

    return product.lstrip('0') or "0"

# ---------------------------------------------------------------------
def comparison():
    large_integers = [1,2,4,8,16,32,64,128,256,512,1024,2048]

    for size in large_integers:
        num1 = int("".join(random.choice("1234567890") for _ in range(size)))
        num2 = int("".join(random.choice("1234567890") for _ in range(size)))

        print(f"{size} digit:")
        start_time = time.time()
        basic_multiply(num1, num2)
        basic_duration = time.time() - start_time
        print(f"Basic: {basic_duration:.6f} seconds")

        start_time = time.time()
        karatsuba(num1, num2)
        karatsuba_duration = time.time() - start_time
        print(f"Karatsuba: {karatsuba_duration:.6f} seconds")

        start_time = time.time()
        toom_cook(num1, num2)
        toom_cook_duration = time.time() - start_time
        print(f"Toom Cook: {toom_cook_duration:.6f} seconds\n")

# ---------------------------------------------------------------------
def toom_cook(x, y):
#below are many similarities to the karatsuba code except for the base case as well as the computation (multiplication and addition, subtraction functions are different due to mathematical reasons)
    # recurse on magnitudes and apply the sign at the end
    x, y = int(x), int(y)
    if x < 0 or y < 0:
        magnitude = int(toom_cook(abs(x), abs(y)))
        return str(-magnitude if (x < 0) != (y < 0) else magnitude)

    str_x = str(x)
    str_y = str(y)

    if str_x == "0" or str_y == "0":
        return "0"

    n = max(len(str_x), len(str_y))

    if n <= 3:
        return str(int(x)*int(y))

    while n % 3 != 0:
        n += 1
    str_x, str_y = str_x.zfill(n), str_y.zfill(n)

    m = n // 3
    a, b, c = int(str_x[:m]), int(str_x[m:2 * m]), int(str_x[2 * m:])
    d, e, f = int(str_y[:m]), int(str_y[m:2 * m]), int(str_y[2 * m:])

    X0_str = toom_cook(c, f)
    X1_str = toom_cook(a + b + c, d + e + f)
    X2_str = toom_cook(a - b + c, d - e + f)
    X3_str = toom_cook((a * 4) + (b * 2) + c, (d * 4) + (e * 2) + f)
    X4_str = toom_cook(a, d)

    # Convert results to integers
    X0, X1, X2, X3, X4 = int(X0_str), int(X1_str), int(X2_str), int(X3_str), int(X4_str)

    # Toom-3 Calculation procedure
    C0 = X0
    C4 = X4
    C2 = (X1 + X2) // 2 - C0 - C4

    temp1 = (X3 - C2 * 4 - C0 - C4 * 16) // 2
    temp2 = (X1 - X2) // 2

    C3 = (temp1 - temp2) // 3
    C1 = temp2 - C3

    # Recomposition: Combine the coefficients to get the final product.
    base = 10 ** m
    product = (C4 * (base ** 4)) + (C3 * (base ** 3)) + (C2 * (base ** 2)) + (C1 * base) + C0

    return str(product)
# ---------------------------------------------------------------------
# Read from input.txt, write the product to output.txt, then run the timing comparison

if __name__ == "__main__":
    with open("input.txt", "r") as f:
        x_input = f.readline().strip()
        y_input = f.readline().strip()
    result = karatsuba(int(x_input), int(y_input))
    with open("output.txt", "w") as f:
        f.write(result)

    comparison()
    print(type(result))
    print(basic_multiply(int(x_input), int(y_input)))
    print(karatsuba(int(x_input), int(y_input)))
    print(toom_cook(int(x_input), int(y_input)))
