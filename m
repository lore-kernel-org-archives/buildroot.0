Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 706B8606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 22:08:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Kvjk/99I
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4E92280D02;
	Fri, 25 Dec 2026 22:08:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id etcGKJSg8oFt; Fri, 25 Dec 2026 22:08:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7C2BE80D16
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798236527;
	b=ER5iF4b4uFWo8AP8q1axmQVDPC/Z9jE41h46Sv51hs+WvopepBOO/abA+F17ENshXn0j
	 OIiWI3FRUUf8OG1UaP8Ce4Xa2pXZ1dqB6V/jF8zRNTujL6XA2kqGLwCH++INXghwGQwBU
	 7NFIXKr7UShaO9mKPke0O67M5xtHErAc1OBOOmrcx+1M0XsqZIqo4TifrycwJKm2Tczts
	 WsNg/AAhsZ37xL3R3qQxe43ctzjKJjqaLL8AdqQbdDE8RG9mim9ubaU1po4fZ5gz3kH9n
	 PV2TxMp3mD09Z6LTL01hYEsDB8+HAqcAP8FBJkjNGYL9d5jJrgVnmiUKmMgj8UF2WrA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798236527;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=liXpl11ygfECxhDcXJmO+465cSNVBZ5ewNMMzQripbM=;
	b=XLS7qDAAqlAm90cZT1GTDPgHsA6/ALPgK4yAoGPlLywT+ZxezD+ioOOeYXOdBB+OgylX
	 aRzKNWO9bJ+Kws/aQnkm4UFv46OnhLt3HYk7AA12izSokOOWYVq+0cHJNyF15lUyEMX4F
	 6mE6kAoLGj/JedjpU8FjUnjSL+TQMXB8wijQkTHPWUMAkyiolOPkmBKZtUWUmGm/9Ir3h
	 eIhdyb25tfwpWYTRSjtCTDqE5ddp+wrjG+YUdGPc4jSmnJ5VSVXjbkY1Q42ZsoDodpFcw
	 lIyP5nTO0r1NIVqBfwaIHtvIOqKT99KucN3zYNhuck/z8TsuX8bQQw2LeqEQnba4NMA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798236527;
	bh=liXpl11ygfECxhDcXJmO+465cSNVBZ5ewNMMzQripbM=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Kvjk/99IOqb3co2FE4NNaWrlJtcvb/wuUWZZnadYA+lvIVOStUiD9pRPD3l15JbUn
	 g8Vie1i2ByZLvQ1tIXScZXqxIr9iriUObw18SD834rpLtv8n7NgeKI1yZUVfNBdnMx
	 A2c8E/vMb/zjLD+8I2V/RIZWHkGm74yztyeOILJHaSHHVV+xHJf7wGeCF1XerCSAVk
	 AlrS45K9+gkBalVZrGbYEsJLuACc35MRmuQMtFhVYngLP/Q01jnKJQLpCzWNArry/g
	 yZ5yVRXqCiJ2SeCAhuLOs5MtyA9CwXf7phDX18PkVHw54OHOq5VrKLRhysZSFfHykN
	 N+SX1OeMEkRpw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7C2BE80D16;
	Fri, 25 Dec 2026 22:08:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B0DE743
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:08:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A2874400A9
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:08:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HV7NTsMgRlHV for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 22:08:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 680B740042
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 680B740042
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:08:42 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id A469B1A1C17;
 Fri, 25 Dec 2026 22:08:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 78708602EC;
 Fri, 25 Dec 2026 22:08:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 8DEE011550051; Fri, 25 Dec 2026 23:08:39 +0100 (CET)
Date: Fri, 25 Dec 2026 23:08:39 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <ay7pYzQVLESVteRj@windsurf>
References: <20261109094035.3151751-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261109094035.3151751-1-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] DEVELOPERS: remove Angelo Compagnucci from
 mender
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 09, 2026 at 10:40:35AM +0100, Angelo Compagnucci wrote:
> I no longer maintain the mender package.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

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
