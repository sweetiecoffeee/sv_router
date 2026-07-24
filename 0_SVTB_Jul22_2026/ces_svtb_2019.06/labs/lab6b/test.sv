program automatic test(router_io.TB rtr_io);
  //Lab 6 - Task 8, Step 3
  //import the complete router_test_pkg
  import router_test_pkg::*;

  //Lab 6 - Task 11, Step 2
  //Delete the component declarations

  //Lab 6 - Task 11, Step 3
  //declare an instance of the Environment. Call it env
  Environment env;

  initial begin
  //Lab 6 - Task 11, Step 4 - deleted
  //Lab6 - Task 11, Step 5
  //construct the Environment. Pass a name string and instance of interface
  env = new("env", rtr_io);

  //Lab6 - Task 11, Step 6
  //Configure the environment using it's configure() method
  env.configure();

  //Lab6 - Task 11, Step 7
  //Copy the Environment's run_for_n_packets to test's run_for_n_packets
  //This is needed by the Generator and Scoreboard
  run_for_n_packets = env.run_for_n_packets;

  //Lab6 - Task 11, Step 8
  //Run the test using the run method in the environment
  env.run();
  end

  //Lab 6 - Task 11, Step 9
  //Delete the reset task
endprogram: test
