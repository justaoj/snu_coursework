import java.io.*;
import java.util.*;

public class SortingTest
{
    public static void main(String args[])
    {
        BufferedReader br = new BufferedReader(new InputStreamReader(System.in));

        try
        {
            boolean isRandom = false;    // 입력받은 배열이 난수인가 아닌가?
            int[] value;    // 입력 받을 숫자들의 배열
            String nums = br.readLine();    // 첫 줄을 입력 받음
            if (nums.charAt(0) == 'r')
            {
                // 난수일 경우
                isRandom = true;    // 난수임을 표시

                String[] nums_arg = nums.split(" ");

                int numsize = Integer.parseInt(nums_arg[1]);    // 총 갯수
                int rminimum = Integer.parseInt(nums_arg[2]);    // 최소값
                int rmaximum = Integer.parseInt(nums_arg[3]);    // 최대값

                Random rand = new Random();    // 난수 인스턴스를 생성한다.

                value = new int[numsize];    // 배열을 생성한다.
                for (int i = 0; i < value.length; i++)    // 각각의 배열에 난수를 생성하여 대입
                    value[i] = rand.nextInt(rmaximum - rminimum + 1) + rminimum;
            }
            else
            {
                // 난수가 아닐 경우
                int numsize = Integer.parseInt(nums);

                value = new int[numsize];    // 배열을 생성한다.
                for (int i = 0; i < value.length; i++)    // 한줄씩 입력받아 배열원소로 대입
                    value[i] = Integer.parseInt(br.readLine());
            }

            // 숫자 입력을 다 받았으므로 정렬 방법을 받아 그에 맞는 정렬을 수행한다.
            while (true)
            {
                int[] newvalue = (int[])value.clone();    // 원래 값의 보호를 위해 복사본을 생성한다.
                char algo = ' ';

                String command = br.readLine();
                if (command == null) return;

                long t = System.currentTimeMillis();
                switch (command.charAt(0))
                {
                    case 'B':    // Bubble Sort
                        newvalue = DoBubbleSort(newvalue);
                        break;
                    case 'I':    // Insertion Sort
                        newvalue = DoInsertionSort(newvalue);
                        break;
                    case 'H':    // Heap Sort
                        newvalue = DoHeapSort(newvalue);
                        break;
                    case 'M':    // Merge Sort
                        newvalue = DoMergeSort(newvalue);
                        break;
                    case 'Q':    // Quick Sort
                        newvalue = DoQuickSort(newvalue);
                        break;
                    case 'R':    // Radix Sort
                        newvalue = DoRadixSort(newvalue);
                        break;
                    case 'S':    // Search
                        algo = DoSearch(newvalue);
                        break;
                    case 'X':
                        return;    // 프로그램을 종료한다.
                    default:
                        throw new IOException("잘못된 정렬 방법을 입력했습니다.");
                }
                if (isRandom)
                {
                    // 난수일 경우 수행시간을 출력한다.
                    System.out.println((System.currentTimeMillis() - t) + " ms");
                }
                else
                {
                    // 난수가 아닐 경우 정렬된 결과값을 출력한다.
                    if (command.charAt(0) != 'S') {
                        for (int i = 0; i < newvalue.length; i++) {
                            System.out.println(newvalue[i]);
                        }
                    } else {
                        System.out.println(algo);
                    }
                }

            }
        }
        catch (IOException e)
        {
            System.out.println("입력이 잘못되었습니다. 오류 : " + e.toString());
        }
    }

    ////////////////////////////////////////////////////////////////////////////////////////////////////
    private static int[] DoBubbleSort(int[] value)
    {
        for (int i = 0; i < value.length - 1; i++)
            for (int j = 0; j < value.length - i - 1; j++)
                if (value[j] > value[j + 1]) {
                    int t = value[j];
                    value[j] = value[j + 1];
                    value[j + 1] = t;
                }
        return value;
    }

    ////////////////////////////////////////////////////////////////////////////////////////////////////
    private static int[] DoInsertionSort(int[] value)
    {
        for (int i = 1; i < value.length; i++) {
            int k = value[i], j = i - 1;
            while (j >= 0 && value[j] > k) value[j + 1] = value[j--];
            value[j + 1] = k;
        }
        return value;
    }

    ////////////////////////////////////////////////////////////////////////////////////////////////////
    private static int[] DoHeapSort(int[] value)
    {
        for (int i = value.length / 2 - 1; i >= 0; i--) {
            int l = i, n = value.length;
            while (true) {
                int left = 2 * l + 1, right = 2 * l + 2, largest = l;
                if (left < n && value[left] > value[largest]) largest = left;
                if (right < n && value[right] > value[largest]) largest = right;
                if (largest == l) break;
                int t = value[l];
                value[l] = value[largest];
                value[largest] = t;
                l = largest;
            }
        }
        for (int i = value.length - 1; i >= 0; i--) {
            int t = value[0];
            value[0] = value[i];
            value[i] = t;
            int l = 0, n = i;
            while (true) {
                int left = 2 * l + 1, right = 2 * l + 2, largest = l;
                if (left < n && value[left] > value[largest]) largest = left;
                if (right < n && value[right] > value[largest]) largest = right;
                if (largest == l) break;
                t = value[l];
                value[l] = value[largest];
                value[largest] = t;
                l = largest;
            }
        }
        return value;
    }
    ////////////////////////////////////////////////////////////////////////////////////////////////////
    private static int[] DoMergeSort(int[] value)
    {
        for (int size = 1; size < value.length; size *= 2)
            for (int left = 0; left < value.length - size; left += 2 * size) {
                int mid = left + size - 1, right = Math.min(left + 2 * size - 1, value.length - 1);
                int[] L = Arrays.copyOfRange(value, left, mid + 1), R = Arrays.copyOfRange(value, mid + 1, right + 1);
                int i = 0, j = 0, k = left;
                while (i < L.length && j < R.length) value[k++] = (L[i] <= R[j]) ? L[i++] : R[j++];
                while (i < L.length) value[k++] = L[i++];
                while (j < R.length) value[k++] = R[j++];
            }
        return value;
    }

