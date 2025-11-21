.assembly Badapple {}
.assembly extern mscorlib {}

.method static void Main(){
	.entrypoint
	.maxstack 8
	.locals init (
		[0] class BaReader reader,
		[1] uint8[] framebuffer,
		[2] uint8 current_color,
		[3] int32 framebuffer_index,
		[4] int32 framebuffer_length,
		[5] string strbuffer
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


	ldloc.0
	ldfld uint8 BaReader::Width
	ldloc.0
	ldfld uint8 BaReader::Height
	mul
	stloc.s 4
	ldloc.s 4
	newarr uint8
	stloc.1

	ldc.i4.0
	start_loading_frame:

		// load frame

		ldc.i4.0
		stloc.3

		ldloc.0
		call instance uint16 BaReader::GetU16()

	  	start_reading_section:

			
	    	ldloc.0
	    	call instance uint8 BaReader::GetByte()
	    	stloc.2

	    	ldloc.0
	    	call instance uint16 BaReader::GetU16()

			
			start_processing_section:

				ldloc.1
				ldloc.3
				ldloc.2
				stelem.i1

				ldloc.3
				ldc.i4.1
				add
				stloc.3

				ldc.i4.1
				sub
				dup
				ldc.i4.0
			bgt start_processing_section
			pop


			ldc.i4.1
			sub
			dup
			ldc.i4.0
		bgt start_reading_section
		pop

		// render frame

		ldc.i4.0
		stloc.3
		ldstr ""
		stloc.s 5
		start_rendering_frame:

			ldloc.3
			ldloc.0
			ldfld uint8 BaReader::Width
			rem
			ldc.i4.1
			ceq
			brfalse srf_cont 

			ldloc.s 5
			ldstr "\n"
			call string [mscorlib]System.String::Concat(string, string)
			stloc.s 5
			
			srf_cont:
			ldloc.s 5
			ldloc.1
			ldloc.3
			ldelem.i1
			ldc.i4.0
			beq white_pixel

			ldstr " "
			br print_char
			
			white_pixel:
			ldstr bytearray(88 25)
			
			print_char:
			call string [mscorlib]System.String::Concat(string, string)
			stloc.s 5
			
			ldc.i4.1
			ldloc.3
			add
			stloc.3

			ldloc.3
			ldloc.s 4
		blt start_rendering_frame
	
	    ldc.i4.1
	    add
	    dup
	    ldloc.0
		ldfld uint32 BaReader::Frames

		ldloc.s 5
		call void [mscorlib]System.Console::Write(string)

		//ldc.i4.s 10
		//call void [mscorlib]System.Threading.Thread::Sleep(int32)
		
	blt start_loading_frame
	pop

	
	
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
