package com.javaweb.model;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Model phản hồi thông minh từ AI Copilot hỗ trợ Stepper UI & Deep-linking
 * Action Cards
 */
public class AICopilotResponse implements Serializable {
    private static final long serialVersionUID = 1L;

    private String reply;
    private String intent;
    private String actionType = "NONE";
    private String actionUrl;
    private String actionLabel;
    private List<String> suggestions = new ArrayList<>();
    private List<String> steps = new ArrayList<>();
    private List<AICopilotActionCard> actionCards = new ArrayList<>();
    private Map<String, Object> metadata = new HashMap<>();

    public AICopilotResponse() {
    }

    public AICopilotResponse(String reply) {
        this.reply = reply;
    }

    public String getActionType() {
        return actionType;
    }

    public void setActionType(String actionType) {
        this.actionType = actionType;
    }

    public String getReply() {
        return reply;
    }

    public void setReply(String reply) {
        this.reply = reply;
    }

    public String getIntent() {
        return intent;
    }

    public void setIntent(String intent) {
        this.intent = intent;
    }

    public String getActionUrl() {
        return actionUrl;
    }

    public void setActionUrl(String actionUrl) {
        this.actionUrl = actionUrl;
    }

    public String getActionLabel() {
        return actionLabel;
    }

    public void setActionLabel(String actionLabel) {
        this.actionLabel = actionLabel;
    }

    public List<String> getSuggestions() {
        return suggestions;
    }

    public void setSuggestions(List<String> suggestions) {
        this.suggestions = suggestions != null ? suggestions : new ArrayList<>();
    }

    public List<String> getSteps() {
        return steps;
    }

    public void setSteps(List<String> steps) {
        this.steps = steps != null ? steps : new ArrayList<>();
    }

    public List<AICopilotActionCard> getActionCards() {
        return actionCards;
    }

    public void setActionCards(List<AICopilotActionCard> actionCards) {
        this.actionCards = actionCards != null ? actionCards : new ArrayList<>();
    }

    public void addActionCard(AICopilotActionCard card) {
        if (card != null) {
            this.actionCards.add(card);
        }
    }

    public Map<String, Object> getMetadata() {
        return metadata;
    }

    public void setMetadata(Map<String, Object> metadata) {
        this.metadata = metadata != null ? metadata : new HashMap<>();
    }
}
