const rawApiBaseUrl = process.env.REACT_APP_API_BASE_URL || 'https://localhost:8443';

export const API_BASE_URL = rawApiBaseUrl.replace(/\/$/, '');

export function apiUrl(path: string): string {
    const normalizedPath = path.startsWith('/') ? path : `/${path}`;
    return `${API_BASE_URL}${normalizedPath}`;
}
