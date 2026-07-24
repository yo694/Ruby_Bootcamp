# Ruby Bootcamp Executions

This repository contains executable Ruby programs created while completing a Ruby Bootcamp. Each file demonstrates Ruby concepts through simple, practical examples that can be executed directly.

The repository covers all **78 topics** from the Day 1–Day 3 Ruby Bootcamp gap analysis, including Ruby fundamentals, collections, object-oriented programming, file handling, regular expressions, metaprogramming, and modern Ruby features. :contentReference[oaicite:0]{index=0}

## Repository Structure

```
Ruby-Bootcamp/
│
├── README.md
├── Day1_Ruby_Basics.rb
├── Day2_Ruby_Intermediate.rb
└── Day3_Ruby_Advanced.rb
```

## Topics Covered

### Day 1 – Ruby Fundamentals
- Ruby Environment & RVM
- Pry Basics
- Ruby Design Philosophy
- Integer Iteration
- Bignum, Rational & Complex Numbers
- String Methods
- Heredoc
- Frozen String Literals
- Symbol#to_proc
- Object Equality (`==`, `eql?`, `equal?`)
- `freeze` & `frozen?`
- Variable Sigils
- Splat Operator
- Ignored Variables (`_`)
- Conditional Assignment (`&&=`)
- `if` / `elsif`
- `case` with Range, Class & Regex
- `redo`
- `retry`
- Argument Forwarding (`...`)

### Day 2 – Collections & Object-Oriented Programming
- Array Literals
- `Array.new`
- Array Slicing
- `compact`
- `uniq`
- `concat` vs `+`
- `zip`
- `product`
- `combination`
- `permutation`
- `tally`
- `min_by`
- `max_by`
- `minmax`
- `Hash#dig`
- `Hash#store`
- `merge!`
- `to_a`
- `to_h`
- `any?`
- `all?`
- `none?`
- `sort_by`
- `each_with_object`
- `Range#cover?`
- `Range#include?`
- Endless & Beginless Ranges
- `take`
- `take_while`
- `drop`
- `drop_while`
- `flat_map`
- `collect_concat`
- `block_given?`
- `&block`
- `&method`
- Proc vs Lambda
- Operator Overloading
- `is_a?`
- `instance_of?`
- `private`
- `protected`
- `method_defined?`
- `instance_methods`
- `public_instance_methods`
- Ruby Object Hierarchy

### Day 3 – Advanced Ruby
- Module Constants
- `raise`
- Bare `raise`
- Custom Exceptions
- Inline Rescue
- `File.foreach`
- File Path Methods
- `Pathname`
- `Tempfile`
- `__FILE__`
- `__dir__`
- JSON
- CSV
- `require`
- `require_relative`
- `load`
- `$LOAD_PATH`
- `format`
- Regex Flags
- Non-Greedy Quantifiers
- `Regexp.new`
- `Regexp.escape`
- `MatchData`
- Global Match Variables
- `public_send`
- `send`
- Monkey Patching
- Refinements
- `instance_exec`
- Pattern Matching
- Pin Operator
- `deconstruct`
- `deconstruct_keys`
- Numbered Block Parameters
- Endless Methods
- `Data.define`

## How to Run

Check your Ruby version:

```bash
ruby --version
```

Run any execution file:

```bash
ruby Ruby_A.rb
```

```bash
ruby Part_B.rb
```

```bash
ruby Part_C.rb
```
```bash
ruby Part_D.rb
```

## Purpose

This repository serves as a personal Ruby learning reference containing executable examples for core and advanced Ruby concepts. It was created to reinforce understanding through hands-on coding and to track progress while completing the Ruby Bootcamp.
