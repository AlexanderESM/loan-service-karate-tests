function fn() {
  var env = karate.env || 'local';
  karate.log('karate.env =', env);

  var config = {
    baseUrl: karate.properties['baseUrl'] || java.lang.System.getenv('BASE_URL') || 'http://localhost:8080',
    managerUsername: 'manager',
    managerPassword: 'manager123',
    adminUsername: 'admin',
    adminPassword: 'admin123'
  };

  var uuid = java.util.UUID.randomUUID().toString().substring(0, 8);
  config.clientUsername = 'client_' + uuid;
  config.clientPassword = 'pass_' + uuid;

  karate.configure('connectTimeout', 10000);
  karate.configure('readTimeout', 15000);

  return config;
}
