package com.luv2code.springbootlibrary.controller;

import com.luv2code.springbootlibrary.entity.Payment;
import com.luv2code.springbootlibrary.requestmodels.PaymentInfoRequest;
import com.luv2code.springbootlibrary.service.PaymentService;
import com.luv2code.springbootlibrary.utils.ExtractJWT;
import com.stripe.exception.StripeException;
import com.stripe.model.PaymentIntent;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@CrossOrigin(origins = {"http://localhost:3000", "https://localhost:3000"})
@RestController
@RequestMapping("/api/payments/secure")
public class PaymentController {
    private PaymentService paymentService;

    @Autowired
    public PaymentController(PaymentService paymentService) {
        this.paymentService = paymentService;
     }

    @GetMapping("/payment-info")
    public ResponseEntity<Payment> getPaymentInfo(@RequestParam("userEmail") String userEmail)
            throws Exception {
        Payment payment = paymentService.paymentInfo(userEmail);
        return new ResponseEntity<>(payment, HttpStatus.OK);
    }

    @PostMapping("/payment-intent")
    public ResponseEntity<String> createPaymentIntent(@RequestBody PaymentInfoRequest paymentInfoRequest)
        throws StripeException {
         PaymentIntent paymentIntent = paymentService.createPaymentIntent(paymentInfoRequest);
         String paymentStr = paymentIntent.toJson();
         return new ResponseEntity<>(paymentStr, HttpStatus.OK);
     }
     @PutMapping("/payment-complete")
     public ResponseEntity<String> stripePaymentComplete(@RequestParam("userEmail") String userEmail)
             throws Exception {
            return paymentService.stripePayment(userEmail);
     }
}
