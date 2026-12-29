private
decodedTemplate

	^ cachedTemplate ifNil: [
		  cachedTemplate := DelimccSliceTemplate
			                    frames: self decodeFrames
			                    objects: #(  )
			                    patches: #(  ) ]
