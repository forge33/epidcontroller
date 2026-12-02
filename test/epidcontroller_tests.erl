-module(epidcontroller_tests).

-include_lib("eunit/include/eunit.hrl").

integral_holds_when_the_error_returns_to_zero_test() ->
  {ok, Pid} = epidcontroller:start_link(),
  ok = epidcontroller:setPID(Pid, 2, 1.0, 0, 1),
  ok = epidcontroller:setTarget(Pid, 10),
  ?assertEqual(30.0, epidcontroller:update(Pid, 0)),
  ?assertEqual(10.0, epidcontroller:update(Pid, 10)).

integral_clamps_instead_of_resetting_test() ->
  {ok, Pid} = epidcontroller:start_link(),
  ok = epidcontroller:setPID(Pid, 0, 1.0, 0, 1),
  ok = epidcontroller:setMaxIntegral(Pid, 5),
  ok = epidcontroller:setTarget(Pid, 10),
  ?assertEqual(5.0, epidcontroller:update(Pid, 0)),
  ?assertEqual(5.0, epidcontroller:update(Pid, 0)).

setPID_keeps_the_integral_limits_test() ->
  {ok, Pid} = epidcontroller:start_link(),
  ok = epidcontroller:setMaxIntegral(Pid, 5),
  ok = epidcontroller:setPID(Pid, 0, 1.0, 0.0, 1),
  ok = epidcontroller:setTarget(Pid, 10.0),
  ?assertEqual(5.0, epidcontroller:update(Pid, 0.0)).

a_new_target_clears_the_integral_test() ->
  {ok, Pid} = epidcontroller:start_link(),
  ok = epidcontroller:setPID(Pid, 0, 1.0, 0, 1),
  ok = epidcontroller:setTarget(Pid, 10),
  ?assertEqual(10.0, epidcontroller:update(Pid, 0)),
  ok = epidcontroller:setTarget(Pid, 10),
  ?assertEqual(20.0, epidcontroller:update(Pid, 0)),
  ok = epidcontroller:setTarget(Pid, 30),
  ?assertEqual(30.0, epidcontroller:update(Pid, 0)).

readme_gains_are_accepted_test() ->
  {ok, Pid} = epidcontroller:start_link(),
  ?assertEqual(ok, epidcontroller:setPID(Pid, 100, 19.2, 195, 3)).

zero_sample_time_is_rejected_test() ->
  {ok, Pid} = epidcontroller:start_link(),
  ?assertError(function_clause, epidcontroller:setPID(Pid, 1, 0, 0, 0)).
