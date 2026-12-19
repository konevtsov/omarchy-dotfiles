const vscode = require('vscode');

exports.activate = context => {
  context.subscriptions.push(vscode.commands.registerCommand('local.toggleDotfiles', async () => {
    const files = vscode.workspace.getConfiguration('files');
    const rules = { ...files.inspect('exclude').globalValue };
    const pattern = '**/.*';
    if (rules[pattern] === true) {
      delete rules[pattern];
    } else {
      rules[pattern] = true;
    }
    await files.update('exclude', rules, vscode.ConfigurationTarget.Global);
  }));
};
