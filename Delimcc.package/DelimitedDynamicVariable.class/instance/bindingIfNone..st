private
bindingIfNone: aBlock
	"Answer my innermost binding on the call stack, or the value of aBlock when there is none. No exception is signalled: no exception handler can answer in my place, and nil is a value like any other.
DelimitedDynamicVariableRef>>#during: evaluates its block in an on:do: of DelimccFrameMarker, so the handler frames are searched natively (Context>>#findNextHandlerOrSignalingContext, primitive 197), looking only at their senders; a binding without that frame (made before #during: had it) is found by the walk of the senders, after a search that found none. The selector of #during: is compared, not its method, so a continuation captured before it was recompiled keeps its bindings."

	| handler context |
	handler := thisContext findNextHandlerOrSignalingContext.
	[ handler isNil ] whileFalse: [
		| caller |
		caller := handler sender.
		caller
			ifNil: [ handler := nil ]
			ifNotNil: [
				(self isBinding: caller) ifTrue: [ ^ caller receiver ].
				handler := caller findNextHandlerOrSignalingContext ] ].
	context := thisContext.
	[ context isNil ] whileFalse: [
		(self isBinding: context) ifTrue: [ ^ context receiver ].
		context := context sender ].
	^ aBlock value