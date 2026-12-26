import QtQuick
import QtTest
import "../../../shell/Ui"

Item {
  id: root
  width: 200
  height: 200

  Item {
    id: row
    width: 200
    height: 30
  }

  PointerMoveGate {
    id: gate
    referenceItem: root
    threshold: 1
  }

  TestCase {
    name: "PointerMoveGateCooldown"

    function init() {
      gate.reset()
    }

    function test_cooldown_blocks_synthetic_hover_moves() {
      gate.disarmFor(200)
      verify(!gate.moved(row, { x: 10, y: 10 }))
      // A real pointer move must stay blocked while cooldown is active. Jitter
      // under the 1 px threshold would pass even if cooldown were ignored.
      verify(!gate.moved(row, { x: 10, y: 50 }))
      verify(gate.movedDuringCooldown)
    }

    function test_cooldown_allows_initial_sample_override() {
      gate.disarmFor(200)
      gate.allowInitialSample()
      verify(gate.moved(row, { x: 10, y: 10 }))
    }

    function test_moved_resumes_after_cooldown_expires() {
      gate.disarmFor(40)
      verify(!gate.moved(row, { x: 10, y: 10 }))
      wait(80)
      verify(gate.moved(row, { x: 10, y: 50 }))
    }

    function test_real_move_during_cooldown_takes_over_afterward() {
      gate.disarmFor(40)
      verify(!gate.moved(row, { x: 10, y: 10 }))
      verify(!gate.moved(row, { x: 10, y: 50 }))
      wait(80)
      verify(gate.moved(row, { x: 10, y: 50 }))
    }
  }
}
