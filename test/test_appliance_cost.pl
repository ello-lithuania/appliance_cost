:- encoding(utf8).
:- use_module(library(plunit)).
:- use_module(library(aggregate)).
:- use_module(library(appliance_cost)).

:- begin_tests(appliance_cost).
near(A, B) :- abs(A-B) < 1.0e-9.
test(energy, true(near(K, 2.0))) :- energy_kwh(2000, 1, K).
test(duty, true(near(K, 1.44))) :- energy_kwh(150, 24, K, [duty(40)]).
test(quantity, true(near(K, 0.24))) :- energy_kwh(10, 6, K, [quantity(4)]).
test(year, true((near(E, 525.6), near(C, 131.4)))) :- running_cost(1.44, 0.25, D), period(E, C) = D.year.
test(month, true(near(E, 36.5))) :- running_cost(1.2, 1, D), period(E, _) = D.month.
test(week, true(near(E, 4))) :- running_cost(2, 1, D, [days_per_week(2)]), period(E, _) = D.week.
test(payback, true(near(Y, 4))) :- payback_years(100, 25, Y).
test(no_payback, fail) :- payback_years(100, 0, _).
test(hours, error(domain_error(_, 25))) :- energy_kwh(1, 25, _).
test(negative, error(domain_error(_, -1))) :- running_cost(1, -1, _).
:- end_tests(appliance_cost).
