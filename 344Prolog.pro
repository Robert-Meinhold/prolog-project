% cave walls (make sure cavedosent go left)
cave([[0, 0, 2, 3], [2, 0, 1, 2], [3, 0, 3, 1], [6, 0, 1, 2], [7, 0, 1, 3], [8, 0, 4, 4], [9, 4, 3, 1], [10, 5, 2, 1], [0, 4, 6, 6], [3, 3, 3, 1], [4, 2, 1, 1], [6, 5, 1, 5], [7, 8, 1, 2], [8, 9, 3, 1], [11, 8, 1, 2]]).

start([0,3]).

travel([X,Y], right, [NewX,Y]) :-
    NewX is X+1.

travel([X,Y], down, [X,NewY]) :-
    NewY is Y-1.
travel([X,Y], up, [X,NewY]) :-
    NewY is Y+1.

% cave walls bounds
bounds(Right, Bottom, Top) :-
    cave(Walls),

    findall(R, (member([X,_,W,_], Walls),
                R is X+W), Rights),
    max_list(Rights, Right),

    findall(Y, member([_,Y,_,_], Walls), Bottoms),
    min_list(Bottoms, Bottom),

    findall(T, (member([_,Y,_,H], Walls),
                T is Y+H), Tops),
    max_list(Tops, Top).


% check if wall 
wall([X,Y], [WallX,WallY,W,H]) :-
    X >= WallX,
    X < WallX+W,
    Y >= WallY,
    Y < WallY+H.

% check if pposition its moving too is safe
safe([X,Y]) :-
    bounds(Right, Bottom, Top),
    X =< Right,
    Y >= Bottom,
    Y < Top,
    cave(Walls),
    \+ (member(Wall, Walls), wall([X,Y], Wall)).


% if fully right you win (:
finished([X,_]) :-
    bounds(Right, _, _),
    X =:= Right.


% find path
solve(Moves) :-
    start(Start),
    safe(Start),
    path(Start, [Start], Moves).


% stop when done
path(Current, _, []) :-
    finished(Current).


% move until right
path(Current, Visited, [Move|Rest]) :-
    travel(Current, Move, Next),
    safe(Next),
    \+ member(Next, Visited),
    path(Next, [Next|Visited], Rest).