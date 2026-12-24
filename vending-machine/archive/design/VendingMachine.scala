// DTU 02139, Group 12 (2024). Transcribed from the team report, Appendix A, section 11.1.
import chisel3._
import chisel3.util._

class VendingMachine(maxCount: Int) extends Module {
  val io = IO(new Bundle {
    val price = Input(UInt(5.W))
    val coin2 = Input(Bool())
    val coin5 = Input(Bool())
    val buy = Input(Bool())
    val refill = Input(Bool())
    val lights = Output(UInt(14.W))
    val releaseCan = Output(Bool())
    val alarm = Output(Bool())
    val seg = Output(UInt(7.W))
    val an = Output(UInt(4.W))
  })

  val sum = RegInit(0.U(7.W)) // Store output sum

  // FSM
  val fsm = Module(new FSM())

  // Input to FSM
  fsm.io.coin2 := io.coin2
  fsm.io.coin5 := io.coin5
  fsm.io.price := io.price
  fsm.io.buy := io.buy
  fsm.io.refill := io.refill

  // Update sum
  sum := fsm.io.newSum
  fsm.io.sum := sum

  // COCA-COLA text
  val dispTxt = Module(new dispTxt(maxCount))
  dispTxt.io.active := false.B

  // Display
  val BCD = Module(new BCD(maxCount))
  BCD.io.sum := sum // Connect sum to the sum from BCD
  BCD.io.price := io.price

  // Output from FSM
  io.releaseCan := fsm.io.releaseCan
  io.alarm := fsm.io.alarm
  io.lights := fsm.io.lights

  // Output logic
  when(sum === 0.U && BCD.io.price === 0.U) {
    dispTxt.io.active := true.B
    io.seg := dispTxt.io.seg
    io.an := dispTxt.io.an
  }.otherwise {
    io.seg := BCD.io.seg
    io.an := BCD.io.an
  }
}

// generate Verilog
object VendingMachine extends App {
  (new chisel3.stage.ChiselStage).emitVerilog(new VendingMachine(100000))
}
