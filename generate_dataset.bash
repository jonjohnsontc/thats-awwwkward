#!/usr/bin/bash

set -o nounset

# Generate 1BRC dataset
# Steps:
# 1. Generate list of 10,000 random locations
# 2. Generate list of 1,000,000,000 temperature values from those locations
NO_ROWS=1000000000
OUTPUT_FILE="measurements.txt"

# Global array to hold all values 
# Figured this was easier than leveraging a str and casting it in functions
declare -a cities

generate_cities() {
    # There is a list of cities available in the /usr/share/zoneinfo set of folders
    # However, there are other files that we don't want
    # So we'll retrieve the list of files, and filter out any non-city names we know of
    mapfile -t cities < <(find /usr/share/zoneinfo -type f \
	    | grep -v -E '\.(tab|list|zi)$|/posix/|/right/' \
	    | sed 's|.*/||' \
	    | grep -v -E '^[A-Z]{3}([+-][0-9]+)?$' \
	    | sort -u)
}

write_rows() {
    local num_cities=${#cities[@]}
    echo "Going to write ${NO_ROWS} measurements out to ./${OUTPUT_FILE} using ${num_cities} unique cities"
    rand_city_no=$(( $RANDOM % num_cities ))
    echo "Here's a random city, ${cities[$rand_city_no]}"

}

generate_cities
write_rows 
