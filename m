Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FCA7606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 13:56:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=j4G1Sp/u
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6C91B406D8;
	Fri, 25 Dec 2026 13:56:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v1grhWln-OWJ; Fri, 25 Dec 2026 13:56:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 86D3B406E1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798207006;
	b=PUSHEVhjY7sfkok6wVoEicJrV4oOZMpBuEWovqzKAPfWwJ1GN0GJkTRmckxEn5SXVfuR
	 qxRQZa0FuyOZmZ5ijIux8gPw5g/0gZ+HGPzZ3jMBnmyvmV5isfyy9KTMaEEmhMoCxmzvb
	 zU7nQ3USjwb2QodSMcQXR0EoH5pNL+6kN0+eN4G5HCG3ebGsuLDNb6mrAQqWdwg2BjHKV
	 7FXLd4XB9CIeLVnCF4VASPwoGPxsA8cerUIwZIvGV9wuxhrRnvDHJ7jXCYexUfww39N55
	 KkiHvXfmK8JO76m0vXzdHnOa2wstgDCZCx+sjyrPZVTm68ExcAoP4kck4sWILYWsl5w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798207006;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=ivpqkJYrcj16bojPDyyNaCBAoni2RUw9XGEvTpUZKsA=;
	b=o6jAm1R+0tqWHADhR7MjF9CHoz4j3uC/ND9G6PChsyUc5otk+CgAJnsvV+bjEfKw/L2C
	 lm/fD99xJkWI7s0oPlHv06it/tienyZ8AsPaxoVUcvNnUfzxnjUG0Lpqvyx6X2T05KmWH
	 oNlqVSpI70TKR06QST8TyMQm1pseJyvnqRXBgZaSt2QZP1bJkQr3NZuxaWrlz5lhdIsyz
	 rrJWvA4+uFFv3j4cMhg9mmmOL9uAHIHu29wUssAU7J/yXdGvcfLEtE8z9xcecObrZmfh3
	 a/a7I4v58HA6uXa9K0ztzcstHxT9LDN4t3RdLPfl6vcWIvhliidXKn+RmLccrafBQuw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798207006;
	bh=ivpqkJYrcj16bojPDyyNaCBAoni2RUw9XGEvTpUZKsA=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=j4G1Sp/uCcwOIMd4G1pGuQGEwlC7w7g6/u8iDO2FzhjvzszWj354Eu8ZiM4l4yvRP
	 +QSIW1vVC51hdAKb6H2MykXXCK3F37QjKXubmg+wE6jFBFTy+CGXBGmFXo1Lg9Wwas
	 bxfv8YKT4+utgauEhEmdtQMfTdBgKgMty67rhg9lWzZMDpA44G6t1PIkrxoGLwHymU
	 TlKSc04RWV0dwC18fdm9L/3CX+vdNjmoyuWju+C69MVVextR6SYTtDsh829lRiVMBf
	 kRKhHu/Mbp+eoHNydPXPNhd9IzCTEiIhl28LyRA4xU3HXYw1A6HOU3LYRDXRAmXx+k
	 PTU2dDAlKcIhw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 86D3B406E1;
	Fri, 25 Dec 2026 13:56:46 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1C720266
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:56:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1A5F66063E
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:56:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xc-6rHsy6n1X for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 13:56:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 3D33D605D6
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3D33D605D6
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:56:41 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id EC6BE1A1C08;
 Fri, 25 Dec 2026 13:56:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id B33F6602EC;
 Fri, 25 Dec 2026 13:56:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 5376911550051; Fri, 25 Dec 2026 14:56:37 +0100 (CET)
Date: Fri, 25 Dec 2026 14:56:37 +0100
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: buildroot@buildroot.org, Bernd Kuhls <bernd@kuhls.net>
Message-ID: <ay52EIXfb96jf1pI@windsurf>
References: <20261225002730.34852-1-pepe.schlehofer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261225002730.34852-1-pepe.schlehofer@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/uhttpd: security bump version to
 git 93b05e0b65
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

On Fri, Dec 25, 2026 at 01:27:30AM +0100, Josef Schlehofer wrote:
> Fixes the following security issues:
> 
> - CVE-2026-55612, CVE-2026-55613, CVE-2026-55614, CVE-2026-158325:
>   HTTP request smuggling
> - CVE-2026-102338, CVE-2026-158309: memory exhaustion
> - CVE-2026-158308: out-of-bounds write in POST /ubus/call
> - CVE-2026-158925: connections are never freed after /ubus/subscribe
> - GHSA-788h-w5m4-j5xv: heap corruption in the ubus list method, which
>   allows remote code execution
> - GHSA-3xm4-mpqv-q3wr: crash in the parser of chunked requests
> - GHSA-p2hf-3hpj-hfpc: unfinished requests block all scripts
> - GHSA-8m22-f4hp-hpp4: out-of-bounds read in the ubus list method
> 
> It also fixes a crash on aarch64 that came with the libubox bump in
> commit 815bf082f0. uhttpd died as soon as more script requests came at
> once than it runs in parallel, which is three by default.
> 
> HTTP Basic Auth now also covers the Lua and ubus URL prefixes.
> 
> The hash of uhttpd.h changed because of the code in it, the license
> text is the same.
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
