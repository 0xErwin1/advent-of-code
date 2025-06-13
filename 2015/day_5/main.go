package main

import (
	"fmt"
	"os"
	"regexp"
	"strings"
)

const (
	inputFile = "input.txt"
)

func loadInput() []string {
	data, err := os.ReadFile(inputFile)

	if err != nil {
		fmt.Println("Error reading input file:", err)
		os.Exit(1)
	}

	str := string(data)

	strSplited := strings.Split(str, "\n")

	if strSplited[len(strSplited)-1] == "" {
		// Remove the last empty line if it exists
		strSplited = strSplited[:len(strSplited)-1]
	}

	return strSplited
}

func hasThreeVowels(s string) bool {
	vowels := 0
	for _, c := range s {
		switch c {
		case 'a', 'e', 'i', 'o', 'u':
			vowels++
			if vowels >= 3 {
				return true
			}
		}
	}
	return false
}

func hasDoubleLetter(s string) bool {
	for i := 0; i < len(s)-1; i++ {
		if s[i] == s[i+1] {
			return true
		}
	}
	return false
}

func part1(input []string) {
	countNiceStrings := 0
	notValidStringsRegex := regexp.MustCompile(`ab|cd|pq|xy`)

	for _, line := range input {
		if !hasThreeVowels(line) {
			continue
		}

		if !hasDoubleLetter(line) {
			continue
		}

		if notValidStringsRegex.MatchString(line) {
			continue
		}

		countNiceStrings++
	}

	fmt.Printf("Part 1: %d nice strings\n", countNiceStrings)
}

func hasRepeatingPair(s string) bool {
	for i := 0; i < len(s)-1; i++ {
		pair := s[i : i+2]
		rest := s[i+2:]
		if strings.Contains(rest, pair) {
			return true
		}
	}
	return false
}

func hasRepeatWithOneBetween(s string) bool {
	for i := 0; i < len(s)-2; i++ {
		if s[i] == s[i+2] {
			return true
		}
	}
	return false
}

func part2(input []string) {
	countNiceStrings := 0

	for _, line := range input {
		if hasRepeatingPair(line) && hasRepeatWithOneBetween(line) {
			countNiceStrings++
		}
	}

	fmt.Printf("Part 2: %d nice strings\n", countNiceStrings)
}

func main() {
	input := loadInput()

	part1(input)
	part2(input)
}
