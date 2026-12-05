// Keystone QA: the Swift package's tests. (Simulator and device behaviour is covered by the apps that use it.)
export default {
  name: 'Keystone',
  suites: {
    unit: { type: 'cmd', cmd: 'swift', args: ['test'], lease: 'build', description: 'swift test', tags: ['regression'] },
  },
  release: { requireGreen: ['unit'] },
};
