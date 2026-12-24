// DTU 02139, Group 12 (2024). Transcribed from the team report, Appendix A, section 11.2.
import chisel3._
import chisel3.util._

class BCD(maxCount: Int) extends Module {
  val io = IO(new Bundle {
    val sum = Input(UInt(8.W))
    val price = Input(UInt(8.W))
    val seg = Output(UInt(7.W))
    val an = Output(UInt(4.W))
  })

  val select = WireDefault("b1110".U(4.W))
  val decoder = Module(new SevenSegDec())

  // *** your code starts here

  val countReg = RegInit(0.U(2.W)) // can count to 3
  val countMax = RegInit(0.U(17.W)) // Can count to 100k

  countMax := countMax + 1.U // countMax increments every time it passes through when
  when(countMax === maxCount.U) {
    countReg := countReg + 1.U // increments by one
    countMax := 0.U // resets
  }

  switch(countReg) {
    is(0.U) { select := "b0001".U }
    is(1.U) { select := "b0010".U }
    is(2.U) { select := "b0100".U }
    is(3.U) { select := "b1000".U }
  }

  // BCD table
  val bcdTable = Wire(Vec(100, UInt(8.W)))
  for (i <- 0 until 100) {
    bcdTable(i) := (((i / 10) << 4) + (i % 10)).U
  }

  val BCD = RegInit(0.U(8.W))
  BCD := bcdTable(Mux(countReg > 1.U, io.sum, io.price))

  val tur = WireDefault("b0000".U(4.W))
  switch(countReg) {
    is(0.U) { tur := BCD(3, 0) }
    is(1.U) { tur := BCD(7, 4) }
    is(2.U) { tur := BCD(3, 0) }
    is(3.U) { tur := BCD(7, 4) }
  }

  decoder.io.in := tur
  io.seg := ~decoder.io.out
  io.an := ~select
}
