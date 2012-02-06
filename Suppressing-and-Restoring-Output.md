Developers often need to support the concept of a _quiet_ flag in their script.  This commonly leads
to code that gets cumbersome really fast:

```ruby
puts 'tell the user something' unless options[:quiet]
```

This then leads to the refactoring of creating your own method to output text that accounts for the
supplied or defined option:

```ruby
def write(text)
  puts text unless @options[:quiet]
end

write 'I should not see this'
```

This works when you only have a few puts statements that handle the requirements but is less
effective when you have conditional logic to support that control the output.

A different approach is to use the _suppress_ and _restore_ output methods:

```ruby

supress_output if options[:quiet]

report do
  ...
  report do
    ...
  end
  ...
end

restore_output
```

using the above the logic or the number of statements creating output are irrelevant.

### Open Question

Perhaps the better way to do this is make this an option of the report block?
