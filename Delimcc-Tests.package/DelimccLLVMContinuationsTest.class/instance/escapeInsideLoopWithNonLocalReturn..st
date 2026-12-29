helpers
escapeInsideLoopWithNonLocalReturn: target
	"Exercise callcc escape inside a loop that subsequently performs a non-local ^ from this method."

	#( 10 20 30 40 ) do: [ :each |
		([ :k |
		  each = target ifTrue: [ k value: true ].
		  false ] callcc) ifTrue: [ ^ each * 3 ] ].
	^ -1
