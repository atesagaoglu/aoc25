package day3
import scala.io.Source

def findJoltagePart2(bank: String): Long = {
  def find(line: String, start: Int, exp: Int): Long = {
    var m = 0
    var mi = 0
    var bank: String = ""
    bank = line.substring(start)

    for (i <- bank.indices) {
      if (bank(i).asDigit > m && i < bank.length() - (exp)) {
        m = bank(i).asDigit
        mi = i
      }
    }

    if (exp == 0) {
      m
    } else {
      m * math.pow(10, exp).toLong + find(bank, mi + 1, exp - 1)
    }

  }

  find(bank, 0, 11)
}
