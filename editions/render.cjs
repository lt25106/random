// Use each template system's own compiler. Input is a local, filled-in template.
const fs = require('node:fs')
const [engine, filename] = process.argv.slice(2)
const source = fs.readFileSync(filename, 'utf8')
const renderers = {
  ejs: () => require('ejs').render(source),
  stylus: () => require('stylus')(source).render(),
  pug: () => require('pug').render(source),
  twig: () => require('twig').twig({ data: source }).render({}),
  liquid: () => new (require('liquidjs').Liquid)().parseAndRender(source),
  sass: () => require('sass').compileString(source).css,
  less: async () => (await require('less').render(source)).css
}
Promise.resolve(renderers[engine]()).then(console.log)
