
### Tables

Examples are always helpful so let's look at the following:

```ruby
require 'command_line_reporter'

class Example
  include CommandLineReporter

  def run
    table(:border => true) do
     row do
       column('NAME', :width => 20)
       column('ADDRESS', :width => 30, :align => 'right', :padding => 5)
       column('CITY', :width => 15)
     end
     row do
       column('Ceaser')
       column('1 Appian Way')
       column('Rome')
     end
     row do
       column('Richard Feynman')
       column('1 Golden Gate')
       column('Quantum Field')
     end
   end
  end
end

Example.new.run
```

This produces the very simple output with 2 rows and 3 columns of data:

```bash
+----------------------+--------------------------------+-----------------+
| NAME                 |                   ADDRESS      | CITY            | 
+----------------------+--------------------------------+-----------------+
| Ceaser               |              1 Appian Way      | Rome            | 
+----------------------+--------------------------------+-----------------+
| Richard Feynman      |             1 Golden Gate      | Quantum Field   | 
+----------------------+--------------------------------+-----------------+
```

Notice how the properties of the columns for the second and third rows have been inherited from the
first like in HTML.  This makes it a lot easier to write in free-form.  What if you have data to
iterate over and have text that is wider than the column width you have selected?  Not a problem as
the following example demonstrates all of the combinations of the various options:

```ruby
require 'command_line_reporter'

class Example
  include CommandLineReporter

  def run
    table(:border => true) do
      3.times do
        row do
          i = 0
          3.times do
            i += 10
            column('x' * (0 + rand(50)), :align => %w[left right center][rand(3)], :width => i, :padding => rand(5))
          end
        end
      end
    end
  end
end
```

This randomly produces a table with a border that has 3 rows and 3 columns.  Each column gets wider
by 10 characters.  The alignment of the column is demonstrated and you can see where some data
elements have padding around them.

```bash
+------------+----------------------+--------------------------------+
| xxxxxxxxxx |    xxxxxxxxxxxxxx    |   xxxxxxxxxxxxxxxxxxxxxxxxxx   | 
|     xxxxxx |       xxxxxxxxx      |   xxxxxx                       | 
+------------+----------------------+--------------------------------+
| xxxxxxxxxx |    xxxxxxxxxxxxxx    |   xxxxxxxxxxxxxxxxxxxxxxxxxx   | 
| xxxxxxxxxx |    xxxxxxxxxxxxxx    |        xxxxxxxxxxxxxxxxx       | 
| xxxxxxxxxx |    xxxxxxxxxxxxxx    |                                | 
| xxxxxxx    |    xxxx              |                                | 
+------------+----------------------+--------------------------------+
| xxxxxxxxxx |         xxxx         |            xxxxxxxxxxxxxxxxxxx | 
| xxxxxx     |                      |                                | 
+------------+----------------------+--------------------------------+
```

This is all generated randomly to illustrate the features but you get the idea of how to use
alignment, width and padding.

The best feature is *wrapping*.  If the text you are display in a cell is larger than the width it
was given, it will automatically wrap it for you.  Padding and alignment are preserved.  It palso
properly handles the case where the data in one cell causes the wrapping but other cells my not have
the same number of lines to wrap.

