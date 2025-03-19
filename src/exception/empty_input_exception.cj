package stats4cj.exception

public class EmptyInputException <: Exception {
    public init() {
        super("Input must not be empty.")
    }
}
