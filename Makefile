# Makefile for static-analysis-optimizer in C++

CXX=g++
CXXFLAGS=-std=c++17 -Wall -Wextra -Werror -Iinclude
OBJS=$(wildcard src/*.o)
EXEC=static-analysis-optimizer

all: $(EXEC)

$(EXEC): $(OBJS)
	$(CXX) $(OBJS) -o $@

src/%.o: src/%.cpp include/config.h
	$(CXX) -c $< -o $@ $(CXXFLAGS)

include/cfg_builder.h: include/config.h
	touch $@

.PHONY: clean test integration_test

clean:
	@rm -f $(OBJS) $(EXEC)

test: clean
	./$(EXEC) --test

integration_test: clean
	./$(EXEC) --integration-test