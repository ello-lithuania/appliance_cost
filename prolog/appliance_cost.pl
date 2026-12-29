:- module(appliance_cost,
          [ energy_kwh/3,          % +Watts, +HoursPerDay, -KwhPerDay
            energy_kwh/4,          % +Watts, +HoursPerDay, -KwhPerDay, +Options
            running_cost/3,        % +KwhPerDay, +PricePerKwh, -Cost
            running_cost/4,        % +KwhPerDay, +PricePerKwh, -Cost, +Options
            payback_years/3        % +ExtraPrice, +YearlySaving, -Years
          ]).
:- use_module(library(error)).
:- use_module(library(option)).

/** <module> Running cost of household appliances

Prices are plain numbers, so any currency works. A year has 365 days and
a month is one twelfth of a year.
*/

%!  energy_kwh(+Watts, +HoursPerDay, -KwhPerDay) is det.
%!  energy_kwh(+Watts, +HoursPerDay, -KwhPerDay, +Options) is det.
%
%   Energy used on a day of use. Options:
%
%     - duty(+Percent)
%       Share of the time the appliance really draws power, default 100.
%     - quantity(+Count)
%       Number of identical appliances, default 1.

energy_kwh(Watts, Hours, Kwh) :-
    energy_kwh(Watts, Hours, Kwh, []).

energy_kwh(Watts, Hours, Kwh, Options) :-
    option(duty(Duty), Options, 100),
    option(quantity(Quantity), Options, 1),
    in_range(Watts, 0, inf),
    in_range(Hours, 0, 24),
    in_range(Duty, 0, 100),
    in_range(Quantity, 0, inf),
    Kwh is Watts*Hours*Duty*Quantity/100000.0.

%!  running_cost(+KwhPerDay, +PricePerKwh, -Cost) is det.
%!  running_cost(+KwhPerDay, +PricePerKwh, -Cost, +Options) is det.
%
%   Cost is a dict with the keys `day`, `week`, `month` and `year`. Each
%   value is a term period(Kwh, Price). Options:
%
%     - days_per_week(+Days)
%       How many days a week the appliance is used, default 7.

running_cost(Kwh, Price, Cost) :-
    running_cost(Kwh, Price, Cost, []).

running_cost(Kwh, Price, Cost, Options) :-
    option(days_per_week(Days), Options, 7),
    in_range(Kwh, 0, inf),
    in_range(Price, 0, inf),
    in_range(Days, 0, 7),
    Week is Kwh*Days,
    Year is Week*365/7.0,
    Month is Year/12,
    maplist(period(Price), [Kwh, Week, Month, Year], [D, W, M, Y]),
    Cost = cost{day:D, week:W, month:M, year:Y}.

period(Price, Kwh, period(Kwh, Money)) :-
    Money is Kwh*Price.

%!  payback_years(+ExtraPrice, +YearlySaving, -Years) is semidet.
%
%   Years until a dearer but more efficient appliance pays for itself.
%   Fails when it saves nothing.

payback_years(Extra, Saving, Years) :-
    in_range(Extra, 0, inf),
    must_be(number, Saving),
    Saving > 0,
    Years is Extra/float(Saving).

in_range(Value, Low, High) :-
    must_be(number, Value),
    (   Value >= Low,
        ( High == inf -> true ; Value =< High )
    ->  true
    ;   domain_error(range(Low, High), Value)
    ).
