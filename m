Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 645F0606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 14:10:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PD0P8EYp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=dT6R5B4F
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4043E80FDD;
	Wed, 23 Dec 2026 14:10:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GMkT8LPeVDpM; Wed, 23 Dec 2026 14:10:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 62BB880FF4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798035033;
	b=JbXamyB0HoBb75jBemc9cN0dNTXRl9iOciWStvaEKS8kmo1itWD+nq5OsLzIJAXRQ3rN
	 qa4B0gLxTlsGLTS7SCEVumP5uCJZBxh85z0wJwkutRRqEozveTq7aKSTv3xevsDlIvyoX
	 P0TRaDkCtjim2L/RkYGdkWdLZ1SNbVACtrf3ev7MxaUDYrP9ksvl86naJP0DilUp2Igvy
	 nbDqO2Ij4Bn7YBo6nnZsWgUlKOYbvs9eQF1EZMq56VJI5CZmUF99cqikSUOit14bhqTz7
	 7VKAmk1iCaKVCsP82hZYIQFPhtsAmkCbG6BhwmxxZGjBkwDa6QZaUrdS9YG5LW3lhiw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798035033;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=GuMwb7f0nLG02nqQlKEQyjUMWcE30+fRg6RqFOckq8Q=;
	b=lDTo5N007Wooq2JhOr759rFC/y7cU+zSBBhe3L9HNg9fr/SwjtsJA+sKrRil9VIsyorm
	 pnhZ5K40fAxOGm/2KCFDQWIMuE8D/vzeViJTCrWPehL6s+vPFiVU2rH9CtpN4XyFPnXlr
	 +LzEIzsOhxgHNgtWFpXgSif53UY/tbryXObp6obsCThkMm8QXAl1AEKCZoaTePW9NwhaB
	 YN3KQl1FiwzGY9t8ozvK3Sr7sfyszIiWLvYakQ1dR3tHRgbS6lxZAqcXKZfZg2lqrYZEV
	 ZoA8h0fjcWFcUQxDstAfoe8rcudz0fjuuWSkHVDrNajl1rD8YXF8/g2s61+e0wNwCPQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798035033;
	bh=GuMwb7f0nLG02nqQlKEQyjUMWcE30+fRg6RqFOckq8Q=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PD0P8EYpXlbu/4Nd0ttOoXQzfxks7k7pkL0N7mY5YiWKZWJyV1KYBCXDgXMM7ZyM2
	 tsO5hHq3oKYX7lqXqruTdPBuJWMmcCCcsoRU72NQvRbn5QMikkUEYkKebFdsOckYpr
	 /FMx7OYW096tLZ5KtGPjzMGWUGFVqnhr7dRaOCUqGhrV2FkQSx1Yevv1E2mjPgTXDE
	 ZoprVxLV4hjVoU7ZIS4zPaDU7W1cPLngBGQzvoGwABRTLPw2zWlpCZnNtQhhyWcYB9
	 N0z0tDv2vklt2QPbnY0mfnGxyRHOGBkSBAZYk+kRcYhf8rbpQaJpI4CLiqeZofU3sV
	 KJ01UGRuV0X9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 62BB880FF4;
	Wed, 23 Dec 2026 14:10:33 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 06694330
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EC11340198
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zPhffmsD4_51 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 14:10:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0F999403D9
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=dT6R5B4F
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0F999403D9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:27 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gN2xxWk6OV5J9gN2xxGkNG; Wed, 23 Dec 2026 15:10:27 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798035027; bh=jZqCr8lfrE7jxp5sa/IHzpz9XBJ8WhRnd+pWqAusuGc=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=dT6R5B4F67rBBevDbHgoO4jHKZk9QDEflvKngawF6gggUvDY02PhZlmqmogpGxy+B
 R6W0p44drgHufz/um4VBgti75ETungxB/8l5DOUzdQkh2wihvHfUI3EFvDPtjWo/Eg
 Abndkz7Gk2O3TFaKVGJuUmfFWCQ3Sg6PmjwicZzhVw4p4Zk8DmAsmbMrVf0+hCCbda
 WdEUyr0Rje1B88me39Taj8YSHM44oKRpYbvpxXCkuCxCCJyaYZh3D5TWO4cNubil+H
 xLC48TcDNlyr4GL2jYPyq03RC5zxbb8JOEERlR4fqgFfaMa76brUjUAM3Zjg9FCyuV
 oD71Wfg8F/pLA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Jimmy Durand Wesolowski <jimmy.wesolowski@mobileye.com>
Cc: buildroot@buildroot.org, Andreas Ziegler <br025@umbiko.net>,
 guenther.harrasser@mobileye.com, Chris Packham <judge.packham@gmail.com>
Date: Wed, 23 Dec 2026 15:10:27 +0100
Message-ID: <20261223141027.3536378-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260901164232.3771190-1-jimmy.wesolowski@mobileye.com>
References: <20260311173338.167112-1-jimmy.wesolowski@mobileye.com>
 <20260901164232.3771190-1-jimmy.wesolowski@mobileye.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPGVD9M5s5dDTFst0JgbBPDyvWhqoN6WpRTm/yAqohMCsEnnuLVhrF/x6jKI05p7EIS0RZUWuN4uwdgnFga3xI5hy0/nu8ncEDXYXbgjmIwEe3mgibNa
 RMoVjkbFtjdNfc46mVpQIo+c+zBn5lg/ARedv1rbSdnlHxeth2nir1LJTxxS0/Zq1VqDkjf1md+uSk5ZLrVTKYKDVe+bqmYjVp+t3e9AurPR8O4h4O1rDFAI
 0/jzbgGPLo3HBVuFDmUh//xlyTue04DeLTDhYLWi5N8cGACYlIa0AZhgvU1F8nMDFKNL2dcc7nsfKSaSDPoSOmzjozW1zxCCc5cgPQL5ll2ylNxa9q0hGaDp
 ThLp5//9OJfm5UpFFPnaLpnFRBgpmw==
Subject: Re: [Buildroot] [PATCH v5] package/coremark: use USE_PTHREAD when
 possible, allow custom CFLAGS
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jimmy,

> +    $(error Unknown Coremark implementation)

With CoreMark disabled neither choice symbol is set. This error is
evaluated when Buildroot reads the makefile, so even make
git-show-depends stops at coremark.mk:22. Please remove the
unconditional error or guard it with BR2_PACKAGE_COREMARK=y.

With CoreMark enabled the default pthread build passed on x86-64 glibc.

> +config BR2_PACKAGE_COREMARK_MULTITHREAD
> +	int "coremark number of parallel executions"
> +	default 4
> +	help
> +	  Additional CFLAGS to pass to CoreMark platform specific port.

The help describes extra CFLAGS. Please explain the number of parallel
executions here and give it a positive range.

> +	  select BR2_PACKAGE_COREMARK_IMPLEMENTATION_THREAD if BR2_TOOLCHAIN_HAS_THREADS
> +	  select BR2_PACKAGE_COREMARK_IMPLEMENTATION_FORK

These lines are part of the choice help text. Please use a conditional
choice default if you want to make the preference explicit.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
