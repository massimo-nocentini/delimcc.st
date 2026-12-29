*Delimcc
callccEscape
	"Evaluate me with a lexical escape continuation whose home context lies inside an enclosing self-delimited #reset."

	^ self value: [ :x | ^ x ]
