"""
PlatinumRx Assignment | Python – Phase 3
File: 01_Time_Converter.py
Description: Convert integer minutes into "X hrs Y minutes" format.
"""

# ─────────────────────────────────────────────────────────────
# Core conversion function
# ─────────────────────────────────────────────────────────────

def convert_minutes(total_minutes: int) -> str:
    """
    Convert a non-negative integer (minutes) into a human-readable
    string in the format  "X hrs Y minutes".

    Args:
        total_minutes (int): Total number of minutes to convert.

    Returns:
        str: Formatted time string.

    Raises:
        ValueError: If the input is negative or not an integer.
    """
    if not isinstance(total_minutes, int):
        raise ValueError(f"Input must be an integer, got {type(total_minutes).__name__}.")
    if total_minutes < 0:
        raise ValueError("Minutes cannot be negative.")

    hours           = total_minutes // 60   # integer division  → whole hours
    remaining_mins  = total_minutes  % 60   # modulo            → leftover minutes

    # Build a readable string, handling singular / plural
    hr_label  = "hr"  if hours          == 1 else "hrs"
    min_label = "min" if remaining_mins == 1 else "mins"

    if hours == 0:
        return f"{remaining_mins} {min_label}"
    elif remaining_mins == 0:
        return f"{hours} {hr_label}"
    else:
        return f"{hours} {hr_label} {remaining_mins} {min_label}"


# ─────────────────────────────────────────────────────────────
# Demo / test run
# ─────────────────────────────────────────────────────────────

if __name__ == "__main__":
    test_cases = [0, 1, 59, 60, 61, 90, 130, 180, 200, 1440]

    print("=" * 40)
    print("  Time Converter – Demo Output")
    print("=" * 40)
    print(f"{'Input (mins)':<15} {'Output'}")
    print("-" * 40)

    for mins in test_cases:
        result = convert_minutes(mins)
        print(f"{mins:<15} {result}")

    print("=" * 40)

    # ── Interactive mode ──────────────────────────────────────
    print("\nEnter a number of minutes to convert (or 'q' to quit):")
    while True:
        user_input = input("  Minutes: ").strip()
        if user_input.lower() == "q":
            print("Goodbye!")
            break
        try:
            mins = int(user_input)
            print(f"  → {convert_minutes(mins)}\n")
        except ValueError as e:
            print(f"  Error: {e}\n")
