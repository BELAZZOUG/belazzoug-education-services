# Mobile app scaffold (Expo)

The mobile app is planned as a separate Expo client consuming the same backend/API.
Create it after the web MVP stabilizes:

```bash
npx create-expo-app@latest mobile
```

Recommended screens:
- Home / service categories
- Service details
- Submit request
- Request tracking (reference + OTP)
- Contact / WhatsApp

Use the same Supabase project, but never ship a service-role key in the app.
