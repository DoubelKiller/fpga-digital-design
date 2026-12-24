// DTU 02139, Group 12 (2024). Transcribed from the team report, Appendix A, section 11.6.
import chisel3._
import chisel3.util._

class SevenSegTxt extends Module {
  val io = IO(new Bundle {
    val in = Input(UInt(4.W))
    val out = Output(UInt(7.W))
  })

  val sevSeg = WireDefault(0.U)

  switch(io.in) {
    is(0.U)  { sevSeg := "b0111001".U } // C
    is(1.U)  { sevSeg := "b0111111".U } // O
    is(2.U)  { sevSeg := "b0111001".U } // C
    is(3.U)  { sevSeg := "b1110111".U } // A
    is(4.U)  { sevSeg := "b1000000".U } // -
    is(5.U)  { sevSeg := "b0111001".U } // C
    is(6.U)  { sevSeg := "b0111111".U } // O
    is(7.U)  { sevSeg := "b0111000".U } // L
    is(8.U)  { sevSeg := "b1110111".U } // A
    is(9.U)  { sevSeg := "b0000000".U }
    is(10.U) { sevSeg := "b0000000".U }
    is(11.U) { sevSeg := "b0000000".U }
    is(12.U) { sevSeg := "b0000000".U }
  }

  io.out := sevSeg
}
