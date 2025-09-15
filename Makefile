CXX := g++
CXXFLAGS := -std=c++17 -Wall -Wextra -Wpedantic -O2 -Iinclude
DBGFLAGS := -Og -g
TARGET := build/app
SRC_DIR := src
BUILD_DIR := build

SRCS := $(shell find $(SRC_DIR) -name '*.cpp')
OBJS := $(patsubst $(SRC_DIR)/%.cpp,$(BUILD_DIR)/%.o,$(SRCS))

.PHONY: all release debug run clean tree

all: release

release: CXXFLAGS += -DNDEBUG
release: $(TARGET)
@echo "✅ Build (release) OK"

debug: CXXFLAGS := -std=c++17 -Wall -Wextra -Wpedantic $(DBGFLAGS) -Iinclude
debug: $(TARGET)
@echo "✅ Build (debug) OK"

$(TARGET): $(OBJS)
@mkdir -p $(BUILD_DIR)
$(CXX) $(CXXFLAGS) $^ -o $@

$(BUILD_DIR)/%.o: $(SRC_DIR)/%.cpp
@mkdir -p $(dir $@)
@echo "Compiling $<"
$(CXX) $(CXXFLAGS) -c $< -o $@

run: release
./$(TARGET) --help

clean:
rm -rf $(BUILD_DIR)

tree:
@echo "Project tree:"
@find . -maxdepth 3 -type d -o -type f \( -name '*.cpp' -o -name '*.hpp' -o -name 'Makefile' \) | sed 's|^\./||'
