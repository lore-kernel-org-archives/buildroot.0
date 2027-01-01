Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B00F606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 14:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jcdtndZ9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 24D5780BFF;
	Fri,  1 Jan 2027 14:40:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OEinMvmVGFsW; Fri,  1 Jan 2027 14:40:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3EACB80C0B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798814424;
	b=pYj5U+t1yYhmIjm0E7slyGkt+L39J6axvZfFp46ZauJu8XOKnLOojAD1WcQNqFmUr2P6
	 ddF8qfLWLZ8T+lG/FgxkbIx9Xsqek1VyEG77hLQbWupomlw3/3VCQb4GoGK9AWr6u68BO
	 0c3WEWcB3o0d2kj7y9sRgKXb4S7ULpx7eQxSuxh4a8LNP856AZL/DAoz3uoO3Ha/3Qhlb
	 EWQ9PowuWQYqDqBgpTizyzGKm4+tn7XUrob8LJxO3t2a0QRd4B5XQsGmN/Yz+hVSMIzsa
	 4X6iIaDHgTkMWb/SS7sngU8q4ds47i7gdxyLYOcRv4Mw/b10ublJm7HUzIs1FHxJnQw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798814424;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=ugK/I2jm6hosIliO1h/SwXtreXevEmpmRafqXOhfv1Y=;
	b=jAC7VnX78GY9dORZcvd8Zat3acBgl6dpoLBw7wrukLS+CD5y92YiTU18v0w3UY7LW5dC
	 toySTg9BIdNbnxU+p/SBGSbcsCZSepwZJi86y28mcnybSDYk2ihBIgKIuft4xMsJ9g6fU
	 sbi6Hn2e41IhTJkRrLgpX6LzNHwyF1jzT5AdNkyBtqyTCp7U5IA+f93Uk54tvU2OHK+Xo
	 eQrVtq9yubboFMCbRt371EQVjA2fiimTNp2A9xt6LAuM6TUO2gdQP/Ifm9w3fJkG+8Xj5
	 9nRFyDKLBeRTB5K6n+rLbkgaJh0alIz7RcR0IWygCOo3NuuxOsPFztODneIBZTNU6sw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798814424;
	bh=ugK/I2jm6hosIliO1h/SwXtreXevEmpmRafqXOhfv1Y=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=jcdtndZ9GhL6SxZsUzUuLDFTIT9ivU/PrH3BaPT6PkC4cShlgW9od1iUbL/xgtSgb
	 GoTkwD2G6d5WEDsv0OLoXpaI5iOaFt8fkpYcQXZDlDKXOQQOLW4cygu4j4cXbSuhdn
	 gVZqWPDy1uhuUuhIETvrWhgvulpWjNCLxYI62P+dCn350V2RRzEw21hJr/6o+N0/El
	 E6Rgfmy/yGU1E4DPG0wKfDXPjayH0OcgB0xhkkNHkUHCnGc3JffBqXDw1/sf7QlYe4
	 RQbNvWp1Cs0hNDIdG4IVHSveR7dsmRIqjIGmPTDKtpxTz85+Cg/Qcg6XL/xtu/mgcA
	 EhMk1dqERqL6A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3EACB80C0B;
	Fri,  1 Jan 2027 14:40:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 930D7106
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 14:40:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 853D880C0B
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 14:40:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VkTstvVkbHK6 for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 14:40:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org AC03380BFF
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.5;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AC03380BFF
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 14:40:21 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPA id 9C5065FFC0;
 Fri,  1 Jan 2027 15:40:16 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Fri, 01 Jan 2027 15:40:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 15:40:16 +0100
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org, Giulio Benetti
 <giulio.benetti@benettiengineering.com>, Romain Naour
 <romain.naour@gmail.com>
In-Reply-To: <20270101111758.973766-1-thomas.petazzoni@bootlin.com>
References: <20270101111758.973766-1-thomas.petazzoni@bootlin.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <49f6b8a3959ff87165e0f2e6e8ab41d2@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/gcc: force -O1 for target libs on
 ARM Thumb2 with uClinux
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01/01/2027 12:17, Thomas Petazzoni via buildroot wrote:
> When building for an ARM Thumb2 no-MMU/uClinux target with
> BR2_OPTIMIZE_0, building libgcc fails with:
> 
>   ../../../libgcc/libgcc2.c:3011:1: error: r7 cannot be used in 'asm' 
> here
> 
> The CLEAR_INSN_CACHE() implementation in gcc/config/arm/uclinux-eabi.h
> uses register r7 in inline asm for the sys_cacheflush syscall number. 
> In
> Thumb2 mode, r7 is the hard frame pointer, and at -O0 the frame pointer
> is not omitted, which triggers the error in IRA.
> 
> This affects GCC 14, 15 and 16, as the macro is unchanged in all these
> versions. Fix it by forcing -O1 for target libraries when building for
> ARM Thumb2 uClinux with BR2_OPTIMIZE_0, which allows the frame pointer
> to be omitted. This applies to both gcc-initial and gcc-final.
> 
> This problem also exists in GCC 14, and therefore affects the 2025.02.x
> LTS branch, so this fix should be backported there.
> 
> Fixes: 
> https://autobuild.buildroot.org/results/5b63d5e170881e621369a5485e14ad0ae8be4d3c/
> Fixes: 
> https://autobuild.buildroot.org/results/149c50848392d5a6cb407e066f56dd94b0110dbf/
> Assisted-by: DeepSeek Flash Latest
> Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
