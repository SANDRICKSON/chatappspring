package com.chat.app.models;

import lombok.Data;
import lombok.NoArgsConstructor;

@Data //ეს ანოტაცია ქმნის გეტერს სეტერს და.ა.შ გავს record class მაგრამ განსხვავებით ამის შეცვლა შეიძლება
@NoArgsConstructor//ქმნის ცარიელ კონსტრუქტორს
public class ChatMessage {
    private long id;
    private String sender;
    private String content;
}
