import {
    BedrockRuntimeClient,
    ConverseCommand,
} from "@aws-sdk/client-bedrock-runtime";

import config from "../../config/config.js";

import {
    buildSystemPrompt,
} from "./prompt.service.js";

import ApiError from "../../utils/ApiError.js";
import axios from "axios";

const client = new BedrockRuntimeClient({
    region: config.llm.region,
});

const generateGeminiAnswer = async (prompt) => {
    const { apiKey, model } = config.llm.gemini;

    if (!apiKey) {
        throw new ApiError(500, "GEMINI_API_KEY_MISSING");
    }

    let response;
    try {
        response = await axios.post(
            `https://generativelanguage.googleapis.com/v1beta/models/${model}:generateContent`,
            {
                systemInstruction: {
                    parts: [{ text: buildSystemPrompt() }],
                },
                contents: [
                    {
                        role: "user",
                        parts: [{ text: prompt.trim() }],
                    },
                ],
                generationConfig: {
                    maxOutputTokens: config.llm.maxTokens,
                    temperature: config.llm.temperature,
                },
            },
            {
                headers: { "x-goog-api-key": apiKey },
                timeout: 60000,
            }
        );
    } catch (error) {
        console.error(
            "GEMINI ERROR:",
            error.response?.data?.error?.message ||
                error.message
        );
        throw new ApiError(502, "LLM_REQUEST_FAILED");
    }

    const answer = response.data?.candidates?.[0]?.content?.parts
        ?.map((part) => part?.text || "")
        .join("")
        .trim();

    if (!answer) {
        throw new ApiError(502, "EMPTY_LLM_RESPONSE");
    }

    return answer;
};

export const generateAnswer = async (
    prompt
) => {
    if (
        typeof prompt !== "string" ||
        !prompt.trim()
    ) {
        throw new ApiError(
            400,
            "PROMPT_REQUIRED"
        );
    }

    if (config.llm.provider === "gemini") {
        return generateGeminiAnswer(prompt);
    }

    const command = new ConverseCommand({
        modelId: config.llm.modelId,

        system: [
            {
                text: buildSystemPrompt(),
            },
        ],

        messages: [
            {
                role: "user",
                content: [
                    {
                        text: prompt.trim(),
                    },
                ],
            },
        ],

        inferenceConfig: {
            maxTokens: config.llm.maxTokens,
            temperature: config.llm.temperature,
        },
    });

    const response =
        await client.send(command);

    const answer =
        response?.output?.message?.content
            ?.map(
                (item) =>
                    item?.text || ""
            )
            .join("")
            .trim();

    if (!answer) {
        throw new ApiError(
            502,
            "EMPTY_LLM_RESPONSE"
        );
    }

    return answer;
};