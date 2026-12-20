#include <iostream>
#include <string>
#include <stack>

using namespace std;

int precedence(char c) {    // function to allocate precedence of operators so * and / get priority over + and -) 
    if (c == '+' || c == '-')
        return 1;
    else if (c == '*' || c == '/')
        return 2;
    return -1;
}

string infix_to_postfix(string s) { // function that processes infix to postfix expressions using stack
    stack<char> input;
    string output;

    for (int i = 0; i < s.length(); i++) { // for loop that loops until all the input is completed (dependent on the length of the input)
        char c = s[i];
        if ((c >= 'a' && c <= 'z') || (c >= '0' && c <= '9') || (c >= 'A' && c <= 'Z')) { // // only accepts the infix if they are alphabets or numbers
            output += c;
        } else if (c == '(') { //open bracket pushes it into stack
            input.push('(');
        } else if (c == ')') { // closed bracket pops out each operator in stack to postfix inside the bracket
            while (!input.empty() && input.top() != '(') {
                output += input.top();
                input.pop();
            }
            if (!input.empty() && input.top() == '(') {
                input.pop();
            }
        } else { // if an operator is added, the stack is popped to the postfix in order of precedence
            while (!input.empty() && precedence(c) <= precedence(input.top())) {
                output += input.top();
                input.pop();
            }
            input.push(c);
        }
    }

    while (!input.empty()) { //  add remaining operators to postfix
        output += input.top();
        input.pop();
    }

    return output;
}

int main() {
    string s;
    while (true) {
        cout << "Infix expression: ";
        if (!(cin >> s) || s == "quit") {
            break;
        }
        string postfix = infix_to_postfix(s);
        cout << "Postfix expression: " << postfix << endl;
    }

    return 0;
}
