import std::io;
import std::collections;

fn char position_to_waypoint(int current_position) {
	current_position = current_position % 6; // roygbv
	switch (current_position)
	{
	case 0:
		return 'r';
	case 1:
		return 'o';
	case 2:
		return 'y';
	case 3:
		return 'g';
	case 4:
		return 'b';
	case 5:
		return 'v';
	default:
		unreachable("... What?");
	}
}

fn int waypoint_to_position(char waypoint) {
	switch (waypoint)
	{
	case 'r':
		return 0;
	case 'o':
		return 1;
	case 'y':
		return 2;
	case 'g':
		return 3;
	case 'b':
		return 4;
	case 'v':
		return 5;
	default:
		return -1; // not gonna bother with error logic!
	}
}

fn int distance_to_next_waypoint(int current_position, char next_waypoint) {
	char current_waypoint = position_to_waypoint(current_position);
	int start = waypoint_to_position(current_waypoint);
	int end = waypoint_to_position(next_waypoint);

	if (start < 0 || end < 0) {
		abort("Bad character");
	}
	// r -> o = 1, o -> r = 5 so maybe
	// o -> g = 2, g -> o = 4
	// distance = end - start % 6 ?
	// unless start = end then distance = 6
	int waypoint_distance = (start == end) ? 6 : ((end - start) % 6 + 6) % 6;

	return waypoint_distance;
}

fn void part1() {
	Path path = "data/day2.txt";
	File? file = file::open_path(path, "r");
	if (catch err = file) {
		abort("no data file");
	}
	defer (void)file.close();

	int distance_travelled = 0;
	char? next_pt;
	while (true) {
		next_pt = file.read_byte();
		if (catch err = next_pt) {
			break;
		}
		int incr = distance_to_next_waypoint(distance_travelled, next_pt);
		// io::printfn("%c -> %c : %d", position_to_waypoint(distance_travelled), next_pt, incr);
		distance_travelled += incr;
	}

	io::printfn("distance travelled: %d", distance_travelled);
}

fn void part2() {
	Path path = "data/day2.txt";
	File? file = file::open_path(path, "r");
	if (catch err = file) {
		abort("no data file");
	}
	defer (void)file.close();

	int distance_travelled = 0;
	// optimal is r -> v -> b -> g -> y -> o?
	HashMap{char, int} appearances;
	char? next_pt;
	while (true) {
		next_pt = file.read_byte();
		if (catch err = next_pt) {
			break;
		}

		if (appearances.has_key(next_pt)) {
			appearances[next_pt] += 1;
		} else {
			appearances[next_pt] = 1;
		}
	}

	/*
	appearances.@each(; key, value)
	{
		io::printfn("%c : %d", key, value);
		distance_travelled += 6 * value;
		distance_travelled += 5; // comes out to n times but we only need it n-1 times
	};
	distance_travelled -= 5;
	*/
	char last_letter = 0;
	foreach (char c : "rvbgyo")
	{
		if (appearances.has_key(c)) {
			int times = appearances[c]!! - 1;
			int incr = distance_to_next_waypoint(distance_travelled, c);
			io::printfn("%c -> %c : %d", position_to_waypoint(distance_travelled), c, incr);
			io::printfn("%c -> %c x%d : %d", c, c, times, times * 6);
			distance_travelled += incr;
			distance_travelled += times * 6;
		}
	}

	io::printfn("distance travelled: %d", distance_travelled);
}

fn void main() {
	part1();
	part2();
}