import java.lang.instrument.Instrumentation;
/** per frame: epoch ns, partial tick, camera x y z yaw, avatar x y z (the vehicle under the player's seat), game time */
public class Probe {
  public static void premain(String a, Instrumentation i) { Thread t = new Thread(() -> run(a), "probe"); t.setDaemon(true); t.start(); }
  static long start = 0;
  static void run(String f) {
    try (java.io.PrintWriter w = new java.io.PrintWriter(new java.io.BufferedWriter(new java.io.FileWriter(f), 1 << 16))) {
      Thread.sleep(6000); float lp = -1; long lf = 0; String last = null;
      while (true) {
        java.util.concurrent.locks.LockSupport.parkNanos(400_000);
        try {
          var m = net.minecraft.client.Minecraft.getInstance(); if (m == null || m.player == null || m.level == null || m.gameRenderer == null) continue;
          float p = m.getDeltaTracker().getGameTimeDeltaPartialTick(false);
          java.time.Instant t = java.time.Instant.now(); long ns = t.getEpochSecond() * 1_000_000_000L + t.getNano();
          if (p != lp) { if (last != null) w.println(last); lp = p; start = ns; if (ns - lf > 300_000_000L) { w.flush(); lf = ns; } }
          var c = m.gameRenderer.mainCamera(); if (c == null || !c.isInitialized()) continue; var q = c.position();
          var s = m.player.getVehicle(); var v = s == null ? null : s.getVehicle(); var e = v == null ? null : v.getPosition(p);
          // the last look at a frame before the next one starts: the camera and the tick of that frame are done
          last = String.format(java.util.Locale.ROOT, "%d %.3f %.4f %.4f %.4f %.2f %s %d %d", start, p, q.x, q.y, q.z, c.yRot(), e == null ? "- - -" : String.format(java.util.Locale.ROOT, "%.4f %.4f %.4f", e.x, e.y, e.z), m.level.getGameTime(), m.getFps());
        } catch (RuntimeException e) { }
      }
    } catch (Exception e) { e.printStackTrace(); }
  }
}
