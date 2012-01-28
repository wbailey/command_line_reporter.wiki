## Report Blocks

The most important concept of command line reporter is the usage of report block.  This is what
sets up the capability of having [[Formatters|formatters]] do all of their work.  The following are
the allowed values of the options hash argument to the _report_ method:

* _:message_ - The string that is displayed as the first part of the message to the user
* _:complete_ - The string that completes the message to the user
* _:type_ - Define as 'inline' if you want the message and complete strings on the same line
* _:indent_size_ - The number of spaces to indent the current level

```ruby
report(:message => 'running', :complete => 'finished', :type => 'inline', :indent_size => 8) do
  # code here
end
```

### Variable Access

Just like any block in ruby if the code requires access outside it then you need to initialize the
variable prior to the block.

```ruby
counter = 0

report do
  ...
  counter += 1
  ...
end

aligned(counter, :align => 'right', :width => 50)
```
