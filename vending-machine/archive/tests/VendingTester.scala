// Archived transcription from DTU 02139, Group 12 (2024), Appendix B, §12.1, p. 24.
// This waveform driver sets a price and generates a VCD. It has no functional assertions.
import chisel3._
import chiseltest._
import org.scalatest.flatspec.AnyFlatSpec

class VendingTester extends AnyFlatSpec with ChiselScalatestTester {
  "Vending machine test" should "pass" in {
    test(new VendingMachine(2)).withAnnotations(Seq(WriteVcdAnnotation)) { dut =>
      println("We are generting a VCD file with the test of the vending machine")
      dut.io.price.poke(4.U)
      dut.clock.step(100)
    }
  }
}
