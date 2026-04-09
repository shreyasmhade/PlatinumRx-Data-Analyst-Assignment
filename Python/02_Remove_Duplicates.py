"""
PlatinumRx Assignment | Python – Phase 3
File: 02_Remove_Duplicates.py
Description: Remove duplicate characters from a string while
             preserving the original order of first occurrence.
"""

# ─────────────────────────────────────────────────────────────
# Core function
# ─────────────────────────────────────────────────────────────

def remove_duplicates(input_string: str) -> str:
    """
    Remove duplicate characters from a string, keeping only the
    FIRST occurrence of each character (order preserved).

    Algorithm:
        1. Start with an empty result string.
        2. Loop through every character in the input.
        3. If the character is NOT already in result, append it.
        4. If it IS already present, skip it.

    Args:
        input_string (str): The string to process.

    Returns:
        str: New string with duplicate characters removed.

    Raises:
        TypeError: If input is not a string.
    """
    if not isinstance(input_string, str):
        raise TypeError(f"Expected a string, got {type(input_string).__name__}.")

    result = ""                          # accumulate unique characters here

    for char in input_string:            # iterate over every character
        if char not in result:           # only add if not already seen
            result += char

    return result


# ─────────────────────────────────────────────────────────────
# Bonus: case-insensitive variant
# ─────────────────────────────────────────────────────────────

def remove_duplicates_case_insensitive(input_string: str) -> str:
    """
    Same as remove_duplicates but treats 'A' and 'a' as the same
    character (keeps whichever appears first, in its original case).
    """
    if not isinstance(input_string, str):
        raise TypeError(f"Expected a string, got {type(input_string).__name__}.")

    result     = ""
    seen_lower = ""     # track lowercase versions already included

    for char in input_string:
        if char.lower() not in seen_lower:
            result     += char
            seen_lower += char.lower()

    return result


# ─────────────────────────────────────────────────────────────
# Demo / test run
# ─────────────────────────────────────────────────────────────

if __name__ == "__main__":
    test_cases = [
        "programming",
        "hello world",
        "aabbccdd",
        "abcabc",
        "PlatinumRx",
        "112233",
        "",
        "a",
        "aaaa",
    ]

    print("=" * 55)
    print("  Remove Duplicates – Demo Output")
    print("=" * 55)
    print(f"{'Input':<20} {'Output (case-sensitive)':<20} {'Output (case-insensitive)'}")
    print("-" * 55)

    for s in test_cases:
        out_cs  = remove_duplicates(s)
        out_ci  = remove_duplicates_case_insensitive(s)
        print(f"{repr(s):<20} {repr(out_cs):<20} {repr(out_ci)}")

    print("=" * 55)

    # ── Interactive mode ──────────────────────────────────────
    print("\nEnter a string to remove duplicates (or 'q' to quit):")
    while True:
        user_input = input("  String: ")
        if user_input.lower() == "q":
            print("Goodbye!")
            break
        print(f"  Case-sensitive  → {repr(remove_duplicates(user_input))}")
        print(f"  Case-insensitive→ {repr(remove_duplicates_case_insensitive(user_input))}\n")
