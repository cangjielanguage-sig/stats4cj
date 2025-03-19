package stats4cj.exception

public class BoundException <: Exception {
    public init() {
        super("Input is outside of range.")
    }
}
