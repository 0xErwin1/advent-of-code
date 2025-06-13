#!/usr/bin/env bash

set -e

set -a
source .env
set +a

AOC_DOMAIL="https://adventofcode.com/"
AOC_YEAR=$(date +%Y)
AOC_DAY=$(date +%d)
INPUT_NAME="input.txt"

if [[ -z "$AOC_SESSION" ]]; then
	echo "Error: AOC_SESSION is not set in .env file."
	exit 1
fi

if ! [ -x "$(command -v wget)" ]; then
	echo "Error: wget is not installed." >&2
	exit 1
fi

POSITIONAL_ARGS=()
while [[ $# -gt 0 ]]; do
	case "$1" in
	-y | --year)
		AOC_YEAR="$2"
		shift 2
		;;
	-d | --day)
		AOC_DAY="$2"
		shift 2
		;;
	-i | --input-name)
		INPUT_NAME="$2"
		shift 2
		;;
	-I | --input-dir)
		INPUT_DIR="$2"
		shift 2
		;;
	-p | --path-to-input)
		PATH_TO_INPUT="$2"
		shift 2
		;;
	-h | --help)
		echo "Usage: $0 [options]"
		echo "Options:"
		echo "  -y, --year <year>          Set the year (default: current year)"
		echo "  -d, --day <day>            Set the day (default: current day)"
		echo "  -i, --input-name <name>    Set the input file name (default: input.txt)"
		echo "  -I, --input-dir <dir>      Set the input directory (default: <year>/day_<day>)"
		echo "  -p, --path-to-input <path> Set the full path to the input file (default: <input-dir>/<input-name>)"
		echo "  -h, --help                 Show this help message"
		exit 0
		;;
	*)
		POSITIONAL_ARGS+=("$1")
		shift
		;;
	esac
done

INPUT_DIR="${AOC_YEAR}/day_${AOC_DAY}"
PATH_TO_INPUT="${INPUT_DIR}/${INPUT_NAME}"
AOC_ULR="${AOC_DOMAIL}${AOC_YEAR}/day/${AOC_DAY}/input"

if [[ ! -d "${INPUT_DIR}" ]]; then
	mkdir -p "${INPUT_DIR}"
fi

if [[ "${AOC_YEAR}" -lt 2015 ]]; then
	echo "Error: The script only supports years up to 2015."
	exit 1
fi

if ! [[ "$AOC_DAY" =~ ^[1-9]$ || "$AOC_DAY" =~ ^1[0-9]$ || "$AOC_DAY" =~ ^2[0-5]$ ]]; then
	echo "Error: Invalid day specified. Please provide a day between 1 and 25. One digit when less than 10, two digits when greater than 9."
	exit 1
fi

wget --no-verbose --output-document - \
	--header "Cookie: session=${AOC_SESSION}" \
	"${AOC_ULR}" >"${PATH_TO_INPUT}"
