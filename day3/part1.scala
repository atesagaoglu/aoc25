//> using scala 3.7.4
package day3
import scala.io.Source

def findJoltagePart1(input: String): Int = {
  var m = 0
  var m2 = 0
  var mi = 0

  for (i <- input.indices) {
    if (input(i).asDigit > m && i < input.length() - 1) {
      m = input(i).asDigit
      mi = i
    }
  }

  for (i <- input.substring(mi + 1)) {
    if (i.asDigit > m2) {
      m2 = i.asDigit
    }
  }

  return m * 10 + m2
}

@main
def main(): Unit = {
  val input = Source.fromFile("input")
  var part1 = 0
  var part2: Long = 0
  for (line <- input.getLines()) {
    part1 += findJoltagePart1(line)
    part2 = part2 + findJoltagePart2(line)
  }

  println(s"Part1: ${part1}")
  println(s"Part2: ${part2}")
}
