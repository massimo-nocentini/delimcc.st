I am never signalled: I am the exception class of the `on:do:` frame in which `DelimitedDynamicVariableRef>>#during:` evaluates its block.

Primitive 197, `Context>>#findNextHandlerOrSignalingContext`, walks the frames of the stack natively from `on:do:` frame to `on:do:` frame, without making a context of every frame as a walk of the senders does. So `DelimitedDynamicVariable>>#bindingIfNone:` looks only at the senders of the handler frames: `dref` is 2 to 8 times as fast as with the walk of the senders, from 10 to 1000 frames below its binding (`scripts/bench.st`, D1 and D2).

The prompts have no such frame: one in every `#delimit:` costs each `reset`, and each copy of a continuation, more than the faster search of the delimiter saves, except for deep captures.

The exceptions that the block signals pass through my frame as through any handler of another class, and my handler block, which only passes, never runs.