## Even More Examples

The first thing you want to do is be able to run the examples.  Clone the repository:

```bash
$ git clone git@github.com:wbailey/command_line_reporter.git
...
$ cd command_line_reporter
$ ruby -I lib example/simple.rb
...
```

### examples/nested.rb

```
calculating first expression
  calculating second expression
    pixelizing...10%
    pixelizing...20%
    pixelizing...30%
    pixelizing...40%
    pixelizing...50%
    pixelizing...60%
    pixelizing...70%
    pixelizing...80%
    pixelizing...90%
    pixelizing...100%
  done
  calculating second expression
    pixelizing...10%
    pixelizing...20%
    pixelizing...30%
    pixelizing...40%
    pixelizing...50%
    pixelizing...60%
    pixelizing...70%
    pixelizing...80%
    pixelizing...90%
    pixelizing...100%
  done
done
--------------------
x: 4
y: 6
z: 10
```

### examples/progress.rb

```
..............................................................................................................
100%
-
                                                                                                    ****[;::;<](^-^)
x: 110
y: 10
```

### examples/quiet.rb

```
..........
```

### examples/quiet.rb -q

```
```

### examples/simple.rb

```
..........
Sum: 100
```

### examples/table.rb

```
      TABLE EXAMPLES - Borders, Wrapping, Alignment and Padding

                             Table 0

+------------+----------------------+--------------------------------+
|   xxxxxx   |    xxxxxxxxxxxxxxxxx |                   xxxxxxxxxx   | 
|   xxxxxx   |                      |                                | 
|   xxxxxx   |                      |                                | 
|   xxxxxx   |                      |                                | 
|   xxxxxx   |                      |                                | 
|   xxxxxx   |                      |                                | 
|   xxxxxx   |                      |                                | 
|        x   |                      |                                | 
+------------+----------------------+--------------------------------+
|   xxxxxx   |            xxxxxxxxx |   xxxxxxxxxxxxxxxxxxxxxxxxxx   | 
|   xxxxxx   |                      |                      xxxxxxx   | 
|   xxxxxx   |                      |                                | 
|        x   |                      |                                | 
+------------+----------------------+--------------------------------+
|   xxxxxx   | xxxxxxxxxxxxxxxxxxxx |                   xxxxxxxxxx   | 
|            | xxxxxxxxxxxxxxxxxxxx |                                | 
|            |                   xx |                                | 
+------------+----------------------+--------------------------------+


                             Table 1

   xxxx           xxxxxxx           xxxxxxxxxxxxxxxxxxxxxx     
   x                                xxxxxxxxxxxxxxxxxxxxx      
   xxxx      xxxxxxxxxxxxxxxx       xxxxxxxxxxxx               
   xxxx            xxxx                                        
   xxxx                                                        
   xxxx                                                        
   xxxx                                                        
   xxxx                                                        
   xxxx                                                        
   x                                                           
   xxxx          xxxxxxxx           xxxxxxxxxxxxxxxxxxxxxx     
   xxxx                             x                          
   xxxx                                                        
   xx                                                          


An example of a table with a header row.  The color and border properties are not inherited

+----------------------+--------------------------------+-----------------+
| MY NAME IS REALLY LO |      ADDRESS                   | CITY            | 
| NG AND WILL WRAP AND |                                |                 | 
|          HOPE        |                                |                 | 
+----------------------+--------------------------------+-----------------+
|        Ceaser        |      1 Appian Way              | Rome            | 
+----------------------+--------------------------------+-----------------+
|    Richard Feynman   |      1 Golden Gate             | Quantum Field   | 
+----------------------+--------------------------------+-----------------+


The same table with the properties inherited from the first row

+----------------------+--------------------------------+-----------------+
| MY NAME IS REALLY LO |      ADDRESS                   | CITY            | 
| NG AND WILL WRAP AND |                                |                 | 
|          HOPE        |                                |                 | 
+----------------------+--------------------------------+-----------------+
|        Ceaser        |      1 Appian Way              | Rome            | 
+----------------------+--------------------------------+-----------------+
|    Richard Feynman   |      1 Golden Gate             | Quantum Field   | 
+----------------------+--------------------------------+-----------------+
```
