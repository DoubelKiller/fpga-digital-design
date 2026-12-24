// New standalone alternative to BCD.scala. The archived VendingMachine still uses BCD.
// Pipeline the digit position alongside the packed number so both refer to the same scan slot.
import chisel3._
import chisel3.util._

class AlignedDisplay(maxCount: Int) extends Module {
  require(maxCount >= 1)
  val io = IO(new Bundle {
    val sum = Input(UInt(8.W))    // machine range 0..99
    val price = Input(UInt(8.W))  // machine range 0..31
    val seg = Output(UInt(7.W))
    val an = Output(UInt(4.W))
  })

  val (_, advance) = Counter(true.B, maxCount + 1)
  val (slot, _) = Counter(advance, 4)
  val value = Mux(slot(1), io.sum, io.price)
  val table = VecInit((0 until 100).map(i => (16 * (i / 10) + i % 10).U(8.W)))
  val packed = RegNext(table(value(6, 0)), 0.U(8.W))
  val position = RegNext(slot, 0.U(2.W))

  val decoder = Module(new SevenSegDec)
  decoder.io.in := Mux(position(0), packed(7, 4), packed(3, 0))
  io.an := ~UIntToOH(position, 4)
  io.seg := ~decoder.io.out
}
