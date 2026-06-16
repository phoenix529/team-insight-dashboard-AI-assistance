import { useState } from "react";
import axios from "axios";

import { useAuth } from "../auth/useAuth";
import styles from "./LoginPage.module.scss";

export default function LoginPage() {
  const { login } = useAuth();
  const [email, setEmail] = useState("manager@example.com");
  const [password, setPassword] = useState("");
  const [error, setError] = useState<string | null>(null);
  const [submitting, setSubmitting] = useState(false);

  const handleSubmit = async (event: React.FormEvent) => {
    event.preventDefault();
    setError(null);
    setSubmitting(true);

    try {
      await login(email, password);
    } catch (err) {
      const status = axios.isAxiosError(err) ? err.response?.status : undefined;

      if (axios.isAxiosError(err) && status === 422) {
        const messages = err.response?.data?.errors ?? {};
        const first = Object.values(messages)[0];
        setError(
          Array.isArray(first) ? String(first[0]) : "Invalid credentials.",
        );
      } else if (status === 429) {
        setError("Too many sign-in attempts. Please wait a moment and try again.");
      } else if (axios.isAxiosError(err) && status !== undefined && status >= 500) {
        const serverMessage = err.response?.data?.message;
        setError(
          typeof serverMessage === "string" && serverMessage !== ""
            ? serverMessage
            : "The sign-in service ran into an error. Please try again.",
        );
      } else {
        setError("Unable to sign in. Please try again.");
      }
    } finally {
      setSubmitting(false);
    }
  };

  return (
    <div className={styles.screen}>
      <form className={styles.card} onSubmit={handleSubmit}>
        <h1 className={styles.title}>Team Insights Dashboard</h1>
        <p className={styles.subtitle}>Sign in to your manager account</p>

        {error ? (
          <p className={styles.error} role="alert">
            {error}
          </p>
        ) : null}

        <label className={styles.field}>
          <span className={styles.label}>Email</span>
          <input
            className={styles.input}
            type="email"
            autoComplete="email"
            required
            value={email}
            onChange={(event) => setEmail(event.target.value)}
          />
        </label>

        <label className={styles.field}>
          <span className={styles.label}>Password</span>
          <input
            className={styles.input}
            type="password"
            autoComplete="current-password"
            required
            value={password}
            onChange={(event) => setPassword(event.target.value)}
          />
        </label>

        <button className={styles.submit} type="submit" disabled={submitting}>
          {submitting ? "Signing in…" : "Sign in"}
        </button>

        <p className={styles.hint}>Demo: manager@example.com / password</p>
      </form>
    </div>
  );
}
