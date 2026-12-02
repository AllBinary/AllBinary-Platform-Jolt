#!/usr/bin/env bash

# Checks the Clojure files the Jolt converter (the Clojure converter output) generated with Jolt (Clojure on Chez Scheme,
# jolt.exe) and planned_language_build/jolt/jcheck.clj: the hand written runtime is loaded, every namespace of the
# dependencies (META-INF/jolt/src of their jars) and of this project is declared (Java classes refer to each other in
# cycles), every file of this project is loaded (Jolt analyzes every form: an unresolved symbol or a missing var of a
# declared namespace fails it), the dependencies are loaded and every static initializer of this project runs.
# Only this project's errors fail it (a class of an optional dependency, which Maven does not add transitively, gets
# stubs like Clojure). This project's sources are written to <output>/src.
# Tier 3: an exception a static initializer leaves is reported ("Jolt static initializer X left exception <class>", every
# such line is echoed to the Maven log) and reset, not an error; the check fails when the final count line
# "Jolt static initializers run: N (K left an exception)" is missing.
# Arguments: source_dir output_dir object_dir dependency_dir runtime_dir compiler "flags" artifactId fail_on_error
# The compiler is jolt.exe (JOLT in the environment overrides it); the flags are extra jolt arguments before "run".

set -uo pipefail

export PATH="/usr/local/bin:/usr/bin:/bin:$PATH"

source_dir="$(cygpath -u "$1")"
output_dir="$(cygpath -u "$2")"
object_dir="$(cygpath -u "$3")"
dependency_dir="$(cygpath -u "$4")"
runtime_dir="$(cygpath -u "$5")"
compiler="$(cygpath -u "${JOLT:-$6}")"
read -r -a compiler_flags <<< "$7"
artifact="$8"
fail_on_error="${9:-true}"
jcheck="G:/mnt/bc/mydev/work/allbinary_src/JavaAsXmlToLanguageLibraryM/planned_language_build/jolt/jcheck.clj"

if [ ! -d "$source_dir" ]; then
    echo "No Jolt sources: $source_dir"
    exit 0
fi

if [ ! -x "$compiler" ]; then
    echo "Jolt not found: $compiler" >&2
    exit 1
fi

rm -rf "$output_dir" "$object_dir"
mkdir -p "$output_dir/src" "$object_dir"
cp -R "$source_dir/." "$output_dir/src/"
files="$(find "$source_dir" -type f -name '*.clj' | wc -l)"
echo "Jolt files: $files"

# A deep project folder plus a deep package can pass the Windows 260 character path limit, so the check runs in a short
# temporary copy
short_tree="$(mktemp -d /tmp/joltXXXXXX)"
trap 'rm -rf "$short_tree"' EXIT
mkdir -p "$short_tree/runtime" "$short_tree/dependencies" "$short_tree/project"
cp -R "$runtime_dir/." "$short_tree/runtime/"
if [ -d "$dependency_dir/src" ]; then
    cp -R "$dependency_dir/src/." "$short_tree/dependencies/"
fi
cp -R "$source_dir/." "$short_tree/project/"

output="$("$compiler" "${compiler_flags[@]}" run "$(cygpath -w "$jcheck")" "$(cygpath -w "$short_tree/runtime")" "$(cygpath -w "$short_tree/dependencies")" "$(cygpath -w "$short_tree/project")" 2>&1 < /dev/null)"
status=$?
echo "$output" | grep -E '^jcheck' | head -200
# Every exception a static initializer left (reported and reset, Tier 3) reaches the Maven log, then the count line
echo "$output" | grep -E '^Jolt static initializer .* left exception '
counted="$(echo "$output" | grep -E '^Jolt static initializers run: [0-9]+ \([0-9]+ left an exception\)$' | tail -1)"
echo "${counted:-Jolt static initializer count line missing}"
summary="$(echo "$output" | grep -E '^jcheck errors: ' | tail -1)"
if [ "$status" = "0" ] && [ "$summary" = "jcheck errors: 0" ] && [ -n "$counted" ]; then
    echo "Jolt checked: $artifact ($files files)"
    exit 0
fi
echo "$output" | grep -v -E '^jcheck' | head -20
echo "Jolt build failed: $artifact (exit $status)" >&2
if [ "$fail_on_error" = "true" ]; then
    exit 1
fi
exit 0
