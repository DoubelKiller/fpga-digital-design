// DTU 02139, Group 12 (2024). Transcribed from the team report, Appendix A, section 11.3.
import chisel3._
import chisel3.util._

class dispTxt(maxCount: Int) extends Module {
  val io = IO(new Bundle {
    val active = Input(Bool())
    val seg = Output(UInt(7.W))
    val an = Output(UInt(4.W))
  })

  val sevSeg = WireDefault("b1111111".U(7.W))
  val select = WireDefault("b1110".U(4.W))
  val sevSegTxt = Module(new SevenSegTxt())

  // Display counter
  val countReg = RegInit(0.U(2.W)) // can count to 3
  val countMax = RegInit(0.U(17.W)) // Can count to 100k
  countMax := countMax + 1.U // countMax increments every time it passes through when
  when(countMax === maxCount.U) {
    countReg := countReg + 1.U // increments by one
    countMax := 0.U // resets
  }

  // Scrolling text counter
  /*
  This counter ensures the selection of different letters in "COCA-COLA".
  It always starts from its initial state when it becomes "active" and then 'scrolls' through
  Afterward, it returns to its initial state.
  */

  val countRegTxt = RegInit(0.U(32.W))
  val countTxt = RegInit(0.U(4.W))
  when(io.active) { // Counts ONLY when the text should be displayed
    countRegTxt := countRegTxt + 1.U
  }.otherwise { // Otherwise, both select and counter are set to 0
    countRegTxt := 0.U
    countTxt := 0.U
  }

  when(countRegTxt === (maxCount * 1000).U) {
    countRegTxt := 0.U
    when(countTxt === 9.U) {
      countTxt := 0.U
    }.otherwise {
      countTxt := countTxt + 1.U
    }
  }

  sevSegTxt.io.in := 0.U // Default/Don't care
  switch(countReg) {
    is(0.U) {
      sevSegTxt.io.in := countTxt + 0.U
      select := "b1000".U
    }
    is(1.U) {
      sevSegTxt.io.in := countTxt + 1.U
      select := "b0100".U
    }
    is(2.U) {
      sevSegTxt.io.in := countTxt + 2.U
      select := "b0010".U
    }
    is(3.U) {
      sevSegTxt.io.in := countTxt + 3.U
      select := "b0001".U
    }
  }

  sevSeg := sevSegTxt.io.out
  io.an := ~select
  io.seg := ~sevSeg
}
