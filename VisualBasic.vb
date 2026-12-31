Imports System

Module GuessingGame
    Sub Main()
        Dim answer As Integer = New Random().Next(101)
        Dim guesses As Integer = 0
        Do
            Console.Write("Guess a number between 0 and 100: ")
            Dim line As String = Console.ReadLine()
            If line Is Nothing Then Exit Do
            Dim guess As Integer
            If Not Integer.TryParse(line, guess) OrElse guess < 0 OrElse guess > 100 Then Continue Do
            guesses += 1
            If guess = answer Then
                Console.WriteLine("Correct! Guesses taken: " & guesses)
                Exit Do
            End If
            Console.WriteLine(If(guess < answer, "Too low!", "Too high!"))
        Loop
    End Sub
End Module
