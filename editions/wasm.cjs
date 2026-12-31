// Run the hint exported by the compiled AssemblyScript module.
const bytes = require('node:fs').readFileSync('game.wasm')
const instance = new WebAssembly.Instance(new WebAssembly.Module(bytes), {})
console.log(instance.exports.hint())
