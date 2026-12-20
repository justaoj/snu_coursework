public interface ListInterface<T> extends Iterable<T> {
	boolean isEmpty();

	int size();

	void add(T item);

	T first();

	void removeAll();
}
