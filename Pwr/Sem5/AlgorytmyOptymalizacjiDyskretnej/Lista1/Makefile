CXX = g++
FLAGS = -O2 -std=c++17

all: zad1 zad2 zad3 zad4

zad%: zad%.cpp
	$(CXX) $(FLAGS) -o $@ $<

test: all
	./run_tests.sh

clean:
	rm -f zad1 zad2 zad3 zad4