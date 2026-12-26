Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8845606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 19:28:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MTl7U5S7;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hDC0tA0r
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A7DE640562;
	Sat, 26 Dec 2026 19:28:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D9WDdZPRWVs6; Sat, 26 Dec 2026 19:28:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CFEE9405DE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798313333;
	b=T35fLuDBHQeU6FCgnx8tTCogyWFQpGCX64OXai4kH/BrXaid9CK21ZIt5obml6lwLoFU
	 qAr44bSZf/FQY0tFpK7yHkCTUnRmTnRfXaYGfiTA4MVMrRD8s+U7BG5PfXwwPVw2wBV0P
	 prSiaJaANzKiIc8YSnngS2dm6YTM2aGXLR5yDwXYl6XItnPPMg0VS3sfY8ZT0jU43vTcK
	 I39bOjYyngcKh757+jwFRjQ1tsw0i8dgDacjy3jMFuhaWGAu5rlHT0B5G5L4b1ACXBbEY
	 FEljbxFovY2OESc/Bcdjq2MPRWksVBnBtc3l3zib9wpR52du2LoxsF/Jlko9EZVodJA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798313333;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=IdMEjhT9DspvC82dc3RqCggKA1f/m7iCFvc3UBj/6pc=;
	b=BWQWkXaLozeYhTyWrGVdA00X7kz2rjEZkvQE7v/dwbcxGNEEkFwnlV5fUMxjDBUa36bz
	 HCMy6POjTUXM0wSLyHIbIR98skPv12/QqAr2LopbLKv/6cbG3fREX9MK2AkHMMxHMeCoK
	 JzPGR4Id7ymhKRZB3BND/ytjG6QIpk8tFjOGHy86j8ABX1BWIGMi8+mP+aep7TFkK+Jev
	 uG2/PgaBLYHzrVF0WqHpOomgqLKAy9EzVIgB+VAwk/Lz2wr44zJUm4+LwnLYIJf/1lNbS
	 6vECMuA4Gm/tAvgXRQnBh/9L/7fQRCE8kbNv+t6qVJfgidkdg5bPC7wm5oupo4p9KtA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798313333;
	bh=IdMEjhT9DspvC82dc3RqCggKA1f/m7iCFvc3UBj/6pc=;
	h=Date:From:To:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=MTl7U5S7tqVMwvYgD8EnGVfRjpfYs4jobDc1aaiIc5sAJiF2G03Xq0M+6Eu+2eowW
	 YROkJfYSLWw0eMZqzV3Ho7w+Kgnq1LYkdGZvY6tssw5dKAxsIttLHkfvWRq2v3sAJ9
	 OI+CCmv5Mo7GiHmE2Z3D/x45gUHfbg3RO3CLTlEcXmahFURoQKb3wf0mDrumtH3sae
	 G/CtKEvmkH+yFA0DNIq4iYiGJsqzqeFr3K49/WOesiV4wCtL+MiNFrk6shXaT3o+hP
	 TCM00OnsOulS634zFcaZUaMYO4SjnWA4CkC8iV5MqGjWzdtKnI+GXIfnpcYPzAXm+9
	 oXGz2+KEE0AfQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CFEE9405DE;
	Sat, 26 Dec 2026 19:28:53 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5498FD1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 19:28:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 468F760604
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 19:28:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Zd6nTMrjTuYh for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 19:28:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 4E142605F5
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::130"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::130; helo=mail-lf1-x130.google.com;
 envelope-from=geomatsi@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=hDC0tA0r
Received: from mail-lf1-x130.google.com (mail-lf1-x130.google.com
 [IPv6:2a00:1450:4864:20::130])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4E142605F5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 19:28:50 +0000 (UTC)
Received: by mail-lf1-x130.google.com with SMTP id
 2adb3069b0e04-5c5ae7750edso3190756e87.2
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:28:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798313329; x=1798918129; darn=buildroot.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=UGGxcomd/ZwSmj+CnxR5BXlv8IgFMtDqqMcgBsaWx7A=;
 b=hDC0tA0r/mj00+ObaOE9qM28rw9qMbIHdPpOn6nxUUASAeF3DKU03psndtZUu7eKgv
 W77zEBTUTxcCEykqoy0f2HYtDuIw675YQ7PNXM/2Y7R0kKBTR1dgUW1m2gDCiOPqNMQV
 RzbcVJOqdjZKuDKXShTewlW0OtOM8V9olp5OSxpH0xHlcES4dcXK/tUaCS2ayi15vyLT
 zQqrgEt8rkyeiTFCgDxclidycNryHAxMFy4RMZNHqFdZw4F6lIqLTt5quD0GDfJsM56o
 dAerhc6hCASopg2drj1AYr1jEjs4wcQ3qHKBWfH1vgiNuKcnWWZuyCmAmQsAKgXf9PRk
 tIbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798313329; x=1798918129;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UGGxcomd/ZwSmj+CnxR5BXlv8IgFMtDqqMcgBsaWx7A=;
 b=b/8hC2gvsRt2yaYcEhnjVietyAtAn0RAzV/Q7Dd0ru/Siyhm9f5F5UOVjZM7GRgu1T
 UiIEnc42irhV9dXJPXSGYHtb4K9A7S8WTxLDm1MgI/O+1ACVJYYHrYPOmn7U70gnN/d1
 s0eJA33jmtUkvLFr4Bg1Ckl2chWYae547gkLW8Y/cTpOt/U7kGWLa/aKV83PQpSqpkO2
 fxryskuyP+jMPzReAh6he7aI1Y21dpTx03v39KSNUov9Us0+J2TOappvIk7JP0Fub0ot
 xSAVYi3e3kKTj33y/9FS0M1hJC2M4OefTnZAJ/mk/fLZjYYXnyIY0gfOFoHseAwqkK4U
 LTZQ==
