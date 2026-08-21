package org.example.simpledictionary.service;

import org.springframework.stereotype.Service;
import java.util.HashMap;
import java.util.Map;

@Service
public class DictionaryServiceImpl implements DictionaryService {

    private final Map<String, String> data = new HashMap<>();

    public DictionaryServiceImpl() {
        data.put("hello", "xin chào");
        data.put("world", "thế giới");
        data.put("book", "quyển sách");
        data.put("computer", "máy tính");
        data.put("spring", "mùa xuân / (trong lập trình: framework Spring)");
    }

    @Override
    public String lookup(String word) {
        if (word == null) return null;
        return data.get(word.trim().toLowerCase());
    }
}