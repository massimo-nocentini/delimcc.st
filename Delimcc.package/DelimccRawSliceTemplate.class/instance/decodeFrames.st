private
decodeFrames
	"Decode my compaction-safe (oops, meta) raw StackPage representation into chained divorced Contexts, top first, bottom with nil sender."

	| oops meta n frames below oopIdx |
	oops := pair at: 1.
	meta := pair at: 2.
	n := meta size bitShift: -4.
	frames := Array new: n.
	oopIdx := 1.
	1 to: n do: [ :k |
		| base flags32 numArgs numBelow ipOffset isBlock method receiver stacked closure stackPtr ctx |
		base := (k - 1) bitShift: 4.
		flags32 := self uint32From: meta at: base + 1.
		numArgs := self uint32From: meta at: base + 5.
		numBelow := self uint32From: meta at: base + 9.
		ipOffset := self uint32From: meta at: base + 13.
		isBlock := ((flags32 bitShift: -24) bitAnd: 16rFF) ~= 0.
		method := oops at: oopIdx.
		receiver := oops at: oopIdx + 1.
		stacked := oops at: oopIdx + 2.
		closure := isBlock
			           ifTrue: [ stacked ]
			           ifFalse: [ nil ].
		stackPtr := numArgs + numBelow.
		ctx := Context newForMethod: method.
		ctx instVarAt: 2 put: ipOffset - 6.
		ctx instVarAt: 3 put: stackPtr.
		ctx instVarAt: 4 put: method.
		ctx instVarAt: 5 put: closure.
		ctx instVarAt: 6 put: receiver.
		1 to: stackPtr do: [ :s | ctx at: s put: (oops at: oopIdx + 2 + s) ].
		frames at: k put: ctx.
		oopIdx := oopIdx + 3 + stackPtr ].
	below := nil.
	n to: 1 by: -1 do: [ :i |
		below := (frames at: i)
			         privSender: below;
			         yourself ].
	^ frames
