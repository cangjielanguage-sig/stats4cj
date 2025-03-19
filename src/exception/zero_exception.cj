package stats4cj.exception

public class ZeroException <: Exception {
    public init() {
        super("Must not contain zero values.")
    }
}
