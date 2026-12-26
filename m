Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 713C2606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 12:22:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=C5i1kFIV
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 412B180BD2;
	Sat, 26 Dec 2026 12:22:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UCpptFxHoucG; Sat, 26 Dec 2026 12:22:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 758FA80B97
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798287759;
	b=b2lwHuSWz4SGeOUlFCDKKxkLGj0oJAuh2d1dFHg8PFUY4s6hUep6NabYFVvtSPJM5CEY
	 tm6X/4OOEL83gz74v3Tw3WTTMqmooqy9hQf41vC8mzigpAXcPFZztilmPMQ4RsM6c1fdP
	 P9XMyHvGhQxsAnbbpW2cFankgkqLzUaiIYOAMJCZLr2RbsMDdYVKJx9snaEH8MUWbGCKW
	 VA82z9jMXaXT39/yQV6n2FSywgW4/a88F2k3XnJL+DYv6DCtpINnT1AXtzoLHIYwJ6apv
	 YrIcc3BRWWhgUKuX19fOmBW9g50wXVfg3XYCTCPN2LRoct/7o1+DeZ+IRQOOkdzSpNA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798287759;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=HSr4kBk5G5EmYxaXAB0jRn0NSjdyG/TS7DyvqE/A1lI=;
	b=ZcwNke5dAGOVyEBh00KnoSQuxFJEekhralXD5XAS3NYrIR3DByn5ANw+wCO62MeVahKm
	 2ft/kcBD5tns/OKXKkK4JmdnwTOX85NygE2+fQChl/zk7lNfejQaLPFCGhTJbbMWHSODW
	 wkSsE4EGFHwI+PFhGmgNZlooS1TBcEQl9iBdwwa2MZZyx+xVYbhAyfDK362KeduqOeTAo
	 Jq1CZW6g1n3H9yjFpJeNTr4QKNqqhDez/pna7IC2lADqBalKnkkB/y/0o0TAKktwvHM9j
	 X2YmstWaKe+wDOLpr3lFFhXegjcXmcBBCIrajSZlWAod1HZyYQM5OzccCtdI1YMM7qw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798287759;
	bh=HSr4kBk5G5EmYxaXAB0jRn0NSjdyG/TS7DyvqE/A1lI=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=C5i1kFIViIgXonO0ijEu5NzTLeluQX137wDMQOtw5/v4rk195P08jY7XIYG26u6cq
	 FpxVYpjTjcksnBjCTQO8kDNgtgT29Gyo69os1vJ/sdxmrnAIxC8CWTougTkhsrDWXa
	 AYxdCGv41Hjp4yfqC6ct2QjpLCsqKiT4HLGZQxUB9kUeTFhrX4RiyrA98vZlO5upDD
	 XHTmLs8f4BMTS/DEZRps8a+OlI5/oM2gU6UkW+wrruaOMBRCNc9T4uQqqqlTt0l8QF
	 iYRtPkpAhep076ZfWsTuwntPAzQEum7Lx+COyYiQfTTbLoTssLbOhGC0y9Mg89CrCV
	 cUtM7d5KSrzxw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 758FA80B97;
	Sat, 26 Dec 2026 12:22:39 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 897192A8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 12:22:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7A8AF4006F
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 12:22:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id StKemxQryCBh for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 12:22:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 3E16D40048
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3E16D40048
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 12:22:35 +0000 (UTC)
Received: from bubutux.localdomain (unknown [79.140.117.108])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 873762C8554F;
 Sat, 26 Dec 2026 13:22:33 +0100 (CET)
To: buildroot@buildroot.org,
	Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: Martin Bark <martin@barkynet.com>
Date: Sat, 26 Dec 2026 13:22:23 +0100
Message-ID: <20261226122226.728608-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261226120923.83918-1-pepe.schlehofer@gmail.com>
References: <20261226120923.83918-1-pepe.schlehofer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/ca-certificates: bump to 20261130
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/26/26 13:09, Josef Schlehofer wrote:
> The new version has the Mozilla root bundle 2.92. Compared to the
> current version, "emSign Root CA - C1" and "emSign ECC Root CA - C3"
> are no longer installed, because Mozilla removed them in NSS
> 3.131.1 [1].
>
> Changelog: https://salsa.debian.org/debian/ca-certificates/-/blob/119d1606814d776252a25e35624cec0ae4627955/debian/changelog
>
> [1] https://source.firefox.dev/docs/security/nss/releases/nss_3_131_1.html
>
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>

Applied to master, thanks!

Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
