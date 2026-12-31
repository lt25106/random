module Main exposing (main)

import Browser
import Html exposing (button, div, input, text)
import Html.Attributes exposing (disabled, value)
import Html.Events exposing (onClick, onInput)
import Random

type Msg = Pick Int | Edit String | Submit

type alias Model =
    { answer : Maybe Int, entry : String, tries : Int, hint : String }

update msg model =
    case msg of
        Pick n ->
            { model | answer = Just n }
        Edit line ->
            { model | entry = line }
        Submit ->
            case ( model.answer, String.toInt model.entry ) of
                ( Just target, Just n ) ->
                    if n < 0 || n > 100 then
                        model
                    else if n == target then
                        { model | answer = Nothing, hint = "Correct! Guesses taken: " ++ String.fromInt (model.tries + 1) }
                    else
                        { model | tries = model.tries + 1, entry = "", hint = if n < target then "Too low!" else "Too high!" }
                _ ->
                    model

view model =
    div []
        [ text model.hint
        , input [ value model.entry, onInput Edit ] []
        , button [ onClick Submit, disabled (model.answer == Nothing) ] [ text "Guess" ]
        ]

main =
    Browser.element
        { init = \() -> ( Model Nothing "" 0 "Guess 0 to 100", Random.generate Pick (Random.int 0 100) )
        , view = view
        , update = \msg model -> ( update msg model, Cmd.none )
        , subscriptions = always Sub.none
        }
