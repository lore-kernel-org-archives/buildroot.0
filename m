Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62BCF606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 14:09:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pXzJafwi
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 363AB40743;
	Fri, 25 Dec 2026 14:09:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KrAsST1SwOBe; Fri, 25 Dec 2026 14:09:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 672514074A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798207753;
	b=aUJup20p4Itg5pWMZgfJMQDYPANAJxUFOQFXGxWM5YKqzXLxL3UvyO9Hgjakr5KZ+t8A
	 EJbUiF2NIYKg9vn86zoOi2UKEUcLaoMJvYcNrcF4IZ+rjszurVsgEiHh2366T3DIln3Gt
	 MFxHlbIVGoUr6n4eUic0DDNqg6K0DDlNSIze3ILwFY7v9P+ULz9BPdJb1GRN0Ko7vq6n9
	 dL1EhsWCxn0t/4HbMYShNBPbJ5yiFoYeUC2VV2JNQIEW7O15coE2BwkamxBOs871vqpvT
	 pRYWHO7p3eI4Qod6WeCz/HH3Y4gBDSHNzUSXnw9Nd7crq8OoSpbHJeQcstkb8uhvedg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798207753;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:To:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=AD+gvVDRu3Qx1ZVp+S09KRiX0r3JdLQSgoS6sLMFCrc=;
	b=tCuvWlgzhC/ZGruXq47IFiaHudGkI2y/UyhsL7IO9xKXu1B3s9Q9xfQmKRr6lw5hzb7n
	 4UGFE8mynDJFAI4/8/KmV8IC8vLTbydjHrRJQ+E8wBVj3e46D+IqRJaCzr0QV7arf1zVO
	 v3b2KLOvOQIKwjyUvhsCkncFqoNNxolpr0wPwTodMD/nt2QsLKyzV8+y6YckD8FSl4ImL
	 vjARRnGlrdk3oGhacxrIUapPWMCdHtldnIHwQKBeMY585qfVh55qDdIFnNnljO4O1d/80
	 fRrHzRSJqrDrf60tbNe5t5NCeFFABRpFMqKndErKFMUFIKPdllBDfG6pgenSgSfM0ow==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798207753;
	bh=AD+gvVDRu3Qx1ZVp+S09KRiX0r3JdLQSgoS6sLMFCrc=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=pXzJafwicGDV0gq9xIhNZ70G8Mzd4hHoZOPKBA9/0DqmsCoXjbkGbzwP5NebHhtY0
	 5ABuE0rCqFlAulmlYYu3Q8tLHKN5gzrUOzmsAsi7A/04/iHjHOLF8QtR8pwrAyyXMk
	 yvxeBVHJGNarjuUMt1FBmGWYondXJh0/v1cytAyo21xCiD2RAxByL9SB/9rf5jb1UQ
	 mAydbnT6UAFPOb/APU/T40+WMCOhr4UrvPtY35kW+ji0UJFLycAgnKkQwmv3ZVjPlg
	 mJhKc/FtefjaUl/9YfJKGOQgDY2nwb2s4edHuS7baUThyDGmF65h79j1/Bai+Mka2J
	 c5bMqEF5mKz/Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 672514074A;
	Fri, 25 Dec 2026 14:09:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3F7CB6C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:09:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3154D4074A
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:09:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mqMqjsWlIX8p for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 14:09:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4744E40743
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52c; helo=mail-ed1-x52c.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ed1-x52c.google.com (mail-ed1-x52c.google.com
 [IPv6:2a00:1450:4864:20::52c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4744E40743
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:09:09 +0000 (UTC)
Received: by mail-ed1-x52c.google.com with SMTP id
 4fb4d7f45d1cf-6ba12b00c76so3658357a12.0
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 06:09:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798207748; x=1798812548;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=fEQ3rmYi4KDuiHOd7BSkvPG6nRycP2Fnw4Dqj36e/cE=;
 b=L7g5ifAA7Yt9inKP5sfpeaSqXQ2goC46l5V9f2R4wcqcqPKFOI0GASQCfv9CNGjuo7
 mx3kt2hH3of5GYlHkSGfhSMx7Cl1EMPxSf1zCEhvmvM7X2O3GcR68xj7af5AKVsKmcVh
 brrWdQw54n+XHmT6IFQTmIusR7S1AtG4i4iFvOKkitzBteHl7+l1BdZhLIhgZIXFxSpi
 L8b/gN9qRpB8n7r7UKixEa9aOhWAPxGcukbryNywl9DOb3PzrhrIKkBm+B83PHQxldYk
 WJyZeuonxXg10xDmri8ROUz1Cf1Y3T+pBAARdDQpudOxMaCSpehoRLS87vGgt7aDZOol
 GatA==
X-Forwarded-Encrypted: i=1;
 AL+hErGdpj/YckwMumnxVT3R9X7KL+4+P29xD0xrWX032rxMYbBvUiYbKFZCFZ0qmxixg+ORk3iu2M7lWIE=@buildroot.org
X-Gm-Message-State: AB4q+uGqwI+jkVZGJv1f/uvZBDo6z7kmIDnzcCkktUpZrN5ea2RO3LWf
 qiouUR0Uc9ZvbaqmUinPLHUjbts4aYRyGsGzEB5QrqR7xbuvs9rosDmQ
X-Gm-Gg: AZFdTZdhtU6eqycxTDVEwXLxysoM1EebXoaey95DLyONUGfOMwd5c1m+Wuq55Md/mt/
 Fw708in3M/EObGqOobCo44jNm5S6VFo6LfjCrq8jJSBYwz69UVBngGPDDMgmWateHWDjMXNiwQP
 mrWth+M8/FEj3mPtI2tvKU607r351rFiH9fgUkbVNdykEfVdBYODg4xis6pxdMn5HgjoPf0T/Je
 IDdxP2VYtZbPz1R6TEbbVh/SwbA0xeAZtasz6z5zlSfhriRhOR7unVCqb3R0wI7j3W6DVq2Bcp/
 Hk1u0g6ycy4zsdvDRgEkgKkbiBFcISC+Xy68pTVUJ0En01lQOME9bI+ItvFi7LiZUMg2wUR8L/w
 dpr/0hBj1wlNk/c2u57kTlSLAFxhkBWiMyEtTbTwQvJ7Id8qRCWEDWGRt9O1s88JlDFgQi7f3PM
 I+g1Zrxg6wwxAMqrL2xPioCuDkojTwFUkSuIeeJ9Iq+py31xJ7CRX5lJhbjxbFDbd1h8wNV+i2y
 1USa2ddKiZTU/Vjx8jaJTahMgLVGiW5nRmbDD+iI45aMr/4/h8nMPb+gD+DiavQwunxaDipQPmC
 rPpNH4szi4eq2o+b7SeYXzJqWVUD1v9NbZuR/doE5nMlp77Zaobyjq/E2t1ndx9NsNTqWhl8Mj7
 1yDwZkBGWI0N3k6XJ5r+N0kHN7yMB2g==
X-Received: by 2002:a05:6402:3554:b0:6bb:db98:d963 with SMTP id
 4fb4d7f45d1cf-6d2fef25a8amr6430173a12.7.1798207747599; 
 Fri, 25 Dec 2026 06:09:07 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6d36dba61c4sm3138723a12.10.2026.12.25.06.09.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 06:09:07 -0800 (PST)
To: Pavel Bozhko <pavelboshko@gmail.com>
Date: Fri, 25 Dec 2026 15:09:06 +0100
Message-Id: <20261225140906.2274830-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225132156.14114-1-pavelboshko@gmail.com>
References: <20261225132156.14114-1-pavelboshko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v4] package/cpcd: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pavel,

On Fri, Dec 25, 2026 at 2:21 PM Pavel Bozhko <pavelboshko@gmail.com> wrote:
>
> CPCd is the Silicon Labs co-processor communication daemon. It lets
> several protocol stacks share one UART, SPI or SDIO link to a
> secondary processor, and installs the cpcd daemon together with
> libcpc.

Thanks. The only change from v3 is the Upstream: line, so my v3 tests
still apply. For a respin, please carry the Reviewed-by/Tested-by tags
given on the previous version and Cc the reviewers.

Reviewed-by: Yegor Yefremov <yegorslists@googlemail.com>
Tested-by: Yegor Yefremov <yegorslists@googlemail.com>

Regards,
Yegor

(Review drafted with help from Claude.)
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
