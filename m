Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F22AF606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 13:57:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=n8UbztcW
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D25FD6064D;
	Fri, 25 Dec 2026 13:57:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iEkzSSnxtd66; Fri, 25 Dec 2026 13:57:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 018046064E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798207039;
	b=LlIPaZIWCv6C79BpjXj0D6fPria0+af7IAo0LKvszS4tDJa0fIKd5w8G+nsHkwAaMLqO
	 YGtxvvYH+tMCHQcDOOMdqJ/q9gXF0DRI51+tb2iCrzCgQ2+McK56r/OX4RqNV7L0OzzCr
	 2Ud3EHtmh3RbYGTflf/2HUpUer2sZZ+O8Jhe0/UxD2+NVgJsXoffxsMgh4kPkrmijzDMu
	 nO6OjbznjUPmG+v9Xby8WQ5VYcxDVGT0FHqtnmm/u0kWtezRT1N1KrlXwFvLj2LeNw2UB
	 308pyvV3Jsl8GGafG9BwLuiDatQzjY5aL0HjnX0m7jjBy3tNGUmFfoi9lpWkMl/OFfQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798207039;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=jzjFQXCxtjBvGvAiVYE8ReO7ZK4vmJ3yMHjMgj1K55I=;
	b=tWBanKBnC4xp/Km/Ed5cxjB3PB5//VT7SxuouYsqeuKcEvW2EaO6ZtrwpQMx59wE3y9J
	 T6TQMcM4Y08KVDxa2SHMo33q88t+rpm+zXUrVNDiqLV8FkmJTRUNerMrKlAHGIoECc4lt
	 9B35ISJUhRWduh7Fmm68RWM5DsgIhvfrtYffzNQgUKUPglLf26WCs3Ujn2H5mkjqelWUN
	 VVkFp+aeKYxrFLBXu69MX1Wa4qDKVV+lzbuizYvN0SZe1HBKy/boUQPbxHE/E25usRqrg
	 Hh2CpK9SX8TRXlWhEbtOcg2C25dxXYb3V9wt7QJ1RO1tlJTAOl32RzlgdMHoQzL9ODQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798207039;
	bh=jzjFQXCxtjBvGvAiVYE8ReO7ZK4vmJ3yMHjMgj1K55I=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=n8UbztcWdZbTRdawd9lW+UOW3BUigzFqvhM9e++/rwA7wMOd0kYF+qvXDUsZ5h9NY
	 FdU96uHf+RdWppmWzfN4osgYspTDsr4hy4aJih3CpsAia47kq0Htb6uBLXfO9xADxf
	 HjoQhB9Xe+dRuVkdAcDeDMz5z5sKm13eX2na6bgIzO2ATnwvQY5TFzxnDDUfrQZHbt
	 K8cmmX1nHjhWdB3olOQ7d+uEyeAx9Qa0r/wTnp5RCISkl/UjNhmJD/JRIuNUplKAKM
	 yY4P9usjeltbZG5Ts3tZkUERcvnsVmdCZKH1S418qVXImd7vtJe/dTX0ScJGOc/Uxo
	 UsLpAuK2wbfWA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 018046064E;
	Fri, 25 Dec 2026 13:57:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 44C0C266
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:57:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2AD336064D
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:57:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X1t-y4Ba8XI7 for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 13:57:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2088860649
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2088860649
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:57:16 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id A310FC0D633
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:57:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 90DAF602EC;
 Fri, 25 Dec 2026 13:57:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id DFC1F11550051; Fri, 25 Dec 2026 14:57:13 +0100 (CET)
Date: Fri, 25 Dec 2026 14:57:13 +0100
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <ay52NceeFLkisjch@windsurf>
References: <20261225005657.58476-1-pepe.schlehofer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261225005657.58476-1-pepe.schlehofer@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/ustream-ssl: security bump version
 to git 52fb242b17
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 25, 2026 at 01:56:57AM +0100, Josef Schlehofer wrote:
> Fixes the following security issue:
> 
> https://github.com/openwrt/openwrt/security/advisories/GHSA-w2jm-pvcf-5gwp
> 
> If a client rejected a server because of a wrong name in its certificate,
> the data queued before the handshake was still sent to that server.
> 
> In Buildroot only uhttpd uses ustream-ssl. It is a server, so this does
> not affect it.
> 
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>

Applied to master, thanks!

Best regards,

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
