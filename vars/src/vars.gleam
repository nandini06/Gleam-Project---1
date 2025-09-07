import argv
import gleam/int
import gleam/io

pub fn main() {
  case argv.load().arguments {
    ["get", k, n] -> get(k, n)
    _ -> io.println("Usage: vars get <k> <n>")
  }
}

fn get(k: String, n: String) -> Nil {
  case int.parse(k), int.parse(n) {
    Ok(num1), Ok(num2) -> {
      ops(num1, num2)
    }
    _, _ -> {
      io.println("Error happened while parsing numbers to Int.")
    }
  }
}

fn ops(k: Int, n: Int) {
  let sum = { k * { k + 1 } * { { 2 * k } + 1 } } / 6
  io.println(
    "Sum of Square of First K = "
    <> int.to_string(k)
    <> "  Natural Number = "
    <> int.to_string(sum),
  )
}
