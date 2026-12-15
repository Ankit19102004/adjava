package com.app.bean;

import org.springframework.context.annotation.Lazy;
import org.springframework.stereotype.Component;

@Component
@Lazy
public class SadFortuneService implements FortuneService{
	public SadFortuneService()
	{
		System.out.println("in default of sad Fortune Service");
	}

	@Override
	public String getFortune() {
		// TODO Auto-generated method stub
		return "unlucky day!!";
	}
}
