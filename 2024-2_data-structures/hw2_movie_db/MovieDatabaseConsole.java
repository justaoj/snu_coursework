import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Command-line front end for MovieDB.
 *
 * INSERT %genre% %title%   add a movie (duplicates are ignored)
 * DELETE %genre% %title%   remove a movie
 * SEARCH %term%            list movies whose title contains term
 * PRINT                    list all movies, sorted by genre then title
 * QUIT                     exit
 *
 * Lists print one "(genre, title)" per line, or EMPTY.
 */
public class MovieDatabaseConsole {
	private static final Pattern TWO_ARGS = Pattern.compile("^\\s*%([^%]+)%\\s*%([^%]+)%\\s*$");
	private static final Pattern ONE_ARG = Pattern.compile("^\\s*%([^%]+)%\\s*$");

	public static void main(String[] args) throws IOException {
		BufferedReader br = new BufferedReader(new InputStreamReader(System.in));
		MovieDB db = new MovieDB();
		String line;
		while ((line = br.readLine()) != null) {
			line = line.trim();
			if (line.isEmpty()) continue;
			String cmd = line.split("\\s+", 2)[0];
			String rest = line.substring(cmd.length());
			try {
				switch (cmd) {
					case "INSERT":
					case "DELETE": {
						Matcher m = TWO_ARGS.matcher(rest);
						if (!m.matches()) throw new IllegalArgumentException("usage: " + cmd + " %genre% %title%");
						MovieDBItem item = new MovieDBItem(m.group(1), m.group(2));
						if (cmd.equals("INSERT")) db.insert(item);
						else db.delete(item);
						break;
					}
					case "SEARCH": {
						Matcher m = ONE_ARG.matcher(rest);
						if (!m.matches()) throw new IllegalArgumentException("usage: SEARCH %term%");
						print(db.search(m.group(1)));
						break;
					}
					case "PRINT":
						print(db.items());
						break;
					case "QUIT":
						return;
					default:
						throw new IllegalArgumentException("unknown command: " + cmd);
				}
			} catch (IllegalArgumentException e) {
				System.err.println(e.getMessage());
			}
		}
	}

	private static void print(MyLinkedList<MovieDBItem> items) {
		if (items.isEmpty()) {
			System.out.println("EMPTY");
			return;
		}
		for (MovieDBItem item : items) {
			System.out.println("(" + item.getGenre() + ", " + item.getTitle() + ")");
		}
	}
}
