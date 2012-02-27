Writing reports sometimes requires some formatted output delineating sections or require a report
title to make it easier to read.  Command Line Reporter give you a couple of methods to make this
task trivial.  Here is the API:

* _header(hash)_ and _footer(hash)_
  * _:title_ - The title text for the section.  _Default: 'Report'_
  * _:width_ - The width in characters for the section.  _Default: 100_
  * _:align_ - 'left'|'right'|'center' align the title text.  _Default: 'left'_
  * _:spacing_ - Number of vertical lines to leave as spacing after|before the header|footer.
    _Default: 1_
  * _:timestamp_ - Include a line indicating the timestamp below|above the header|footer text.
    Either true|false.  _Default: false_
  * _:rule_ - true|false indicates whether to include a horizontal rule below|above the
    header|footer.  _Default: false_
  * _:color_ - The color to use for the terminal output i.e. 'red' or 'blue' or 'green'
  * _:bold_ - true|false to boldface the font

## Examples

```bash
header :title => 'Pinterest Report', :width => 80, :align => 'center', :rule => true, :color => 'green', :bold => true, :timestamp => true
```

![Screenshot](http://i.imgur.com/XWvRq.png)
