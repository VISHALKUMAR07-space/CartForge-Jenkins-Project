const getMessage = require('./app');

test('should return CartForge welcome message', () => {
    expect(getMessage()).toBe('Welcome to CartForge Application!');
});
