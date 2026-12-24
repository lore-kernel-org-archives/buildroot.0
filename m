Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F5A6606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 09:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=aSzTvQ5K
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D644E606E5;
	Thu, 24 Dec 2026 09:16:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WrklBVYOuKkR; Thu, 24 Dec 2026 09:16:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E0B6960B52
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798103777;
	b=LpSWXOuxQuf0eolsW58GN7jUwNVLbVhP/G0mTZA3hLr/avVtg+8XROTe3LNykkz7fhhT
	 wmAwhOs6CWppErjmEg94un4yBvi1UitcOWM9Dts12YRDQvdL/uFoNJkx0fKFluDPR2sOp
	 UdhIs461I/EV/H5e5tt3ohYIGd8MDbRIrTGsvU1uSAMuzz+5u8HFSCtAYN3T/3oyb0Ve4
	 eFN56wIn4v3iuXwNhdgjqYZYl7z2wqJMPcndHxplnAGRTeLNciiKfyw3EwKt1sr5kHK46
	 3YV7XdJWTEzw+w5bxqnIf1zx5hcecnO2MaxZ9vSzMKEFbc3brMPoI4ol0tIz2533uGg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798103777;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=ch+6DDxuZVp834uuzgsJqRkPSalzUbEDKdH860C7Y1E=;
	b=kyaGbcZr/47vXwRnVVjKezr+uNuqrCdcRhTf4byHONVEBbv7AeThQjWuArxfP5QnF5ZS
	 N9fgBxm1Msi6rMEcA79nQYWQBw7EjpmmQ7V+goSOKXBSJ798QMHkMCHBNNEiZ59Gx5V4X
	 wPFZQ8HWkCLb5Ft0arPCGB8LG6jaTjBZdfXSilimyAP78eh4LmwxP9aheiVNInftJVu3Q
	 Uqw3VlkDyY9mYHAeGVljctkR9rTjF5bSQT7fs9YMehun7ubhqQsW+32JgMG8bJvy4m5A1
	 LpdC5lK3+YFYRnMYUCs4/rOJLu/myC0vu/JAXt/9+kkGiZXRbeAnrm7oT8A9XQpPeQA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798103777;
	bh=ch+6DDxuZVp834uuzgsJqRkPSalzUbEDKdH860C7Y1E=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=aSzTvQ5Kv6KuP29bmOfm7S9wZ85XpSIQuHjGWsbVGJ2O4qicQ3Fp32qWIX7O0ptuI
	 J7u1i99xWvJziNsLE4mP0r83eA6u/AtYyYn4nisqXL/RTMYpeB/ChoR895SZzUwcYV
	 Ha1JWfuIu+sV1Kdu3+AVBdsU9aDL96CuKRlmlt2h7O7g/q/vqNx8cIwh+KHSktviM8
	 TD6v+hAL1/pnPbwss58mjUBiY+1HMFxKtVorrbNcWkE23B1nntGrB8neSyle3+v5Rp
	 vYAiJZ2y5yIG8/kyD1XPTLoj5+srDIRrBrQaoTM7fTwQx8NMSnqWIpbtZ59c1kr283
	 WjvGmmm1bSNhg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E0B6960B52;
	Thu, 24 Dec 2026 09:16:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1861E330
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:16:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F2410400B3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:16:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QQ3w9W2A4S0q for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 09:16:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 1486A4008F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1486A4008F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:16:14 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id A42EA1A1BDF
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:16:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 79D39604ED;
 Thu, 24 Dec 2026 09:16:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 7E413103C0F9C; Thu, 24 Dec 2026 10:16:11 +0100 (CET)
Date: Thu, 24 Dec 2026 10:16:10 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <ayzi1hEr17pCOTWS@windsurf>
References: <b1b07d25df0bbd4c0ad6d46f9f162bbf20d4d350.1798058051.git.giulio.benetti@benettiengineering.com>
 <33e9260818543ee5c66989598ef06487597f4d06.1798058051.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <33e9260818543ee5c66989598ef06487597f4d06.1798058051.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 09/10] package/ustream-ssl: require
 libopenssl for the OpenSSL backend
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 09:34:53PM +0100, Giulio Benetti wrote:
> The OpenSSL backend calls SSL_get1_peer_certificate() and SSL_trace(),
> neither of which is available with LibreSSL.
> 
> Require libopenssl and its tracing support when using this backend.
> Leave the choice of OpenSSL provider unrestricted with mbedTLS.
> 
> Fixes:
> https://autobuild.buildroot.org/results/87015edda689626a016a037cd16605bbed664f1c
> 
> Fixes: e1050a3a5088 ("package/ustream-ssl: bump version")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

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
