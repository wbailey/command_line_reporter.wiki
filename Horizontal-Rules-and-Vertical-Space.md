A common task is to create a horizontal rule with a string:

```ruby
puts '-------------------------------------------------'
```

This works but how it is hard to read and work with.  Ruby allows for a more compact syntax:

```ruby
puts '-' * 80
```

In this case we are not solving a huge problem but a common one when writing scripts that involve
formatting.  Suppose we want to create a horizontal rule with some blank space to follow as shown
below:

```ruby
puts '=' * 60
puts "\n\n\n\n"
```

The above works but doesn't really tell the next developer your intentions.  Using command line
reporter the above is written:

```ruby
horizontal_rule :width => 60, :color => 'red'
vertical_spacing 4
```

The above reads like english instead of requiring the developer to mentally parse the string in the
_puts_ statement.

### API Reference

* _horizontal_rule(hash)_
  * _:char_ - The character used to build the rule.  _Default: '-'_
  * _:width_ - The width in characters of the rule.  _Default: 100_
  * _:color_ - The color to use for the terminal output i.e. 'red' or 'blue' or 'green'
  * _:bold_ - true|false to boldface the font
* _vertical_spacing(int)_
  * Number of blank lines to output.  _Default: 1_
