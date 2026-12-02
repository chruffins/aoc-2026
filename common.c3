module common;

import std::io;
import std::collections;

fn int compare_pair_second(Pair{int, int} a, Pair{int, int} b) {
	if (a.second < b.second) return -1; 
	if (a.second > b.second) return 1;
	return 0;
}

fn int compare_pair_second_desc(Pair{int, int} a, Pair{int, int} b) {
	if (a.second < b.second) return 1; 
	if (a.second > b.second) return -1;
	return 0;
}

