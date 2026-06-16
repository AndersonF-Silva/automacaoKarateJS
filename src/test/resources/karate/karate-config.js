function fn() {
  karate.log('karate-config.js is being executed!'); // Added debug print statement

  var config = {
    baseUrl: 'https://soulsoundhifi.com.br/'
  };

  var browserType = java.lang.System.getProperty('karate.browser', 'chrome'); // Default to 'chrome'
  var headless = java.lang.Boolean.parseBoolean(java.lang.System.getProperty('karate.headless', 'true')); // Default to 'true'

  config.driver = {
    type: browserType,
    headless: headless
  };

  function fn() {
    var config = {};
    config.driverConfig = { type: 'chrome', video: true };
    return config;
  }

  return config;
}