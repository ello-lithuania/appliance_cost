# appliance_cost

What an appliance uses and costs per week, month and year, and when a more efficient one pays for itself. A pack for SWI-Prolog 9, without dependencies.

```
?- pack_install(appliance_cost).
?- use_module(library(appliance_cost)).
?- energy_kwh(150, 24, Kwh, [duty(40)]), running_cost(Kwh, 0.25, Cost).
Kwh = 1.44,
Cost = cost{day:period(1.44,0.36), month:..., week:period(10.08,2.52), year:period(525.6,131.4)}.
```

Every exported predicate is documented in the source with PlDoc. Run the
tests with `swipl -p library=prolog -g run_tests -t halt test/test_appliance_cost.pl`.

Made by [buiciai.lt](https://buiciai.lt/) with the help of AI (Claude) and covered by unit tests.

License: BSD-2-Clause, see [LICENSE](LICENSE).