X-Gm-Message-State: AB4q+uGB7j3rdc+i5OeflDtpOE27MQ64Uu7bFWOSgBeZ6Zm19A2i2UiM
 YxFYdfovwRnsKuS4RveyR+ikcQtR7DdCJAHMscv9BVjCLJI2j+c5cUtn
X-Gm-Gg: AZFdTZfPBAEqIPjjXYALl0pFISUZoRvRsOa7Xorncqne8+qHzMtGgHYDiFJqlNFaDXq
 KbfnI0CSAHonvKwZEEoR2UAJGcjJu9ncvb2+Z2EbzIKvRABvXxkXIceUDkzbIVbJNtC4DU+YQJM
 IhRK0iD6bWj0c+m5CTiDJuG06zKzisl7MgudtjcJICiofWpdDPetCMW1aybkOO/7LHCeg5CzKVh
 9VMw/gMU6UER8871zNJpb+UAnm04I9+txKYmqZhsL5/ghVSm/u7OhOEgBXQq1YIwRPnyyL2JjLk
 XlH0HmP5qeV8/y8TZGLsok+rOt2oFwa9ovkhvbe4Kqd+IhToU5Z7p8v802uGyMMTlHkLYJZX5IN
 LL44+sFwZHlh2LK4TiJjfZoJwFk/y9h1vjCWYEDfioto3V9lnIXrtqdLHl3H9gJ7rYUrxd97dHZ
 Bh7yYXxgHg1OKv43eGZMNA7gaDT7Wi8fKq+cSCntVivJb3Fi1CaDqJuCxMgR+5mBx81otRIV3LQ
 P5/RATgYvfYvN4wcRaoysSfnDsv+0Q8TF6z+duCikQu6iE+rTGYzaYwXh188lJHIUDEnQ/FSYRR
 BR9Kpw0q5mvfS9eBSKCBG9HbO8Taa0dF9ivn/BTakJ1+
X-Received: by 2002:a05:6512:3c83:b0:5c5:e800:6c64 with SMTP id
 2adb3069b0e04-5c5e8006d96mr558744e87.0.1798313328473; 
 Sat, 26 Dec 2026 11:28:48 -0800 (PST)
Received: from curiosity ([5.188.167.245]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57ea09e6fsm4330746e87.54.2026.12.26.11.28.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 11:28:47 -0800 (PST)
Date: Sat, 26 Dec 2026 22:28:44 +0300
From: Sergey Matyukevich <geomatsi@gmail.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Message-ID: <azAVbM9zQ_mmW-Ia@curiosity>
References: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
 <20261226182332.679010-13-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261226182332.679010-13-angelo.compagnucci@gmail.com>
Subject: Re: [Buildroot] [PATCH v2 13/19] configs/orangepi_zero_plus2: use
 common Wi-Fi setup
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Lubomir Rintel <lkundrak@v3.sk>, Julien Olivain <ju.o@free.fr>,
 Kanak Shilledar <kanakshilledar@gmail.com>, Jan Kraval <jan.kraval@gmail.com>,
 Kanak Shilledar <kanak.shilledar@axis.com>,
 Damien Le Moal <dlemoal@kernel.org>,
 Michel Stempin <michel.stempin@wanadoo.fr>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fabio Estevam <festevam@gmail.com>, Bert Outtier <outtierbert@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Angelo,

On Sat, Dec 26, 2026 at 07:23:26PM +0100, Angelo Compagnucci wrote:
> Use the common Wi-Fi setup described in the manual: the board connects at
> boot, and the network is added with wpa_cli.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> ---
> Changes v1 -> v2:
> - none
> 
> Depends on:
>   - package/wpa_supplicant: let wpa_cli save the config
>   - system: add an option to set up Wi-Fi at boot
>   - docs/manual: document Wi-Fi support in defconfigs
> 
> Not run on the real board, a test is welcome.
 
The boards were still on the table after recent updates for Buildroot.
So quick tests for all three Oranges:

- build tests with your patch series
- boot boards
- connect wifi according to your doc updates

All looks good.

Tested-by: Sergey Matyukevich <geomatsi@gmail.com>

Thanks,
Sergey
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
