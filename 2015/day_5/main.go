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

func containNiceVowels(s string) bool {
	strSplited := strings.Split(s, "")
	count := 0

	for _, letter := range strSplited {
		switch letter {
		case "a", "e", "i", "o", "u":
			count++
			break
		}
	}

	return count == 3
}

func part1(input []string) {
	countNiceStrings := 0
	notValidStringsRegex := regexp.MustCompile(`(ab|cd|pq|xy)`)
	notValidTwoLettersRegex := regexp.MustCompile(`([a-z])*`)

	for _, line := range input {
		niceVowels := containNiceVowels(line)
		twoLetters := notValidTwoLettersRegex.MatchString(line)
		notValidStrings := notValidStringsRegex.MatchString(line)

		fmt.Printf("Line: %s, Nice Vowels: %t, Two Letters: %v, Not Valid Strings: %t\n", line, niceVowels, twoLetters, notValidStrings)

		if notValidStrings {
			continue
		}

		if niceVowels && twoLetters {
			countNiceStrings++
		}
	}

	fmt.Printf("Part 1: %d nice strings\n", countNiceStrings)
}

func part2(input []string) {
	fmt.Println("Part 2 not implemented yet")
}

func main() {
	input := loadInput()

	part1(input)
	part2(input)
}
