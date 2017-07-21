require 'command_line_reporter'

class Example
  include CommandLineReporter

  def run
    example_span
    vertical_spacing 2
    three_column_span
    vertical_spacing 2
    four_column_span
    vertical_spacing 2
  end

  def example_span
    header title: 'Table with Span', align: 'center', width: 65

    table border: true do
      row do
        column 'first'
        column 'second'
      end
      row do
        column 'spanned', span: 2, align: 'right'
      end
    end
  end

  def three_column_span
    header title: 'Table with Span', align: 'center', width: 65

    table border: true do
      row do
        column 'first'
        column 'second'
        column 'third'
      end
      row do
        column '1 spanned', span: 2
        column 'after'
      end
      row do
        column 'before'
        column '2 spanned', span: 2, align: 'right'
      end
      row do
        column 'first'
        column 'second'
        column 'third'
      end
    end
  end

  def four_column_span
    header title: 'Table with Span', align: 'center', width: 65

    table border: true do
      row do
        column 'first'
        column 'second'
        column 'third'
        column 'four'
      end
      row do
        column 'spanned cols 1 and 2', span: 2
        column 'after 3'
        column 'after 4'
      end
      row do
        column 'spanned cols 1 and 2', span: 2
        column 'after 3'
        column 'after 4'
      end
      row do
        column 'before 1'
        column '2 spanned', span: 2, align: 'right'
        column 'after 4'
      end
      row do
        column 'first'
        column 'second'
        column 'third'
        column 'fourth'
      end
      row do
        column 'before 1'
        column '3 spanned', span: 3, align: 'center'
      end
    end
  end
end

Example.new.run
