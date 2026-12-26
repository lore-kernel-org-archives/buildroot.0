Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4013606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 10:10:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Y04b1lBg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q454efzq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 924B960649;
	Sat, 26 Dec 2026 10:10:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IikvNKiBnRwk; Sat, 26 Dec 2026 10:10:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org CCFEF6062C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798279847;
	b=ptgN2m5+mp/4en0OdMDwWORkIqLvyVuIxP2mhMDB7e8NMJ3OIppyB2YY5PSlgCFY91o2
	 WzowEB1WLOb/nMcBOKKzzDnyltbyXv3kFlIJJna49LcsZlxXS62ZCiCf6Q4FKJrRflEgf
	 wam37dELuX32QYjaw2MpDUuDo6MAtlLiPs/j2yXUz+nBM7XOGAOkssqBhYK5VwU1WashU
	 5+4toevKOtO9gSEUJQ6YVSP5jAzLJ4HrT4FHDHj4atnoSKlSSLma8ZIf3RV2wj8Y8qYBn
	 ay01QlRBlrEAJol3t65HP1XoTG+QZOlAw1fxHZ/DsUpHHMECBLA7fwC74hb9mNeIsqg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798279847;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=4b7gzq/io/KM0Uk4mMTrC9ooEn67EEEyRSg+NLpRtKA=;
	b=mS93Kht6FF+T/gm+nFuSnUeikDEsl0s4pFtWiXBSvd3VSeYSJFCeLo/Qn7YvrfDhAVqq
	 khjOCw1s30cA/eI6F6tDM9lic5qbdYz2zF3U4HRZChhh6Yv9NAZe26hgv6tJxbddAcDjv
	 lpRWEYPE7Eh9J0eeJw3dvoCjILkhzV+P1/b620mkccQRMf3ZoAiUBq/SKfkxX8xXmvsUP
	 bvnyVt5eMHh67S+JXX3ETAcMOSny4zJ0besE/qv4ZAZvj/TJDDzkJa8XlyVRzMDffCKZA
	 MyFz96Vkml0hTqOGY78OfIntOpNwm1jNM0hcFsRWMrwkWvXeypExFpMmEuIfPQCs1xQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798279847;
	bh=4b7gzq/io/KM0Uk4mMTrC9ooEn67EEEyRSg+NLpRtKA=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Y04b1lBgdAlzAcDh7CvGHmZRPXg4XEc1liDyWE4OxfSzl+1qkkNtjWd4J0QFa9ph0
	 dHI8/Xtc6nJigS+lYp/wMQT6u95I35pknBe797VXgeBTNMW/EtlyOVJS+/wGsgWLC2
	 Zoy4Jhly+frHiD2vpFgVJtcaAC1kAxnBs9ROvLssMGb9t4a52Z/OWLUDS7kqZpCO9x
	 9DGPRzL63X9Hr+a5AkEIR8MUKe2RMoppfHT7AAyuM2AoMgw1vbvt3KRwvCWR77Inx7
	 Cm15rrn/JU04OxnCu1FQeO0rtMfme/4wY11mFSQMz4Eu4PX0fRqG+2D5ikIn/M1M2q
	 u+0BAd562+5mQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CCFEF6062C;
	Sat, 26 Dec 2026 10:10:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 686CC2F5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:10:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5A33B80D01
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:10:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OICjANQ5NkGv for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 10:10:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 465AE80A92
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Q454efzq
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com
 [IPv6:2a00:1450:4864:20::42e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 465AE80A92
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:10:38 +0000 (UTC)
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-4efb90d8790so2481121f8f.0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 02:10:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798279837; x=1798884637; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5HF/EWQdRfIaC5UsHbe/04x16HXEkm/CG3acDXP3XPY=;
 b=Q454efzqDWO4TH9969Dgz60j0r1kFTwrdm9FPtuSAZ9SDlH+pAX0j8rB/URQ/npyPH
 buuC4wsYWiQ31FRdVMvmy+becVHU/m5LHQOIQlCi1SnpvWD2R9ECOoUI/dREdOIKXIHk
 EBjTvc70RzIi+nsrJmsxaX5eis3GKvkWdNfJBuoUPS4te3N8nRHqX+Dy/84xpipTPe8l
 /OoGw5i1Q68qDsgNPIEYIkEZGCn0TgVKTjhrvsV6PPW/XNfl3sVkPBPTlR67t6WHxjkM
 iYec9KX6gIjHfodAmm14nHZluAjhQXRxdvJi1NBoh+cfPzmSMpjuGhthmRbevCozYZW8
 40aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798279837; x=1798884637;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=5HF/EWQdRfIaC5UsHbe/04x16HXEkm/CG3acDXP3XPY=;
 b=kyTFip1SGJBob0dpcws7+xc0ujWZnXiYo/yxJ+FdeJcCOHarhUV6xE5i0W4AOxp2Y8
 x1snxn57+JWOq0XjHsHP1iVTPTvfHUShCyIRt+SUjM1IwSsLPkWhkxWHeo9OLbao3U1h
 tZrj2cbPxz0bQtt+2+Yn5ISdtISsnmKH+Wd2yImm79PStD8SbS9iOpyVSxZUV9Y9eNja
 7aHrO9uLesVqmLtQiGwO96jnI/AVl2Nl+dkoOwXHl6HFiBKpwTrIP9rYKNpRO2Y3QTFG
 K03rMRPzTEJ5n2M8rE+hMOI95ydwg1p3Wnb1utfC3NnmoS/LWnrDnpTsiSEk1HYdNK05
 X3jw==
X-Forwarded-Encrypted: i=1;
 AL+hErEBgr1pSHOKqm4nmVjZXeeJV0jkG8m0P+ta4oTB/frTFF4Znd30SRJRbOUooDsABphoHCos3FJCbU0=@buildroot.org
X-Gm-Message-State: AB4q+uGaEFGs9mZ0nIjZEIWWvpZvtZmmGJvqpah3EGayX27fXcr81165
 135WGwSI7Qzd0GjlGLTGNR9rpnHuQoZcFMPh2D7B5gWo8Fn2PCRfYSmG
X-Gm-Gg: AZFdTZdm6RsbbOwOk9MKl+CZVWxVa3eTbRsChOyqgTkdaOhKrLHEzc3JGE8ogXG8J6r
 jY6i2jCp7cr3ORIsq71a5Wu9DmcLOi/tDfs9o1sTkYcUNe5dRvitkazrIRumw0VlkN13FubkqmY
 8y60QVLGctVhWXJdBJDenOCh2+o9JC7t2NbRYZOB5oj0iiuY3dvcsagR4j472UbmhJMeJMnOf41
 3fQPA5vf2MEDz1+UUn0b5HaUH55B4+7MeGv0ZgJQJonz8d8D6EuZYPrgQQR8Gsa7nS9KXWMfczQ
 EwudEoKcVH2LtcuLMWKKCsKg18DKQTSlVUno1s8uHBzeY5pyzB65YgRLV7UCoaO4xD3pNfdyHWJ
 VFyhDhCPtrPRySVt87AUwecXRSNEtv25lv083CCxmK1ckK+xk0iQtH1UPNwrO6LvUS3+7OtQGQn
 qUvWc43p2f9Fxsnjxj3eSQH/Co/S4bSsK3nKWFEfx6wjbiZHQTipb3303hIWqz94AOgcDD9lFpm
 xpi9ZnF/WsfkW8NqZv/BLoolcwtnfW9dkJaIfHAwmDphZ3Uz33d4/EWek1V62AvoiBCTX7hmhHw
 dMOfT4Uz2rTC9bMDmn+LeRGO9btOXE4Xu34MqRNbiAUtpsQTHMA/XotZ5Rx+cPrLzdZIUrqyzg=
 =
X-Received: by 2002:a05:600c:524d:b0:4bd:83e3:2db4 with SMTP id
 5b1f17b1804b1-4bdcf8cbf4bmr247587905e9.18.1798279836931; 
 Sat, 26 Dec 2026 02:10:36 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13e2bfac3sm22274927f8f.39.2026.12.26.02.10.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 02:10:35 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, buildroot@buildroot.org,
 Kilian Zinnecker <kilian.zinnecker@mail.de>
Date: Sat, 26 Dec 2026 11:10:33 +0100
Message-ID: <20261226101033.1806437-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ay7luNavOiUFiOFr@windsurf>
References: <20261207181225.199487-1-angelo.compagnucci@gmail.com>
 <20261207181225.199487-3-angelo.compagnucci@gmail.com>
 <ay7luNavOiUFiOFr@windsurf>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 2/4] package/rockchip-rkbin: add a USB
 loader option
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 25/12/26 22:55, Thomas Petazzoni wrote:
> Curious: have you tried using Snagboot? :-)

Snagboot has no Rockchip support yet, the pull request is still open:
https://github.com/bootlin/snagboot/pull/56

It also takes a loader packed by the Rockchip tools, so this option
would still be useful with it.

> What about just:
>
> 	cp $(@D)/$(ROCKCHIP_RKBIN_USB_LOADER_INI) $(@D)/config.ini
> 	cd $(@D) && $(HOST_DIR)/bin/rkdeveloptool pack
>
> and be done with it?

It works, the packed loader is the same. Done in v2, and the comment
is fixed too.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
