# Recipe books in queued renders

Ferruccio adds animals and plants by species, with no book. Slayer asks
manufactory's registry for the species named in the frozen scene and builds
it in its executable. Azazel fingerprints the executable, and Slayer
records the registry's book digest in the render identity.

When declaring files for Azazel, a recipe that names no book declares
none. Continue fingerprinting books of a recipe's own, composition files,
imports and referenced sets. This applies to queued Preview and Render
fully, which share the same input declaration.
