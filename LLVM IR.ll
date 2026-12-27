declare i32 @printf(ptr, ...)
declare i32 @scanf(ptr, ...)
declare i64 @time(ptr)
declare i32 @rand()
declare void @srand(i32)

@low     = unnamed_addr constant [10 x i8] c"Too low!\0A\00"
@high    = unnamed_addr constant [11 x i8] c"Too high!\0A\00"
@input   = unnamed_addr constant [ 3 x i8] c"%d\00"
@prompt  = unnamed_addr constant [33 x i8] c"Guess the number from 1 to 100:\0A\00"
@correct = unnamed_addr constant [32 x i8] c"Correct! You took %d attempts.\0A\00"

define i32 @main() {
entry:
    ; seed random
    %time = call i64 @time(ptr null)
    %seed = trunc i64 %time to i32
    call void @srand(i32 %seed)

    %r1 = call i32 @rand()
    ; mod ans
    %r2 = srem i32 %r1, 100
    %ans = add i32 %r2, 1

    %att_ptr = alloca i32
    store i32 1, ptr %att_ptr
    
    %guess_ptr = alloca i32
    br label %loop_start

loop_start:
    call i32 (ptr, ...) @printf(ptr @prompt)
    call i32 (ptr, ...) @scanf(ptr @input, ptr %guess_ptr)
    %guess = load i32, ptr %guess_ptr
    %correct = icmp eq i32 %ans, %guess
    br i1 %correct, label %equal, label %not_equal

not_equal:
    %more = icmp sgt i32 %guess, %ans
    %msg = select i1 %more, ptr @high, ptr @low
    call i32 (ptr, ...) @printf(ptr %msg)

    %att = load i32, ptr %att_ptr
    %new_att = add i32 %att, 1
    store i32 %new_att, ptr %att_ptr
    br label %loop_start

equal:
    %attempts = load i32, ptr %att_ptr
    call i32 (ptr, ...) @printf(ptr @correct, i32 %attempts)
    ret i32 0
}
