import { useRef, useState } from "react";
import axios from "axios";

import styles from "./AssistantPanel.module.scss";
import { askAssistant } from "../../api/dashboardApi";
import { useAuth } from "../../auth/useAuth";
import { firstNameOf, initialsOf } from "../../auth/userDisplay";
import { logger } from "../../lib/logger";
import type {
  ActivityWeek,
  FleetMember,
  Insight,
  SkillCoverage,
} from "../../types/dashboard";

type ChatRole = "assistant" | "user";

type Message = {
  id: string;
  role: ChatRole;
  content: string;
};

type Props = {
  kpis: Record<string, number>;
  activity: ActivityWeek[];
  fleet: FleetMember[];
  insights: Insight[];
  skills: SkillCoverage[];
};

// Caps on the context payload sent to the LLM.
const HISTORY_LIMIT = 8;
const ACTIVITY_LIMIT = 14;
const FLEET_LIMIT = 12;
const INSIGHTS_LIMIT = 8;
const SKILLS_LIMIT = 12;

const suggestions = [
  "Who has skill gaps?",
  "Show overdue compliance",
  "Top performing agents",
  "Learning trends this month",
];

export default function AssistantPanel({
  kpis,
  activity,
  fleet,
  insights,
  skills,
}: Props) {
  const { user } = useAuth();
  const firstName = firstNameOf(user?.name);
  const initials = initialsOf(user?.name);

  const [messages, setMessages] = useState<Message[]>(() => [
    {
      id: "assistant-initial",
      role: "assistant",
      content: `Hello ${firstName}! Ask anything about team learning and AI performance. I will query the backend assistant for a contextual answer.`,
    },
  ]);
  const [input, setInput] = useState("");
  const [isTyping, setIsTyping] = useState(false);
  const [status, setStatus] = useState<"ready" | "online" | "offline">("ready");
  const [model, setModel] = useState<string | null>(null);

  const chatRef = useRef<HTMLDivElement | null>(null);
  const messageCounterRef = useRef(0);

  const scrollToBottom = () => {
    if (chatRef.current) {
      chatRef.current.scrollTop = chatRef.current.scrollHeight;
    }
  };

  const sendMessage = async (question: string) => {
    const trimmed = question.trim();
    if (!trimmed) {
      return;
    }

    messageCounterRef.current += 1;
    const userMessage: Message = {
      id: `user-${messageCounterRef.current}`,
      role: "user",
      content: trimmed,
    };

    setMessages((prev) => [...prev, userMessage]);
    setInput("");
    setIsTyping(true);
    window.setTimeout(scrollToBottom, 0);

    const history = messages
      .slice(-HISTORY_LIMIT)
      .map((message) => ({
        role: message.role,
        content: message.content,
      }));

    const context = {
      kpis,
      activity: activity.slice(-ACTIVITY_LIMIT),
      fleet: fleet.slice(0, FLEET_LIMIT),
      insights: insights.slice(0, INSIGHTS_LIMIT),
      skills: skills.slice(0, SKILLS_LIMIT),
    };

    try {
      const response = await askAssistant({
        message: trimmed,
        history,
        context,
      });

      messageCounterRef.current += 1;
      const assistantMessage: Message = {
        id: `assistant-${messageCounterRef.current}`,
        role: "assistant",
        content: response.reply,
      };

      setModel(response.model ?? null);
      setStatus("online");
      setMessages((prev) => [...prev, assistantMessage]);
    } catch (error) {
      setStatus("offline");
      logger.error("Assistant chat request failed", error);

      const httpStatus = axios.isAxiosError(error)
        ? error.response?.status
        : undefined;
      const serverMessage = axios.isAxiosError(error)
        ? error.response?.data?.message
        : undefined;

      let content =
        "I could not reach the backend assistant service right now. Please try again in a moment.";
      if (httpStatus === 429) {
        content =
          "The assistant is rate limited right now. Please wait a moment before asking again.";
      } else if (httpStatus !== undefined && httpStatus >= 500) {
        content =
          typeof serverMessage === "string" && serverMessage !== ""
            ? serverMessage
            : "The assistant service ran into an error. Please try again.";
      }

      messageCounterRef.current += 1;
      const fallbackMessage: Message = {
        id: `assistant-${messageCounterRef.current}`,
        role: "assistant",
        content,
      };

      setMessages((prev) => [...prev, fallbackMessage]);
    } finally {
      setIsTyping(false);
      window.setTimeout(scrollToBottom, 0);
    }
  };

  const badge =
    status === "online"
      ? { className: styles.liveBadge, label: "● LIVE" }
      : status === "offline"
        ? { className: styles.offlineBadge, label: "● OFFLINE" }
        : { className: styles.idleBadge, label: "READY" };

  return (
    <section className={styles.widget}>
      <div className={styles.header}>
        <svg className={styles.icon} viewBox="0 0 24 24">
          <path d="M12 2a2 2 0 012 2c0 .74-.4 1.39-1 1.73V7h1a7 7 0 017 7h1a1 1 0 011 1v3a1 1 0 01-1 1h-1a7 7 0 01-7 7H9a7 7 0 01-7-7H1a1 1 0 01-1-1v-3a1 1 0 011-1h1a7 7 0 017-7h1V5.73A2 2 0 0110 4a2 2 0 012-2z" />
          <circle cx="7.5" cy="14.5" r="1.5" />
          <circle cx="16.5" cy="14.5" r="1.5" />
        </svg>
        <h2 className={styles.title}>AI Analytics Assistant</h2>
        <span className={badge.className}>{badge.label}</span>
        <span className={styles.provider}>
          {model ? `Model: ${model}` : "Backend assistant"}
        </span>
      </div>

      <div className={styles.suggestions}>
        {suggestions.map((suggestion) => (
          <button
            key={suggestion}
            type="button"
            className={styles.suggestionBtn}
            onClick={() => {
              void sendMessage(suggestion);
            }}
          >
            {suggestion}
          </button>
        ))}
      </div>

      <div ref={chatRef} className={styles.body}>
        {messages.map((message) => (
          <div
            key={message.id}
            className={`${styles.message} ${message.role === "user" ? styles.userMessage : ""}`}
          >
            <div
              className={`${styles.avatar} ${
                message.role === "user" ? styles.userAvatar : styles.aiAvatar
              }`}
            >
              {message.role === "user" ? initials : "AI"}
            </div>
            <div
              className={`${styles.bubble} ${
                message.role === "user" ? styles.userBubble : styles.aiBubble
              }`}
            >
              {message.content}
            </div>
          </div>
        ))}

        {isTyping ? (
          <div className={styles.message}>
            <div className={`${styles.avatar} ${styles.aiAvatar}`}>AI</div>
            <div className={styles.typing}>
              <span className={styles.typingDot} />
              <span className={styles.typingDot} />
              <span className={styles.typingDot} />
            </div>
          </div>
        ) : null}
      </div>

      <div className={styles.footer}>
        <input
          className={styles.input}
          value={input}
          placeholder="Ask about your team, skills, agents..."
          onChange={(event) => setInput(event.target.value)}
          onKeyDown={(event) => {
            if (event.key === "Enter") {
              void sendMessage(input);
            }
          }}
        />
        <button
          type="button"
          className={styles.sendButton}
          aria-label="Send message"
          onClick={() => {
            void sendMessage(input);
          }}
        >
          <svg className={styles.sendIcon} viewBox="0 0 24 24">
            <line x1="22" y1="2" x2="11" y2="13" />
            <polygon points="22 2 15 22 11 13 2 9 22 2" />
          </svg>
        </button>
      </div>
    </section>
  );
}
