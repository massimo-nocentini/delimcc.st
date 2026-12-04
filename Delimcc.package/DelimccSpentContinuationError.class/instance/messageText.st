accessing
messageText

	^ messageText ifNil: [ 'This continuation has run with valueOnce: and cannot run again' ]