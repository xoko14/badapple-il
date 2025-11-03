.assembly Badapple {}
.assembly extern mscorlib {}

.method static void Main(){
	.entrypoint
	.maxstack 3
	.locals init (
		[0] class BaReader reader
	)

	ldstr "Loading file..."
	call void [mscorlib]System.Console::WriteLine(string)

	ldstr "badapple.ba"
	call uint8[] [mscorlib]System.IO.File::ReadAllBytes(string)
	newobj instance void BaReader::.ctor(uint8[])
	stloc.0

	ldloc.0
	ldflda uint32 BaReader::Frames
	call instance string [mscorlib]System.UInt32::ToString()
	call void [mscorlib]System.Console::WriteLine(string)
	
	ret
}

.class BaReader{
	.field public uint8 Height
	.field public uint8 Width
	.field public uint8 Framerate
	.field public uint32 Frames

	.field private uint8[] _bytes
	.field private int32 _index

	.method public specialname rtspecialname instance void .ctor(uint8[]) cil managed{
		.maxstack 2

		ldarg.0
		call instance void [mscorlib]System.Object::.ctor()

		ldarg.0
		ldarg.1
		stfld uint8[] BaReader::_bytes

		ldarg.0
		ldc.i4.0
		stfld int32 BaReader::_index

		ldarg.0
		ldarg.0
		call instance uint8 BaReader::GetByte()
		stfld uint8 BaReader::Height

		ldarg.0
		ldarg.0
		call instance uint8 BaReader::GetByte()
		stfld uint8 BaReader::Width
		
		ldarg.0
		ldarg.0
		call instance uint8 BaReader::GetByte()
		stfld uint8 BaReader::Framerate
		
		ldarg.0
		ldarg.0
		call instance uint32 BaReader::GetU32()
		stfld uint32 BaReader::Frames
		
		ret
	}

	.method public uint8 GetByte() cil managed{
		.maxstack 3
		.locals init (
			[0] uint8[] bytes,
			[1] uint32 index
		)
		ldarg.0
		ldfld uint8[] BaReader::_bytes
		stloc.0
		
		ldarg.0
		ldfld int32 BaReader::_index
		stloc.1
		
		ldloc.0
		ldloc.1
		ldelem.u1
		ldloc.1
		ldc.i4.1
		add
		stloc.1
		ldarg.0
		ldloc.1
		stfld int32 BaReader::_index
		ret
	}

	.method public uint16 GetU16() cil managed {
		.maxstack 4
		.locals init (
			[0] uint8[] bytes,
			[1] uint32 index
		)
		ldarg.0
		ldfld uint8[] BaReader::_bytes
		stloc.0

		ldarg.0
		ldfld int32 BaReader::_index
		stloc.1

		ldloc.0
		ldloc.1
		ldelem.u1

		ldloc.0
		ldloc.1
		ldc.i4.1
		add
		ldelem.u1
		ldc.i4.8
		shl

		xor
		
		ldloc.1
		ldc.i4.2
		add
		stloc.1
		ldarg.0
		ldloc.1
		stfld int32 BaReader::_index
		ret
	}

	.method public uint32 GetU32() cil managed {
		.maxstack 4
		.locals init (
			[0] uint8[] bytes,
			[1] uint32 index
		)
		ldarg.0
		ldfld uint8[] BaReader::_bytes
		stloc.0
		
		ldarg.0
		ldfld int32 BaReader::_index
		stloc.1

		ldloc.0
		ldloc.1
		ldelem.u1

		ldloc.0
		ldloc.1
		ldc.i4.1
		add
		ldelem.u1
		ldc.i4.8
		shl

		xor

		ldloc.0
		ldloc.1
		ldc.i4.2
		add
		ldelem.u1
		ldc.i4.s 16
		shl

		xor

		ldloc.0
		ldloc.1
		ldc.i4.3
		add
		ldelem.u1
		ldc.i4.s 24
		shl

		xor
		conv.u4

		ldloc.1
		ldc.i4.4
		add
		stloc.1
		ldarg.0
		ldloc.1
		stfld int32 BaReader::_index
		ret
		
	}
}
