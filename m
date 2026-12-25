Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB53606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 18:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=U5e2LDnQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A48A46066B;
	Fri, 25 Dec 2026 18:30:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1_76SP650wks; Fri, 25 Dec 2026 18:30:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E41166062D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798223417;
	b=P4jWyH9FZ6P4zPq9548YVOPMgjVJGtMeMEVbO1JHnLqBeTrahLXYxm2MtRkpidSUk2II
	 WdS0XiBUCtX3lbJHChAfl1TTeZ+le4xo+neZMZ763lBR4INtv6gQw8TuTW4TA8I2JYT7f
	 d4C+vlDvU5fntrEBPjc5lB4PinHHIvqMmhryt9e1G2htuRcxKPehyqpT1SN5Y7ZNPdx/A
	 lKtLAIWrW05Y+m6W/GUqj1cuveRoRxXA8D8ECqSZQx5cR94B88RIoiaA7L/CqKPomYiv7
	 Gc89fp5d5DxzoaaTGZFBkj1ZPAD18XLsqudPusXsWUFkBp5ksMho1WNtor+cembz6EA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798223417;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 To:Cc:References:Content-Language:In-Reply-To:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=sogGEQa/lQsJPwQGyJVvpqIV5MAtBaHSdrV8Nl6UVH8=;
	b=Et3ZxptiHO35RirSXVn0fxKtWKK+x9kHLlMRFqGWtH5dAeCDHLGCj8pQVrkQvfdLo5zd
	 ioEjOv5EeQwFdlsR3Jw4ZPP7C7R+z+fgJlnJ0EFYIwd5HMViFAcnvc8LYlHMV+D9gdSJt
	 p9NsgUKdlXeqhxrkvcvVjWSJcGIWIhTCNf1YAPgR6u7B5iuDfaLTjt16nj7qr0Jar0tHT
	 Zy+Aci4doSMqCI/uvCuU1gxfoc58+lYkadlKjNBdA0kylZ/3KSDBHgwKYjL7ebkZMeHg6
	 N5Pdganru7GWRn4m9bvMt2vNUtZ77dPZTWEeVaQIQNKW6zL1ld7wnUrtwdxceDTIutg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798223417;
	bh=sogGEQa/lQsJPwQGyJVvpqIV5MAtBaHSdrV8Nl6UVH8=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=U5e2LDnQB48LDSWlKBSr+PI+C0WSnYlrQhpcm3sY3Irfwq6jo7BpH6/aKFIAeIu/U
	 T4g2EpDLhG3SGZcAVk5+c53qN48d3TXuMHv0+L+uqGc/3MTnBjgzwsCyXVRvFA+bO0
	 FWhNrrSCOBk3VjbKNkX2wjnsDVCb0lPcIpwHhvoJceEO8StrTdWQrZlmPSsWfNAvd1
	 yA+dpQaUrI2XsmkQdOc+pqu8U0o7Sf6KZeZ2ox4PkUI1BUdVlG8MCIYQPVlou0eQEl
	 9eIUbzXXOWTMu8d3Lw3Og5t0Umbj5Wj+bKdT/VcOduCgLvQJnXqfO6T0JD2EsGAAmu
	 doQI2yi3MwWNg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E41166062D;
	Fri, 25 Dec 2026 18:30:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id AB302345
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 18:30:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9CAD740068
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 18:30:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hwA_izr3IyCJ for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 18:30:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 5BBD640042
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com;
 envelope-from=titouan.christophe@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com
 [IPv6:2a00:1450:4864:20::330])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5BBD640042
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 18:30:12 +0000 (UTC)
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso23458965e9.2
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 10:30:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798223410; x=1798828210;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5QZdJ/FljUBMwnFDD/qjFYxCTVYK0strRDvLl5Kk0bk=;
 b=s4ppos8u5VjE5h/eMT27MWGvrxS3BStL3whBt8z8uRD9Gj0EV/hW4htztveZlPSUJ0
 KwgHQi0vN3ct/ctr6wNNYvn4l8xaXvO0Vl96ODn7qz05syJ6HQ5wzeGACG/s1XH21nWY
 4G3tI049ZLwsxDAGPXJv4Bot1POdvbX0BlueCCRkA/PCgwQmY+H5qPveNpVoHw4N4XkD
 kbefOuNbGr+db6icCF3oCE00L0i3PsICDRcimf5/rjdn4CpgqiCbElJBxaady6NUrNGl
 h5ErbIcdoP0ux5xStnmGSbKVRTmKLAEzgfGzRv5MSnC3pDKzMeqp6cWRwqZUIab6K03F
 vVKQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFoIAlnP7z570qRZtfx3hgpLbIi6V1fEZ4RQreOvuGCAFeZ7YG5O1X+FVKIzkQW2D7mCenFejJX0x8=@buildroot.org
