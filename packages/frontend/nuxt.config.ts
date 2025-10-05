// https://nuxt.com/docs/api/configuration/nuxt-config
import tailwindcss from '@tailwindcss/vite'

export default defineNuxtConfig({
  compatibilityDate: '2025-07-15',
  devtools: { enabled: true },
  runtimeConfig: {
    public: {
      apiEnvironment: 'dev',
      // CRITICAL: Read the NUXT_PUBLIC_API_BASE environment variable for server-side fetches.
         apiBaseUrl: process.env.NUXT_PUBLIC_API_BASE || 'http://localhost:8080',
      apiBaseUrlDev: 'http://localhost:8080', // Keep the dev fallback for client-side
      apiBaseUrlProd: 'http://186.201.152.216', // Keep the prod fallback
    },
  },
  vite: {
    plugins: [tailwindcss()],
  },
  css: ['./assets/main.css'],
})
