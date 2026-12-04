tests - valueOnce
testValueOnceDrivesAGenerator
	"A generator that resumes each continuation once gives the same values with valueOnce: as with value:."

	| collect |
	collect := [ :invoke |
	           | out k |
	           out := OrderedCollection new.
	           k := [
	                #( 1 2 3 4 ) do: [ :x |
		                [ :kk |
		                out add: x.
		                kk ] shift ].
	                nil ] reset.
	           [ k isNil ] whileFalse: [ k := invoke value: k ].
	           out asArray ].
	self assert: (collect value: [ :k | k valueOnce: nil ]) equals: #( 1 2 3 4 ).
	self assert: (collect value: [ :k | k value: nil ]) equals: #( 1 2 3 4 )