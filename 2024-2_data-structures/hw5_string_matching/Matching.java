import java.io.*;
import java.util.*;

public class Matching {
    private static final int HASH_TABLE_SIZE = 100;
    private static List<String> dataFile = new ArrayList<>();
    private static String filePath = null;
    private static int lineCount = 0;
    private static Map<Integer, AVLTree> hashTable = new HashMap<>();

    public static void main(String[] args) throws IOException {
        BufferedReader br = new BufferedReader(new InputStreamReader(System.in));
        String command;
        while ((command = br.readLine()) != null && !command.equals("QUIT")) {
            executeCommand(command);
        }
    }

    private static void executeCommand(String command) {
        char action = command.charAt(0);
        String argument = command.substring(2);
        switch (action) {
            case '<':
                loadFile(argument);
                break;
            case '@':
                printHashSlot(Integer.parseInt(argument));
                break;
            case '?':
                searchPattern(argument);
                break;
            default:
                System.out.println("Invalid command");
        }
    }

    private static void loadFile(String path) {
        dataFile.clear();
        filePath = path;
        lineCount = 0;
        hashTable.clear();

        try (BufferedReader reader = new BufferedReader(new FileReader(path))) {
            String line;
            while ((line = reader.readLine()) != null) {
                lineCount++;
                dataFile.add(line);
                processLine(line, lineCount);
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    private static void processLine(String line, int lineNumber) {
        for (int i = 0; i <= line.length() - 6; i++) {
            String substring = line.substring(i, i + 6);
            int key = hashFunction(substring);

            AVLTree avlTree = hashTable.getOrDefault(key, new AVLTree());
            avlTree.insert(substring, lineNumber, i + 1);
            hashTable.put(key, avlTree);
        }
    }

    private static int hashFunction(String substring) {
        int hashValue = 0;
        for (char ch : substring.toCharArray()) {
            hashValue += ch;
        }
        return hashValue % HASH_TABLE_SIZE;
    }

    private static void printHashSlot(int index) {
        if (hashTable.containsKey(index)) {
            hashTable.get(index).printPreOrder();
        } else {
            System.out.println("EMPTY");
        }
    }

    private static void searchPattern(String pattern) {
        if (pattern.length() < 6) {
            System.out.println("(0, 0)");
            return;
        }

        List<Pair> occurrences = new ArrayList<>();
        String firstSubstring = pattern.substring(0, 6);
        int key = hashFunction(firstSubstring);

        if (hashTable.containsKey(key)) {
            AVLNode node = hashTable.get(key).search(firstSubstring);
            if (node != null) {
                occurrences.addAll(node.locations);
            }
        }

        for (int i = 1; i <= pattern.length() - 6 && !occurrences.isEmpty(); i++) {
            String substring = pattern.substring(i, i + 6);
            key = hashFunction(substring);

            if (!hashTable.containsKey(key)) {
                occurrences.clear();
                break;
            }

            AVLNode node = hashTable.get(key).search(substring);
            if (node == null) {
                occurrences.clear();
                break;
            }

            Set<Pair> here = new HashSet<>(node.locations);
            List<Pair> tempOccurrences = new ArrayList<>();
            for (Pair occurrence : occurrences) {
                if (here.contains(new Pair(occurrence.line, occurrence.position + i))) {
                    tempOccurrences.add(occurrence);
                }
            }
            occurrences = tempOccurrences;
        }

        if (occurrences.isEmpty()) {
            System.out.println("(0, 0)");
        } else {
            for (int i = 0; i < occurrences.size(); i++) {
                Pair pair = occurrences.get(i);
                System.out.print("(" + pair.line + ", " + pair.position + ")");
                if (i < occurrences.size() - 1) {
                    System.out.print(" ");
                }
            }
            System.out.println();
        }
    }
}

class Pair {
    int line;
    int position;

    Pair(int line, int position) {
        this.line = line;
        this.position = position;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        Pair pair = (Pair) o;
        return line == pair.line && position == pair.position;
    }

    @Override
    public int hashCode() {
        return Objects.hash(line, position);
    }
}

class AVLNode {
    String key;
    int height;
    AVLNode left, right;
    List<Pair> locations;

    AVLNode(String key, int line, int position) {
        this.key = key;
        this.height = 1;
        this.locations = new ArrayList<>();
        this.locations.add(new Pair(line, position));
    }
}

class AVLTree {
    private AVLNode root;
    static final AVLNode NIL = null;

    public void insert(String key, int line, int position) {
        root = insert(root, key, line, position);
    }

    private AVLNode insert(AVLNode node, String key, int line, int position) {
        if (node == NIL) {
            return new AVLNode(key, line, position);
        }

        if (key.compareTo(node.key) < 0) {
            node.left = insert(node.left, key, line, position);
        } else if (key.compareTo(node.key) > 0) {
            node.right = insert(node.right, key, line, position);
        } else {
            node.locations.add(new Pair(line, position));
            return node;
        }

        node.height = 1 + Math.max(height(node.left), height(node.right));
        return balance(node);
    }

    private AVLNode balance(AVLNode node) {
        int balanceFactor = getBalance(node);

        if (balanceFactor > 1) {
            if (getBalance(node.left) < 0) {
                node.left = rotateLeft(node.left);
            }
            return rotateRight(node);
        }

        if (balanceFactor < -1) {
            if (getBalance(node.right) > 0) {
                node.right = rotateRight(node.right);
            }
            return rotateLeft(node);
        }

        return node;
    }

    private int height(AVLNode node) {
        return node == NIL ? 0 : node.height;
    }

    private int getBalance(AVLNode node) {
        return node == NIL ? 0 : height(node.left) - height(node.right);
    }

    private AVLNode rotateRight(AVLNode y) {
        AVLNode x = y.left;
        AVLNode T2 = x.right;

        x.right = y;
        y.left = T2;

        y.height = Math.max(height(y.left), height(y.right)) + 1;
        x.height = Math.max(height(x.left), height(x.right)) + 1;

        return x;
    }

    private AVLNode rotateLeft(AVLNode x) {
        AVLNode y = x.right;
        AVLNode T2 = y.left;

        y.left = x;
        x.right = T2;

        x.height = Math.max(height(x.left), height(x.right)) + 1;
        y.height = Math.max(height(y.left), height(y.right)) + 1;

        return y;
    }

    public AVLNode search(String key) {
        return search(root, key);
    }

    private AVLNode search(AVLNode node, String key) {
        if (node == NIL || key.equals(node.key)) {
            return node;
        }

        if (key.compareTo(node.key) < 0) {
            return search(node.left, key);
        } else {
            return search(node.right, key);
        }
    }

    public void printPreOrder() {
        List<String> keys = new ArrayList<>();
        collectKeys(root, keys);
        System.out.println(String.join(" ", keys));
    }

    private void collectKeys(AVLNode node, List<String> keys) {
        if (node != NIL) {
            keys.add(node.key);
            collectKeys(node.left, keys);
            collectKeys(node.right, keys);
        }
    }
}
