*Delimcc
callcc
	"Evaluate me with k, the rest of the computation up to the nearest #reset, and answer what I answer.

The rest is copied when I am called, and I run on the original stack, in the continuation of callcc: the non-local returns and the exception handlers around me keep working, and a #shift inside me captures the code that follows me, as it does with Scheme48's

```
  (define cwcc
    (lambda (p)
      (shift k (k (p (lambda (x)
                       (shift k1 (k x))))))))
```

While I run, k value: x makes callcc answer x at once. Once callcc has answered, k value: x drops the computation up to its nearest #reset and runs a copy of the rest with x instead, so invoking k again re-runs the code that follows callcc.
The first invocation fixes the copy with DelimccSliceCopier, so that the non-local returns and the exception handlers of the code that follows callcc work in each invocation too; when I am called inside an exception handler, I fix it at once, so that each invocation handles the exception as it was then, even after the handler has passed it. The invocations share the temp vectors of the original contexts, as Scheme shares the variables, so that the classic loop

```
  [ | m kc | m := [ :k | kc := k. 0 ] callcc. m < 3 ifTrue: [ kc value: m + 1 ]. m ] reset
```

sees kc in each of them. A temporary that no block captures is copied with its context, as with #shift.
Each call copies the contexts down to the #reset, so it costs as much as their number.
With no #reset around me, I delimit myself, and k can only escape from me.
"

	| resetPrompt mask delimiter k |
	resetPrompt := DelimccPrompt reset.
	mask := self
		        primitiveCallCCClassify: self
		        prompt: resetPrompt
		        delimitMethod: #delimit:.
	mask ifNotNil: [
		(mask bitAnd: 4) ~= 0 ifTrue: [
			^ (mask bitAnd: 1) ~= 0
				  ifTrue: [ self value: nil ]
				  ifFalse: [ [ self value: nil ] reset ] ].
		(mask bitAnd: 8) ~= 0 ifTrue: [
			^ (mask bitAnd: 1) ~= 0
				  ifTrue: [ self value: [ :x | ^ x ] ]
				  ifFalse: [ [ self callccEscape ] reset ] ].
		(mask bitAnd: 1) = 0 ifTrue: [ ^ [ self callcc ] reset ].
		(mask bitAnd: 18) = 16 ifTrue: [
			| pair home |
			pair := Array new: 2.
			(self
				 primitiveCaptureCallCCRawSlicePrompt: resetPrompt
				 delimitMethod: #delimit:
				 into: pair) ifNotNil: [
				home := thisContext.
				^ self value: [ :x |
					  (home isDead not and: [ thisContext hasSender: home ])
						  ifTrue: [ ^ x ]
						  ifFalse: [
							  self
								  primitiveReenterCallCCRawSliceOops: (pair at: 1)
								  meta: (pair at: 2)
								  prompt: resetPrompt
								  delimitMethod: #delimit:
								  value: x.
							  [ :k1 |
							  (DelimccRawSliceTemplate pair: pair)
								  asPartialContinuationFor: resetPrompt
								  value: x ] shift ] ] ] ] ].

	delimiter := (resetPrompt delimiterFrom: thisContext sender)
		             ifNil: [ ^ [ self callcc ] reset ].

	k := PartialContinuation new
		     prompt: resetPrompt
		     copying: thisContext sender
		     upTo: delimiter sender.

	^ self value: [ :x |
		  (thisContext hasSender: thisContext home)
			  ifTrue: [ ^ x ]
			  ifFalse: [ [ :k1 | k value: x ] shift ] ]
