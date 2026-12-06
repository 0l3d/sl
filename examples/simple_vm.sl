use("file","types", "list", "io", "errors", "bytes")

def create_opcode -> opcode_int then 
	return types.int_to_char($opcode_int)
end

def print_register -> register then 
	types.char_to_int($register) |> io.print
end

var OPCODE_MOVA = create_opcode(01)
var OPCODE_ADDWA = create_opcode(02)
var OPCODE_INA = create_opcode(03)
var OPCODE_SUBWA = create_opcode(04)
var OPCODE_DEA = create_opcode(05)
var OPCODE_LDA = create_opcode(06)
var OPCODE_STA = create_opcode(07)

var MEMORY = List.new(30000)

# PROGRAM
var our_program = 
List.new() List.push(
		$our_program,      # OUR PROGRAM
		$OPCODE_MOVA, 120, # A = 120
		$OPCODE_ADDWA, 1,  # ADD with A = 120 + 1
		$OPCODE_INA,	   # INC A = A++ = 122
		$OPCODE_SUBWA, 5,  # SUB with A = 122 - 5
		$OPCODE_DEA,       # DEC A = A--
 		$OPCODE_STA, 10,   # STORE A.
		$OPCODE_LDA, 10    # LOAD A.
		)

var register_a = 0

while List.iter($our_program) then
	var byte = List.next($our_program)
	if $byte equ $OPCODE_MOVA then
		var value = List.next($our_program)
		$register_a = types.int_to_char($value)
	elif $byte equ $OPCODE_ADDWA then
		var value = List.next($our_program)
		var temp = $value + types.char_to_int($register_a)
		if $temp > 128 or $temp < -128 then 
			io.print("VM: Overflow")
			break
		end
		$register_a = types.int_to_char($temp)
	elif $byte equ $OPCODE_INA then
		$register_a = types.char_to_int($register_a) + 1
	elif $byte equ $OPCODE_DEA then
		$register_a = types.char_to_int($register_a) - 1
	elif $byte equ $OPCODE_SUBWA then
		var value = List.next($our_program)
		var temp = types.char_to_int($register_a) - $value
		if $temp > 128 or $temp < -128 then 
			io.print("VM: Overflow")
			break
		end
		$register_a = types.int_to_char($temp)
	elif $byte equ $OPCODE_STA then
		var value = List.next($our_program)
		List.set($MEMORY, $value, $register_a)
	elif $byte equ $OPCODE_LDA then
		var value = List.next($our_program)
		$register_a = List.get($MEMORY, $value)
	end
end

print_register($register_a)
