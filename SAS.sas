/* Run this file once, then submit %guess(50) and check the log. */
%macro start_game;
    %global answer attempts;
    data _null_;
        call symputx('answer', floor(rand('uniform') * 101), 'G');
    run;
    %let attempts=0;
    %put Guess a number between 0 and 100.;
%mend;

%macro guess(value);
    %if %length(%superq(value)) = 0 %then %return;
    %if %sysfunc(notdigit(%superq(value))) %then %return;
    %if %sysevalf(&value > 100) %then %return;
    %let attempts=%eval(&attempts + 1);
    %if &value < &answer %then %put Too low!;
    %else %if &value > &answer %then %put Too high!;
    %else %do;
        %put Correct! Guesses taken: &attempts;
        %start_game
    %end;
%mend;

%start_game
