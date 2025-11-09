Feedly = require('feedly');

#// Configure with your client ID and secret (if using OAuth flow)
#// or directly with your API token for simpler use cases.
f = new Feedly({
    #// For simpler use with a generated API token:
    #accessToken: 'YOUR_FEEDLY_API_TOKEN'
    #// Or for OAuth flow:
    client_id: 'MY_CLIENT_ID'
    client_secret: 'MY_CLIENT_SECRET'
    port: 8080
})

#// Example: Get user subscriptions
f.subscriptions (error, subscriptions)->
    if (error)
        console.error('Error fetching subscriptions:', error);
    else
        console.log('Feedly Subscriptions:', subscriptions);

#// Example using promises (if no callback is provided)
f.profile()
    .then (profile) =>
        console.log('Feedly Profile:', profile);
    .catch (error) =>
        console.error('Error fetching profile:', error);

