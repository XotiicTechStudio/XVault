# Testing and Debugging

**Test loop after every change** ([[Test Loop]]): type check → unit tests → run the app → try the
change by hand → check logs → fix → repeat. Never say "works" without doing it.

Debugging:
1. Reproduce it reliably. Write down the exact steps.
2. Read the full error and the last lines of the log.
3. Find the smallest change that makes it go away; understand **why** before fixing.
4. Add a test that fails before the fix and passes after.
5. Check nothing else broke (run all tests).

Back to [[Coding Guide Map]]
