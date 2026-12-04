controlling
during: aBlock
	"Evaluate aBlock with me as the binding of my dynVar: this context is what DelimitedDynamicVariable>>#bindingIfNone: looks for. aBlock runs in an on:do: of DelimccFrameMarker, which nothing signals, so that the search goes natively from handler frame to handler frame (DelimccFrameMarker)."

	^ aBlock on: DelimccFrameMarker do: [ :marker | marker pass ]