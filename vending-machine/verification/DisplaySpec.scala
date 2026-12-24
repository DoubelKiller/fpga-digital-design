// New regression for the reconstructed display modules. A slot lasts maxCount + 1 clocks.
import chisel3._
import chiseltest._
import org.scalatest.flatspec.AnyFlatSpec

class DisplaySpec extends AnyFlatSpec with ChiselScalatestTester {
  private val digits = Vector(0x3f, 0x06, 0x5b, 0x4f, 0x66, 0x6d, 0x7d, 0x07, 0x7f, 0x6f)
  private def activeLow(pattern: Int) = (0x7f ^ pattern).U

  "BCD" should "scan the right price and left credit for all 3200 value pairs" in {
    test(new BCD(2)) { d =>
      d.clock.setTimeout(50000)
      for (credit <- 0 to 99; price <- 0 to 31) {
        d.io.sum.poke(credit.U)
        d.io.price.poke(price.U)
        val frame = Seq(price % 10, price / 10, credit % 10, credit / 10)
        for ((digit, slot) <- frame.zipWithIndex) {
          d.clock.step() // sample after the register has loaded the selected source
          d.io.an.expect((15 ^ (1 << slot)).U)
          d.io.seg.expect(activeLow(digits(digit)))
          d.clock.step(2)
        }
      }
    }
  }

  it should "expose the one-clock handover at both number boundaries" in {
    test(new BCD(2)) { d =>
      d.io.sum.poke(5.U)
      d.io.price.poke(4.U)
      d.clock.step(6)
      d.io.an.expect(11.U) // credit ones just selected
      d.io.seg.expect(activeLow(digits(4)))
      d.clock.step()
      d.io.seg.expect(activeLow(digits(5)))
      d.clock.step(5)
      d.io.an.expect(14.U) // price ones just selected
      d.io.seg.expect(activeLow(digits(5)))
      d.clock.step()
      d.io.seg.expect(activeLow(digits(4)))
    }
  }

  "Scrolling text" should "show all ten windows and wrap to the start" in {
    test(new dispTxt(2)) { d =>
      d.clock.setTimeout(25000)
      val glyphs = Map('C' -> 0x39, 'O' -> 0x3f, 'A' -> 0x77, '-' -> 0x40, 'L' -> 0x38, ' ' -> 0)
      val message = "COCA-COLA    "
      d.io.active.poke(true.B)
      for (offset <- 0 to 10) {
        val window = message.slice(offset % 10, offset % 10 + 4)
        val seen = collection.mutable.Set.empty[Int]
        for (_ <- 0 until 12) {
          val index = Vector(7, 11, 13, 14).indexOf(d.io.an.peek().litValue.toInt)
          assert(index >= 0)
          seen += index
          d.io.seg.expect(activeLow(glyphs(window(index))))
          d.clock.step()
        }
        assert(seen.size == 4)
        if (offset < 10) d.clock.step(2001 - 12)
      }
    }
  }

  "AlignedDisplay" should "pair every digit and anode on all 38400 clocks" in {
    test(new AlignedDisplay(2)) { d =>
      d.clock.setTimeout(50000)
      for (credit <- 0 to 99; price <- 0 to 31) {
        d.io.sum.poke(credit.U)
        d.io.price.poke(price.U)
        val frame = Seq(price % 10, price / 10, credit % 10, credit / 10)
        for ((digit, slot) <- frame.zipWithIndex; _ <- 0 until 3) {
          d.clock.step()
          d.io.an.expect((15 ^ (1 << slot)).U)
          d.io.seg.expect(activeLow(digits(digit)))
        }
      }
    }
  }
}
