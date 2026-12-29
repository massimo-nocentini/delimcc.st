private
uint32From: aByteArray at: oneBasedIndex

	^ (aByteArray at: oneBasedIndex)
	  + ((aByteArray at: oneBasedIndex + 1) bitShift: 8)
	  + ((aByteArray at: oneBasedIndex + 2) bitShift: 16)
	  + ((aByteArray at: oneBasedIndex + 3) bitShift: 24)
