private
isBinding: aContext
	"Answer whether aContext evaluates DelimitedDynamicVariableRef>>#during: for a binding of mine."

	^ aContext receiver class == DelimitedDynamicVariableRef and: [
		  aContext receiver dynVar == self and: [ aContext selector == #during: ] ]