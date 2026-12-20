import java.io.*;
import java.util.*;

public class Subway {
    private static final Map<String, Integer> cToIdx = new HashMap<>();
    private static final Map<Integer, String> idxToC = new HashMap<>();
    private static final Map<String, String> cToName = new HashMap<>();
    private static int[][] adj;
    private static int n;
    private static final int INF = Integer.MAX_VALUE / 2;
    private static int sTime = INF;
    private static List<String> sPath = new ArrayList<>();

    public static void main(String[] args) {
        loadData(args[0]);
        try (BufferedReader reader = new BufferedReader(new InputStreamReader(System.in))) {
            String cmd;
            while ((cmd = reader.readLine()) != null) {
                if ("QUIT".equals(cmd)) break;
                handleCommand(cmd);
            }
        } catch (IOException e) {
            System.err.println(e.getMessage());
        }
    }

    private static void loadData(String file) {
        try (BufferedReader fr = new BufferedReader(new InputStreamReader(new FileInputStream(file), "UTF-8"))) {
            String line;

            // Section 1: stations ("code name line"), ends at a blank line.
            while ((line = fr.readLine()) != null && !line.trim().isEmpty()) {
                String[] tokens = line.trim().split("\\s+");
                cToName.put(tokens[0], tokens[1]);
                cToIdx.put(tokens[0], n);
                idxToC.put(n++, tokens[0]);
            }

            adj = new int[n][n];
            for (int[] row : adj) Arrays.fill(row, INF);

            // Section 2: connections ("fromCode toCode minutes"), ends at a blank line.
            while ((line = fr.readLine()) != null && !line.trim().isEmpty()) {
                String[] tokens = line.trim().split("\\s+");
                Integer from = cToIdx.get(tokens[0]);
                Integer to = cToIdx.get(tokens[1]);
                if (from == null || to == null) continue;
                adj[from][to] = Math.min(adj[from][to], Integer.parseInt(tokens[2]));
            }

            // Default transfer time between lines at the same station: 5 minutes.
            Map<String, List<Integer>> byName = new HashMap<>();
            for (int i = 0; i < n; i++) {
                byName.computeIfAbsent(cToName.get(idxToC.get(i)), k -> new ArrayList<>()).add(i);
            }
            for (List<Integer> group : byName.values()) setTransfer(group, 5);

            // Section 3 (optional): custom transfer times ("name minutes").
            while ((line = fr.readLine()) != null) {
                if (line.trim().isEmpty()) continue;
                String[] tokens = line.trim().split("\\s+");
                List<Integer> group = byName.get(tokens[0]);
                if (group != null) setTransfer(group, Integer.parseInt(tokens[1]));
            }
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }

    private static void setTransfer(List<Integer> group, int time) {
        for (int a : group) {
            for (int b : group) {
                if (a != b) adj[a][b] = time;
            }
        }
    }

    private static void handleCommand(String input) {
        String[] tokens = input.trim().split("\\s+");
        if (tokens.length < 2) return;
        String start = tokens[0];
        String end = tokens[1];

        List<String> startCodes = new ArrayList<>();
        List<String> endCodes = new ArrayList<>();

        cToName.forEach((c, n) -> {
            if (start.equals(n)) startCodes.add(c);
            if (end.equals(n)) endCodes.add(c);
        });

        findPath(startCodes, endCodes);
    }

    private static void findPath(List<String> starts, List<String> ends) {
        sPath.clear();
        sTime = INF;

        for (String start : starts) {
            for (String end : ends) {
                int sIdx = cToIdx.get(start);
                int eIdx = cToIdx.get(end);
                int[] prev = new int[n];
                int[] dist = new int[n];
                boolean[] vis = new boolean[n];

                Arrays.fill(dist, INF);
                dist[sIdx] = 0;

                for (int i = 0; i < n; i++) {
                    int cur = getMinIdx(dist, vis);
                    if (cur == -1 || dist[cur] >= INF) break;
                    vis[cur] = true;

                    for (int nei = 0; nei < n; nei++) {
                        if (!vis[nei] && adj[cur][nei] < INF) {
                            int newDist = dist[cur] + adj[cur][nei];
                            if (newDist < dist[nei]) {
                                dist[nei] = newDist;
                                prev[nei] = cur;
                            }
                        }
                    }
                }

                if (sTime > dist[eIdx]) {
                    sTime = dist[eIdx];
                    sPath = new ArrayList<>();

                    for (int at = eIdx; at != sIdx; at = prev[at]) {
                        sPath.add(cToName.get(idxToC.get(at)));
                    }
                    sPath.add(cToName.get(idxToC.get(sIdx)));
                }
            }
        }

        printPath();
    }

    private static int getMinIdx(int[] dist, boolean[] vis) {
        int minIdx = -1;
        for (int i = 0; i < dist.length; i++) {
            if (!vis[i] && (minIdx == -1 || dist[i] < dist[minIdx])) {
                minIdx = i;
            }
        }
        return minIdx;
    }

    private static void printPath() {
        if (sPath.isEmpty()) {
            System.out.println("NO PATH");
            return;
        }
        System.out.print(sPath.get(sPath.size() - 1));
        for (int i = sPath.size() - 2; i >= 0; i--) {
            if (i > 0 && sPath.get(i).equals(sPath.get(i - 1))) {
                System.out.print(" [" + sPath.get(i) + "]");
                i--;
            } else {
                System.out.print(" " + sPath.get(i));
            }
        }
        System.out.println();
        System.out.println(sTime);
    }
}
