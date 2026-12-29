helpers
deepShiftWithDynVar: anInteger var: aDynVar
	"Plain method-only recursion ending in shift, reading aDynVar dref after resumption."

	| resumed |
	anInteger = 0 ifTrue: [
		resumed := [ :k | k ] shift.
		^ resumed + aDynVar dref ].
	^ 1 + (self deepShiftWithDynVar: anInteger - 1 var: aDynVar)
