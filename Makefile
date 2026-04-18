CXX = g++
CXXFLAGS = -std=c++17 -g -Wall -Wextra

# Directory containing this Makefile (tests need cwd = here for ./solution)
MAKEFILE_DIR := $(dir $(abspath $(lastword $(MAKEFILE_LIST))))

# Default and explicit "all" both build the game binary
all: solution

solution: starter.cpp
	$(CXX) $(CXXFLAGS) -o solution starter.cpp

clean:
	rm -f solution game_output.csv

# Use python3 -m pytest so tests run even when pytest is not on PATH
test: solution
	cd "$(MAKEFILE_DIR)" && python3 -m pytest test_game.py

.PHONY: all clean test
