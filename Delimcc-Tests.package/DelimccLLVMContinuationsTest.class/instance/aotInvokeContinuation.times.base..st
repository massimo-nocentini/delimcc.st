helpers - llvm aot
aotInvokeContinuation: aCallable times: count base: baseInt
	<llvmAot>
	| acc i |
	acc := 0.
	i := 1.
	[ i <= count ] whileTrue: [
		acc := acc + (aCallable value: baseInt + i).
		i := i + 1 ].
	^ acc
