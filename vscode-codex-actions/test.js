const v = require('vscode')
const assert = require('node:assert/strict')
const {join} = require('node:path')
const {tmpdir} = require('node:os')
const fs = require('node:fs/promises')
const test = async () => {
  await v.extensions.getExtension('local.codex-actions').activate()
  const {run,models} = require('./extension')
  const dir = await fs.mkdtemp(join(tmpdir(),'codex-fixture-'))
  const file = join(dir,'example.py')
  const content = '# private\nx = 1\ny = 2\nx = 1\n'
  await fs.writeFile(file,content)
  const doc = await v.workspace.openTextDocument(file)
  const exec = v.commands.executeCommand
  const range = new v.Selection(1,0,2,5)
  const model = models()[0]
  assert(model)
  const ctx = {doc,range,version:doc.version}
  const preview = async () => {
    const editor = await v.window.showTextDocument(doc)
    editor.selection = range
    const result = await exec('vscode.executeCodeActionProvider',doc.uri,range,'quickfix')
    assert(!result.some(i=>i.title.startsWith('Codex:')))
    await run(ctx,{task:'change x',model}, async (prompt,token,chosen)=>{
      assert.equal(chosen,model)
      assert(!prompt.includes('private'))
      assert.equal(JSON.parse(prompt.split('\n').pop()).content,'x = 1\ny = 2')
      return {edits:[{before:'x = 1',after:'x = 3'}]}
    })
    await new Promise(resolve=>setTimeout(resolve,350))
    assert.equal(v.window.activeTextEditor.document.uri.scheme,'codex-proposal')
    assert.equal(v.window.activeTextEditor.document.getText(),content.replace('1','3'))
    assert.equal(doc.getText(),content)
  }
  await preview()
  await exec('localCodex.reject')
  assert.equal(doc.getText(),content)
  await preview()
  await exec('localCodex.accept')
  assert.equal(doc.getText(),content.replace('1','3'))
  await assert.rejects(run(ctx,{task:'stale',model}),/изменился/)
  await doc.save()
  await fs.unlink(file)
  await fs.rmdir(dir)
  console.log('PASS selection privacy, no Quick Fix, model, diff, discard, apply, stale')
}
exports.run = async () => {
  const log = process.env.CODEX_ACTIONS_TEST_LOG
  try { await test(); if(log) await fs.writeFile(log,'PASS') }
  catch(e) { if(log) await fs.writeFile(log,e.stack); throw e }
}
