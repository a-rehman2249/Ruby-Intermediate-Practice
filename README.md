# Ruby Intermediate Practice

This project is a collection of Ruby intermediate practice exercises. The files demonstrate Ruby concepts such as blocks, procs, lambdas, enumerable methods, classes, keyword arguments, safe navigation, and small text-processing applications.

## Basic Practice

### `Basic_Practice/Enmerable_Importance/basic_example.rb`

This file demonstrates the importance of the `Enumerable` module:

- The `Numbers` class stores a list of numbers.
- The class includes `Enumerable` and defines an `each` method.
- The `each` method passes every number to a block using `yield`.
- `Enumerable` methods such as `select` can then be used on the `Numbers` object.
- The example selects numbers greater than `5` and prints the result.

## Problems

### `proc_lambda.rb`

This file compares a `Proc` with a lambda:

- Both receive an argument block and print the values.
- A proc is more flexible and does not require every declared argument to be supplied.
- A lambda behaves more strictly and raises an `ArgumentError` when the wrong number of arguments is passed.

### `problems/blocks_and_calling_drills.rb`

This file practices Ruby blocks, method chaining, safe navigation, and keyword arguments:

- Removes `nil` values, removes extra spaces, converts text to uppercase, sorts it, and joins the result.
- Uses `&.` to safely access nested values and return `UNKNOWN` when a value is missing.
- Defines a `bill` method using required and optional keyword arguments.

### `problems/class_with_enumerable.rb`

This file creates an `Employees` class that includes `Enumerable`:

- `@employees` stores employee names and salaries.
- The `each` method yields each employee record.
- `select` filters employees earning more than `50,000`.
- `map` creates an array containing employee names.
- `find` searches for an employee by name.

### `problems/Class_with_enumerable_and_comparable.rb`

This file demonstrates `Enumerable` and `Comparable`:

- `Student` objects store a name and marks.
- `Comparable` uses the `<=>` method to compare students by marks.
- The `each` method yields the student's name and marks.
- `students.min.marks` returns the lowest marks using the comparison method.

### `problems/enumerable_backend.rb`

This file recreates basic enumerable behavior manually:

- `each` iterates through all employees.
- `select` returns employees that match a condition.
- `map` creates a new array by transforming every employee.
- `find` returns the name of the first employee matching a condition.

### `problems/small_drills.rb`

This file practices common array and hash operations using a list of orders:

- `select` filters orders by status.
- `find` returns the first matching order.
- `sum` calculates paid revenue.
- `all?` checks whether every paid order exceeds a limit.
- `tally` counts orders for each status.
- `max_by` finds the largest paid orders.
- `group_by` and `transform_values` calculate paid spend for each user.

### `problems/log_analyzer.rb`

This file analyzes login log entries:

- Splits each log line into time, user, action, and status fields.
- Groups results by user in a data array.
- Counts successful and failed login attempts.
- Tracks consecutive failures.
- Adds `FLAGGED` when a user reaches three consecutive failures.
- Prints the final summary for every user.

### `problems/music_system.rb`

This file demonstrates a small enumerable playlist system:

- `Playlist` contains an array of songs.
- `add` creates a song and allows method chaining.
- `include Enumerable` provides methods such as `sum`.
- `Song` stores a title and duration in seconds.
- The example calculates the total playlist duration.

### `problems/storemanagment.rb`

This file implements a basic product catalog:

- `Product` stores a name, price, category, and stock count.
- `Catalog` stores products by name and includes `Enumerable`.
- `search` finds products by text, ignoring letter case.
- `low_stock` finds products below a stock limit.
- `by_category` groups products by category.
- The example prints the catalog, search results, low-stock items, and grouped categories.

### `problems/text_editor.rb`

This file is a small interactive text editor with undo and redo:

- Text entered by the user is added to the current text.
- `undo` restores the previous text state.
- `redo` restores a state removed by undo.
- The program continues until it is stopped manually.

## How to use

1. Install Ruby on your system.
2. Open this project in a terminal.
3. Run a file with `ruby filename.rb`.

For example:

```bash
ruby problems/small_drills.rb
```
