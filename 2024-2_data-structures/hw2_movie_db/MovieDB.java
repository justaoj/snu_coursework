/**
 * Genre, Title 을 관리하는 영화 데이터베이스.
 *
 * MyLinkedList 를 사용해 각각 Genre와 Title에 따라 내부적으로 정렬된 상태를
 * 유지하는 데이터베이스이다.
 */
public class MovieDB {
	private MyLinkedList<MyLinkedList<MovieDBItem>> movieDatabase;
	public MovieDB() {
		movieDatabase = new MyLinkedList<>();
	}

	public void insert(MovieDBItem item) {
		Node<MyLinkedList<MovieDBItem>> genreNode = movieDatabase.head;
		while (genreNode.getNext() != null) {
			MyLinkedList<MovieDBItem> currentGenreList = genreNode.getNext().getItem();
			MovieDBItem genreRepresentative = currentGenreList.head.getNext().getItem();

			if (genreRepresentative.getGenre().equals(item.getGenre())) {
				Node<MovieDBItem> movieNode = currentGenreList.head;
				while (movieNode.getNext() != null) {
					MovieDBItem currentMovie = movieNode.getNext().getItem();
					if (currentMovie.getTitle().equals(item.getTitle())) {
						return;
					} else if (currentMovie.getTitle().compareTo(item.getTitle()) > 0) {
						movieNode.insertNext(item);
						return;
					}
					movieNode = movieNode.getNext();
				}
				movieNode.insertNext(item);
				return;
			} else if (genreRepresentative.getGenre().compareTo(item.getGenre()) > 0) {
				MyLinkedList<MovieDBItem> newGenreList = new MyLinkedList<>();
				newGenreList.head.insertNext(item);
				genreNode.insertNext(newGenreList);
				return;
			}
			genreNode = genreNode.getNext();
		}
		MyLinkedList<MovieDBItem> newGenreList = new MyLinkedList<>();
		newGenreList.head.insertNext(item);
		genreNode.insertNext(newGenreList);
	}

	public void delete(MovieDBItem item) {
		Node<MyLinkedList<MovieDBItem>> genreNode = movieDatabase.head;
		while (genreNode.getNext() != null) {
			genreNode = genreNode.getNext();
			MyLinkedList<MovieDBItem> currentGenreList = genreNode.getItem();
			MovieDBItem genreRepresentative = currentGenreList.head.getNext().getItem();

			if (genreRepresentative.getGenre().equals(item.getGenre())) {
				Node<MovieDBItem> movieNode = currentGenreList.head;
				while (movieNode.getNext() != null) {
					if (movieNode.getNext().getItem().getTitle().equals(item.getTitle())) {
						movieNode.removeNext();
						break;
					}
					movieNode = movieNode.getNext();
				}
			}
		}

		genreNode = movieDatabase.head;
		while (genreNode.getNext() != null) {
			MyLinkedList<MovieDBItem> currentGenreList = genreNode.getNext().getItem();
			if (currentGenreList.head.getNext() == null) {
				genreNode.removeNext();
				break;
			}
			genreNode = genreNode.getNext();
		}
	}

	public MyLinkedList<MovieDBItem> search(String term) {
		MyLinkedList<MovieDBItem> searchResults = new MyLinkedList<>();
		Node<MyLinkedList<MovieDBItem>> genreNode = movieDatabase.head;

		while (genreNode.getNext() != null) {
			genreNode = genreNode.getNext();
			Node<MovieDBItem> movieNode = genreNode.getItem().head;
			while (movieNode.getNext() != null) {
				movieNode = movieNode.getNext();
				if (movieNode.getItem().getTitle().contains(term)) {
					searchResults.add(new MovieDBItem(movieNode.getItem().getGenre(), movieNode.getItem().getTitle()));
				}
			}
		}
		return searchResults;
	}

	public MyLinkedList<MovieDBItem> items() {
		MyLinkedList<MovieDBItem> allItems = new MyLinkedList<>();
		Node<MyLinkedList<MovieDBItem>> genreNode = movieDatabase.head;

		while (genreNode.getNext() != null) {
			genreNode = genreNode.getNext();
			Node<MovieDBItem> movieNode = genreNode.getItem().head;
			while (movieNode.getNext() != null) {
				movieNode = movieNode.getNext();
				allItems.add(new MovieDBItem(movieNode.getItem().getGenre(), movieNode.getItem().getTitle()));
			}
		}
		return allItems;
	}
}
