helpers
vmSlicesStackPages
	"Answer whether the VM captures a continuation as a live slice of its stack: the LLVM hybrid VM does. The others, such as the VM with Cogit, capture ordinary contexts, so that a continuation is never married there, and gives the same answers."

	^ (self marriedStateOf: nil) notNil
