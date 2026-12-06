defmodule MyApp.ExampleTest do
  use ExUnit.Case, async: true

  doctest MyApp.Example

  describe "hello/1" do
    test "greets the given name" do
      assert MyApp.Example.hello(:world) == "Hello, world!"
    end
  end
end
