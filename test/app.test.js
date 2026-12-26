const getMessage = require('../src/app');

test('should return CartForge welcome message', () => {
    expect(getMessage()).toBe('Welcome to CartForge Application!');
});