X-Gm-Message-State: AB4q+uFTdgKlruh/Ap5v1W07q9fyOoQ2Y1UZZjPFjwV3AXQq7Wtiax/Q
 4DiHaWENRJ4ZbRfUs5GkuvrD+VZ7hyS428r+A0jeO2tVVXsXNXXlU9LcYGSUrhjbT8ydJcHqyMH
 qxcZi
X-Gm-Gg: AZFdTZfZglmjCiuYKwWYviSThOJ4MwWe3tuJUkR/IcNbxLmRStWAQvGSd6q6yq6sJ2Z
 mXzBeHkqvX6H4/D88E7wc0jqSHKeg9o9gpox5YhGfc7a9Huc//wtwotFXKNF89WO+anV8gQxirW
 yVrfAxGKVFtHk7C29ds0Lk2eXkydk30Us4+zy/ypuvfsHenpmIu0MmXRYamelbFnfyar6pPdAgm
 KYYx6O6fRvR7sw1J2bilrnSHu3HsY97rNxd1csHFdPmTEArH18Jyo0i/du7i/CU8SX2eyJ3BRCE
 NwJq9VzwLnNU5FSduYRQrut8PQGLI1nXZes1juV5IE/w5/I7QYg41QDAZVT+xFnDoVXaHa2i8BX
 d3lCsOU9IhfYjlxOXFSJ5AM1kFCAs/0TL0kv00b5CcBiqCf9FhDb8TMBXuBKHt+7HmDI0dxxfOL
 7kPrDJFAO96tkuppMGa5F9qBniQFtUqSTeB23R3Qfye7Db4Wl2kfNFraqvCwTsXh1JteSuMRFsP
 5VClL/rlDQSeRTQAnAWmAEdyJiBmA9+zbBuHUf7bzfkQHd8ZVk7XSAmHSik+X1LOWI5O1JIN8NN
 /bTk1wKZ85PWb6j2usDHlBVs1YRBVkjtdS4qnrT7RU/zI9JiSGcYk+VIuTqSoTn0BU7MCpFH2yC
 y+TrHnMBlVIMvEty5wU/Wdd7CZgxbiSbDjw==
X-Received: by 2002:a05:600c:524e:b0:4bd:c0f3:c05b with SMTP id
 5b1f17b1804b1-4bdcf8c9abemr224510885e9.12.1798223410376; 
 Fri, 25 Dec 2026 10:30:10 -0800 (PST)
Received: from ?IPV6:2a02:a03f:63ab:dc01:1291:d1ff:fe92:3b5a?
 ([2a02:a03f:63ab:dc01:1291:d1ff:fe92:3b5a])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb0dd40a5sm454085195e9.1.2026.12.25.10.30.09
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 25 Dec 2026 10:30:10 -0800 (PST)
Message-ID: <01bbd6a1-07aa-4485-a5b4-b5205e82231c@mind.be>
Date: Fri, 25 Dec 2026 19:30:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 buildroot@buildroot.org
Cc: Daniel Price <daniel.price@gmail.com>
References: <20261225153608.1475408-1-giulio.benetti@benettiengineering.com>
 <20261225153608.1475408-6-giulio.benetti@benettiengineering.com>
Content-Language: en-US
In-Reply-To: <20261225153608.1475408-6-giulio.benetti@benettiengineering.com>
Subject: Re: [Buildroot] [PATCH 06/10] package/redis: skip building the test
 modules
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Titouan Christophe via buildroot <buildroot@buildroot.org>
Reply-To: Titouan Christophe <titouan.christophe@mind.be>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Giulio,

On 25/12/26 16:36, Giulio Benetti wrote:
> Since Redis 8.4.0 the default target builds the test modules. Their
> Makefile calls ld directly, so on MIPS64 it tries to link N64 objects
> using the default N32 emulation.
>
> Pass an empty TEST_MODULES list to both the build and install steps.
> These modules are only used by the Redis test suite and are not
> installed.
>
> Fixes:
> https://autobuild.buildroot.org/results/b7322e8f5841d5b38aa526cdfda5ec26848fcd22
>
> Fixes: 44eea720c035 ("package/redis: bump to v8.4.0")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Acked-by: Titouan Christophe <titouan.christophe@mind.be>
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
