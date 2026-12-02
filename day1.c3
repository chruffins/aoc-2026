import std::io;
import std::collections;
import std::sort;
import common;

// learning c3 through advent of cdoe

fn void main() {
	Path path = "data/day1.txt";
	File? file = file::open_path( path, "r");
	if (catch err = file) {
		io::printfn("it's over.");
	}
	defer (void)file.close();

	// now file is non-optional?
	HashMap{int, int} appearances;
	appearances.init(mem);

	String? line;
	while (true) {
		line = io::readline(mem, &file);
		if (catch err = line) {
			break;
		}
		int id = line.to_int()!!;

		if (appearances.has_key(id)) {
			appearances[id] += 1;
		} else {
			appearances[id] = 1;
		}
	}

	Pair{int, int}[] pairs = alloc::new_array(mem, Pair{int, int}, appearances.len());
	int i = 0;
	appearances.@each(; key, value)
	{
		pairs[i] = {key, value};
		i++;
	};

	sort::quicksort(pairs, &common::compare_pair_second_desc);

	int result = 1;
	for (int j = 0; j < 3; j++) {
		io::printfn("%d %d", pairs[j].first, pairs[j].second);
		result *= pairs[j].first;
	}

	io::printfn("final result: %d", result);

	// part 2 lol
	sort::quicksort(pairs, &common::compare_pair_second);

	result = 1;
	for (int j = 0; j < 3; j++) {
		io::printfn("%d %d", pairs[j].first, pairs[j].second);
		result *= pairs[j].first;
	}

	io::printfn("final result: %d", result);
}