// DTU 02139, Group 12 (2024). Transcribed from the team report, Appendix A, section 11.4.
import chisel3._
import chisel3.util._

class FSM extends Module {
  val io = IO(new Bundle {
    val price = Input(UInt(5.W))
    val coin2 = Input(Bool())
    val coin5 = Input(Bool())
    val buy = Input(Bool())
    val releaseCan = Output(Bool())
    val alarm = Output(Bool())
    val refill = Input(Bool())
    val sum = Input(UInt(7.W))
    val newSum = Output(UInt(7.W))
    val lights = Output(UInt(14.W))
    val isEnough = Output(Bool())
  })

  io.alarm := false.B
  io.releaseCan := false.B
  io.newSum := io.sum

  val canLights = RegInit("b11111111111111".U(14.W))
  io.lights := canLights

  io.isEnough := io.sum >= io.price

  def rising_edge(input: Bool): Bool = {
    input & !RegNext(input)
  }

  // States
  object State extends ChiselEnum {
    val alarm, rel_can, add5, add2, idle, refill = Value
  }
  import State._

  val stateReg = RegInit(idle)

  // Next state logic
  switch(stateReg) {
    is(idle) {
      when(rising_edge(io.buy)) {
        when(!io.isEnough || io.sum === 0.U) {
          stateReg := alarm
        }.otherwise {
          stateReg := rel_can
          io.newSum := io.sum - io.price
          canLights := canLights << 1
        }
      }.elsewhen(rising_edge(io.coin5)) {
        stateReg := add5
      }.elsewhen(rising_edge(io.coin2)) {
        stateReg := add2
      }.elsewhen(rising_edge(io.refill)) {
        stateReg := refill
      }

      when(io.lights === "b00000000000000".U) {
        io.isEnough := false.B
      }
    }

    is(alarm) {
      io.alarm := true.B
      when(!io.buy) {
        stateReg := idle
      }
    }

    is(rel_can) {
      io.releaseCan := true.B
      when(!io.buy) {
        stateReg := idle
      }
    }

    is(add5) {
      when(io.sum >= 94.U) {
        io.newSum := 99.U
      }.otherwise {
        io.newSum := io.sum + 5.U
      }
      stateReg := idle
    }

    is(add2) {
      when(io.sum >= 97.U) {
        io.newSum := 99.U
      }.otherwise {
        io.newSum := io.sum + 2.U
      }
      stateReg := idle
    }

    is(refill) {
      canLights := "b11111111111111".U
      stateReg := idle
    }
  }
}