    ////////////////////////////////////////////////////////////////////////////////////////////////////
    private static int[] DoQuickSort(int[] value)
    {
        // 반복(스택) 방식 퀵 정렬. 피벗은 median-of-three, 분할은 Hoare 방식으로 해서
        // 이미 정렬된 입력이나 중복이 많은 입력에서도 O(n^2)로 떨어지지 않게 한다.
        Stack<int[]> stack = new Stack<>();
        stack.push(new int[]{0, value.length - 1});
        while (!stack.isEmpty()) {
            int[] range = stack.pop();
            int l = range[0], h = range[1];
            if (l >= h) continue;
            int m = l + (h - l) / 2;
            int a = value[l], b = value[m], c = value[h];
            int pivot = (a < b) ? ((b < c) ? b : (a < c ? c : a)) : ((a < c) ? a : (b < c ? c : b));
            // Hoare 분할: 피벗과 같은 값에서도 양쪽 포인터가 멈추므로 중복이 많아도 균형 있게 나뉜다.
            int i = l - 1, j = h + 1;
            while (true) {
                do { i++; } while (value[i] < pivot);
                do { j--; } while (value[j] > pivot);
                if (i >= j) break;
                int t = value[i]; value[i] = value[j]; value[j] = t;
            }
            // [l, j], [j+1, h]. 큰 구간을 먼저 넣어 작은 구간을 먼저 처리 (스택 깊이 O(log n))
            if (j - l > h - j - 1) {
                stack.push(new int[]{l, j});
                stack.push(new int[]{j + 1, h});
            } else {
                stack.push(new int[]{j + 1, h});
                stack.push(new int[]{l, j});
            }
        }
        return value;
    }

    ////////////////////////////////////////////////////////////////////////////////////////////////////
    private static int[] DoRadixSort(int[] value) {
        List<Integer> positives = new ArrayList<>();
        List<Integer> negatives = new ArrayList<>();

        for (int v : value) {
            if (v >= 0) {
                positives.add(v);
            } else {
                negatives.add(v);
            }
        }

        int[] sortedPositives = radixSort(positives.stream().mapToInt(i -> i).toArray());
        int[] sortedNegatives = radixSort(negatives.stream().mapToInt(i -> -i).toArray());

        for (int i = 0; i < sortedNegatives.length / 2; i++) {
            int temp = sortedNegatives[i];
            sortedNegatives[i] = sortedNegatives[sortedNegatives.length - 1 - i];
            sortedNegatives[sortedNegatives.length - 1 - i] = temp;
        }

        int[] result = new int[value.length];
        int index = 0;

        for (int i = 0; i < sortedNegatives.length; i++) {
            result[index++] = -sortedNegatives[i];
        }

        for (int i = 0; i < sortedPositives.length; i++) {
            result[index++] = sortedPositives[i];
        }

        return result;
    }

    private static int[] radixSort(int[] value) {
        int max = Arrays.stream(value).max().orElse(0), exp = 1, n = value.length;
        while (max / exp > 0) {
            int[] output = new int[n], count = new int[10];
            for (int i = 0; i < n; i++) count[(value[i] / exp) % 10]++;
            for (int i = 1; i < 10; i++) count[i] += count[i - 1];
            for (int i = n - 1; i >= 0; i--) output[--count[(value[i] / exp) % 10]] = value[i];
            System.arraycopy(output, 0, value, 0, n);
            exp *= 10;
        }
        return value;
    }

    ////////////////////////////////////////////////////////////////////////////////////////////////////
    private static char DoSearch(int[] value) {
        // O(n) 한 번의 훑기로 데이터 특성을 보고 고른다.
        int n = value.length;
        if (n <= 32) return 'I';    // 매우 작은 입력: 상수 비용이 작은 삽입 정렬

        int descents = 0;    // value[i] > value[i+1] 인 위치 수 (정렬된 정도)
        long min = value[0], max = value[0];
        for (int i = 0; i < n; i++) {
            if (i + 1 < n && value[i] > value[i + 1]) descents++;
            if (value[i] < min) min = value[i];
            if (value[i] > max) max = value[i];
        }

        // 거의 정렬된 입력: 삽입 정렬은 역순 쌍 수에 비례해 O(n)에 가깝다.
        if (descents <= n / 1000) return 'I';

        // 자릿수가 적으면 기수 정렬의 패스 수가 작아 O(n)에 가깝다.
        long span = Math.max(Math.abs(min), Math.abs(max));
        int digits = (span == 0) ? 1 : (int) Math.floor(Math.log10(span)) + 1;
        if (digits <= 3) return 'R';

        // 그 외: 평균적으로 가장 빠른 퀵 정렬
        return 'Q';
    }
}
