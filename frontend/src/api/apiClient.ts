import axios from "axios";

export const TOKEN_STORAGE_KEY = "tid-auth-token";

export const apiClient = axios.create({
  // Defaults to the dev-server proxy path. VITE_API_BASE_URL overrides it
  // with an absolute origin in a split deployment.
  baseURL: import.meta.env.VITE_API_BASE_URL ?? "/api/v1",
  headers: { Accept: "application/json" },
});

apiClient.interceptors.request.use((config) => {
  const token = window.localStorage.getItem(TOKEN_STORAGE_KEY);
  if (token) {
    config.headers.Authorization = `Bearer ${token}`;
  }
  return config;
});

// On 401 drop the token and broadcast so AuthContext can log the user out.
apiClient.interceptors.response.use(
  (response) => response,
  (error) => {
    if (error.response?.status === 401) {
      window.localStorage.removeItem(TOKEN_STORAGE_KEY);
      window.dispatchEvent(new Event("auth:unauthorized"));
    }
    return Promise.reject(error);
  },
);
