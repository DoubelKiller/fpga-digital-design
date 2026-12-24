// Reproduction toolchain chosen for the portfolio. The report did not include a build file.
ThisBuild / scalaVersion := "2.13.12"
name := "fpga-vending-machine"
libraryDependencies ++= Seq(
  "edu.berkeley.cs" %% "chisel3" % "3.6.1",
  "edu.berkeley.cs" %% "chiseltest" % "0.6.2" % Test
)
addCompilerPlugin("edu.berkeley.cs" % "chisel3-plugin" % "3.6.1" cross CrossVersion.full)
scalacOptions ++= Seq("-deprecation", "-language:reflectiveCalls")
Compile / unmanagedSourceDirectories := Seq(baseDirectory.value / "archive" / "design", baseDirectory.value / "revision")
Test / unmanagedSourceDirectories := Seq(
  baseDirectory.value / "archive" / "tests",
  baseDirectory.value / "verification"
)
