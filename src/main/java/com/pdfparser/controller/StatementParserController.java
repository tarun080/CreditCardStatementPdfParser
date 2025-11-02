package com.pdfparser.controller;

import com.pdfparser.model.StatementData;
import com.pdfparser.service.StatementParserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import java.io.InputStream;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.io.IOException;

@Controller
public class StatementParserController {
    
    @Autowired
    private StatementParserService parserService;
    
    @GetMapping("/")
    public String index() {
        return "index";
    }

    // Add this method to StatementParserController.java
    @PostMapping("/debug-text")
    public String debugText(@RequestParam("file") MultipartFile file,
                            @RequestParam("password") String password,
                            Model model) {

        if (file.isEmpty() || password == null || password.isEmpty()) {
            model.addAttribute("error", "File and password are required.");
            return "index";
        }

        try (InputStream in = file.getInputStream()) {
            // Use your service's text extraction method
            // You'll need to make the 'extractTextFromPdf' method 'public'
            // in StatementParserService to call it here.

            // --- TEMPORARY WORKAROUND ---
            // Or just copy the text extraction logic here for a quick test
            byte[] pdfBytes = file.getInputStream().readAllBytes();
            String extractedText = "";
            try (org.apache.pdfbox.pdmodel.PDDocument document =
                         org.apache.pdfbox.Loader.loadPDF(pdfBytes, password)) {
                org.apache.pdfbox.text.PDFTextStripper stripper = new org.apache.pdfbox.text.PDFTextStripper();
                extractedText = stripper.getText(document);
            }
            // --- END WORKAROUND ---

            model.addAttribute("debugText", extractedText);
            return "debug"; // You'll need to create a simple 'debug.jsp' file

        } catch (Exception e) {
            model.addAttribute("error", "Error extracting text: " + e.getMessage());
            return "index";
        }
    }
    
    @PostMapping("/upload")
    public String uploadFile(
            @RequestParam("file") MultipartFile file,
            @RequestParam(value = "password", required = false) String password,
            Model model,
            RedirectAttributes redirectAttributes) {
        
        if (file.isEmpty()) {
            redirectAttributes.addFlashAttribute("error", "Please select a PDF file to upload.");
            return "redirect:/";
        }
        
        if (!file.getContentType().equals("application/pdf")) {
            redirectAttributes.addFlashAttribute("error", "Please upload a PDF file.");
            return "redirect:/";
        }
        
        if (password == null || password.trim().isEmpty()) {
            redirectAttributes.addFlashAttribute("error", 
                "PDF password is required. Most credit card statement PDFs are password-protected. Please enter the password.");
            return "redirect:/";
        }
        
        try {
            StatementData statementData = parserService.parseStatement(file.getInputStream(), password);
            model.addAttribute("statementData", statementData);
            model.addAttribute("fileName", file.getOriginalFilename());
            return "result";
        } catch (IOException e) {
            String errorMsg = e.getMessage();
            if (errorMsg != null && errorMsg.contains("password")) {
                redirectAttributes.addFlashAttribute("error", 
                    "Incorrect PDF password. Please enter the correct password to unlock the PDF.");
            } else {
                redirectAttributes.addFlashAttribute("error", 
                    "Error parsing PDF: " + errorMsg);
            }
            return "redirect:/";
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", 
                "Unexpected error: " + e.getMessage());
            return "redirect:/";
        }
    }
}

