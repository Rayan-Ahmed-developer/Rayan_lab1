% Facts about the match
opponent(england).
competition(bilateral_series).
home_away(home).
batting_position(3).

% Rule 1: IF competition is Asia Cup THEN low
runs_class(low) :- competition(asia_cup).

% Rule 2: IF opponent is India THEN low
runs_class(low) :- opponent(india).

% Rule 3: IF opponent is Sri Lanka THEN medium
runs_class(medium) :- opponent(sri_lanka).

% Rule 4: IF opponent is Australia THEN high
runs_class(high) :- opponent(australia).

% Rule 5: IF opponent is West Indies THEN medium
runs_class(medium) :- opponent(west_indies).

% Rule 6: IF opponent is Zimbabwe THEN high
runs_class(high) :- opponent(zimbabwe).

% Rule 7: IF opponent is South Africa THEN low
runs_class(low) :- opponent(south_africa).

% Rule 8: IF opponent is England THEN medium
runs_class(medium) :- opponent(england).

% Rule 9: IF batting position is 3 or lower AND home match THEN low
runs_class(low) :- batting_position(P), P >= 3, home_away(home).

% Rule 10: IF no rule matches THEN medium
runs_class(medium).

% Query: ?- predict(Class).
predict(Class) :- once(runs_class(Class)).
