import { $fetch } from 'ofetch' 

export function getBackendBaseURL() {
  const config = useRuntimeConfig()
  
  // 1. Server-Side Fetch (SSR inside Docker): Use internal service name from config.
  if (import.meta.server && config.public.apiBaseUrl) {
    return config.public.apiBaseUrl as string
  }
  
  // 2. Client-Side Fetch (Browser): Use localhost to reach the host-mapped port.
  const env = (config.public.apiEnvironment || 'dev').toLowerCase()
  const base = env === 'prod' && config.public.apiBaseUrlProd
    ? (config.public.apiBaseUrlProd as string)
    : (config.public.apiBaseUrlDev as string)
    
  // Clean up any trailing slash
  return base.replace(/\/?$/, '')
}

function joinUrl(base: string, path: string) {
  const b = base.replace(/\/+$/, '')
  const p = path.replace(/^\/+/, '')
  // Ensure we join the base URL (e.g., http://backend:8080) with the path (/artists).
  return `${b}${path.startsWith('/') ? '' : '/'}${path}`
}

export async function proxyBackend<T>(path: string, init?: RequestInit) : Promise<T> {
  const base = getBackendBaseURL()
  const url = joinUrl(base, path)
  
  const res = await $fetch<T>(url, init as any) as any
  return res
}