# Project Servo Controller
## Conversions
```js
// ton in ms bv 1,24852
function convertTonToAngle(ton) {
	const tsc = 0.00196 // ms
	const noffset = 637
	npos = (ton/tsc) - noffset
	angle = -90+((180/255)*npos)
	console.log("npos", ton, npos.toFixed(6))
	console.log("Angle ",ton, angle.toFixed(6))
}

convertTonToAngle(1.24852)	
convertTonToAngle(1.41512)

function convertVectorToAngle(vector) {
	npos = parseInt(vector, 2);
	angle = -90+((180/255)*npos)
	console.log("npos", vector, npos.toFixed(6))
	console.log("Angle ", vector, angle.toFixed(6))
}

convertVectorToAngle("00000000")
convertVectorToAngle("10000000")
convertVectorToAngle("11111111")

function calculateTon(npos) {
	const noffset = 128;
	const Tsc = 3.937; // in ns
	Ton = (noffset + npos ) * Tsc
	console.log("Ton", npos, Ton)
}

calculateTon(0)
calculateTon(255)
```

## ASM
`Data ASM(bus_reader)`
```mermaid
flowchart TD
	T0["Initial state"]
	D0{{Set==1}}
	T1["Address=AddressDataBus\nDone=0"]
	D1{{"Set==1 and (Address==Me or Address==FF)"}}
	T2["Data=AddressDataBus"]
	T3["Done=1"]

	T0-->D0
	D0--1-->T1
	D0--0-->T0
	T1-->D1
	D1--1-->T2
	D1--0-->T0
	T2-->T3
	T3-->T0
```
- Met asynchrone reset 


`PWM Generator ASM(pwm_generator)`
```mermaid
flowchart TD
	T0["Counter=0\nData=Data_in"]
	T1["Counter=Counter+1"]
	D0{{"Counter < Data"}}
	D1{{"Counter < 10200"}}
	O0("Q=1")
	O1("Q=0")

	T0-->T1
	T1-->D0
	D0--0-->O0
	D0--1-->O1
	O0-->D1
	O1-->D1
	D1--0-->T1
	D1--0-->T0
```