tests - adversarial
testAdversarialEnsureAndUnwindAcrossMultiShot
	"k unwind runs ensure: blocks without spending k, and each subsequent multi-shot k value: runs its own ensure: block."

	| k |
	k := [
		     [ 10 + ([ :kk | kk ] shift) ]
			     ensure: [ log add: #ensure ] ] reset.
	k unwind.
	self assert: log asArray equals: #( #ensure ).
	self assert: (k value: 1) equals: 11.
	self assert: (k value: 2) equals: 12.
	self assert: log asArray equals: #( #ensure #ensure #ensure )
