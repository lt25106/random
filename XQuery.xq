xquery version "3.1";
declare namespace output = "http://www.w3.org/2010/xslt-xquery-serialization";
declare option output:method "text";
declare variable $seed external;
declare variable $guesses external;
declare variable $answer := floor(random-number-generator($seed)?number * 101);

declare function local:play($values as xs:integer*, $attempt as xs:integer) as xs:string {
  if (empty($values)) then "Keep the seed and append your next guess (0 to 100)."
  else if ($values[1] = $answer) then "Correct! Guesses taken: " || $attempt
  else (if ($values[1] lt $answer) then "Too low!" else "Too high!")
       || codepoints-to-string(10) || local:play(tail($values), $attempt + 1)
};

let $values := tokenize(normalize-space($guesses), "\s+")[. castable as xs:integer] ! xs:integer(.)
return local:play($values[. ge 0 and . le 100], 1)
