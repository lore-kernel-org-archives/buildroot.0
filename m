Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A55606A31F
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 22:51:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=naTDXFc5
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D4FC260651;
	Fri, 25 Dec 2026 22:51:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QTUxvo_i6EsC; Fri, 25 Dec 2026 22:51:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DA6756063F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798239081;
	b=ix0k7fw0C1ETyUrGfvR0WCfUdMM9NqaSzas2slHIHmOoT40pLOH9P5u8jZgV0TWQ36Jb
	 aX70DS5bh5DFyDGCtojHCRocJRoJZetSwka3E2aQXlFSaEt38idMHnZceqagRUzurxQkK
	 N21shfpxM1YRdpv6E7YObQdQ/CXIhfKE3QRilmT/r+HINWZW44TL8OeCcH7V77o0OCln5
	 i8MTHu9PdSbuu1dbuVMew4olGW4n9B2ib4BMz/bl8RXtjLDYazfxC0jh7OxRv/T7QQXuQ
	 C8sE6OVrPj2JIx70Vj+TW+8gwfK5UvJaWoWqsHGijdIyvD+wb5ZmSJ34O4/2C31vjOA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798239081;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:X-Provags-ID:UI-OutboundReport:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=xB2794n8DOrwpZLCjojgnNkLvXrY30qt633DRMgQejA=;
	b=SNR88IVoNXDf8XOs5nt4HyV/tGfhqLUWTFNORjZmAPUKMPdSSM3dZxbM12N+bOEA/Bfd
	 SpbzlDt0X0EEa2F8JudjB1AcUJTk99WS5fAZm43a6u/IaG194l1XgEhu4kn0eiLx8Z0tk
	 rf+vR7ZeU4Zml+jkGZDDC2HiD//33oxI3Nf5yhhO5bWWRJt9AJXJnMLlt0NbMmgDVYaaW
	 8aRjQAcQJ6ztPqmcz77IX2d62/WSYE7RuMmXAC2VzM+ZBjYpdSq93PU+e0kIhWdc/UaYB
	 u1xYbWlgVqXBHtnWgWUXmAq0MMm9rSS527VfpjuO6SNMZo6AxUa6PgT/1oGLJtvraQg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798239080;
	bh=xB2794n8DOrwpZLCjojgnNkLvXrY30qt633DRMgQejA=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=naTDXFc5qxmagShCiuAlIepU/6HrwHwUM2msYL5foLSoC7khXlauc/O+wKHoIgQws
	 AFierSM6lAaBVMoA3biCDBPeoRXFSlxePrN/Nw0YcDmVyAjtu6sGX7c0PShgcneAtb
	 KI9oNtdaEEaT90cqru2SKdbwERH+yGlaO5pP8snnw0lmG9ZbgCD4z4ic6wmZ2pNiPv
	 jYkUO/uNbgnG6GKxOOYZHgLPmi9z9soUQiIgZTpuuXCOVuHn00QLW73cp25rK00SUL
	 lgQb5GsDW6Ablat4UvUwznnBvQ6Ym0JvPtrOaWNyy4gtWf2TP9TEOmQEwEM5ybnAe3
	 HoAGt+2mw0gug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DA6756063F;
	Fri, 25 Dec 2026 22:51:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5165D43
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:51:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 37507400A9
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:51:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d7L1IK9Yg4JP for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 22:51:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 397EC40042
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.22;
 helo=mout.gmx.net; envelope-from=and@gmx.li; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 397EC40042
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:51:16 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1798239073; mf=PGFuZEBnbXgubGk+;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.li;
 s=s31663417:rsa-sha256:TNBj0EuyGinwUuLHg636pfjZovyb
 gFADRJN7IukT69Zmiml8+pQjp7CArRm9eIkVKAXSXVqR8/slrKn8eho+TOtr251yEioYMdtmTJh
 E9KpO2SoQFPCL76z423AK4rGH//QmAPV+CryXewkb5olXHh1cziFkDEyQkpqbfjCU2jk8jAyyZe
 joY6/MXwZBPn+yDApRWpE65MLjJr89irqDh4y9k36BqtlYQYYlsEMyU/spK9hI7obVZ3uIMCiVE
 VXmtzTDtXOdD3GR1h+OVyHXzsAq+1VsTx0xCrzYa2gLQgL9P9G7EGBo6Qwpuyq94MhOO2FzNhb+
 7C8eeMAg3i7Klg==;
Message-Instance: m=1; h=sha256: 0y0gfcodFj24mXDDCd5TanwZ9o0ObFArMF+qc5p2PpE=:
 UhogrKPT1fMG4Yp7ZOOkH4mfQBX6lgqb2/q8A+DVYBw=, sha512:
 xsvWup0zGVE1tOgmZymDL2kk4/e2UwTGRKj3wLW8NIiY/rExGlqm1GI621LNyHt6eLgYiLlnIpJkXCLqbVPNgQ==:
 noNnf1/E3K/TwwK004ObQYkLO080xtRHsJD2qRVmH/syxYOxWzc4ZJkyVTLNe+VJofaRHhMo/rg+sOUXMw2odA==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MIwz4-1xw0tO0Uqw-00Tz6M; Fri, 25
 Dec 2026 23:51:12 +0100
Message-ID: <78bbeda0-a208-450f-a696-109871bbccda@gmx.li>
Date: Fri, 25 Dec 2026 23:51:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org
References: <20261225182204.10120-1-and@gmx.li> <ay7Xa6W74AWcO6ZB@windsurf>
Content-Language: de-DE, en-US
In-Reply-To: <ay7Xa6W74AWcO6ZB@windsurf>
X-Provags-ID: V03:K1:Oyjh4+mANvWJnmXx0FnVddA4rVbUge+AYbPlfYMQoTyX7FXVp5g
 Khn6tTY8j+I1ncUFyWeInrNhQ2FU6CHetO3wK+9aqpsSz4MOGSq7XfkezLLnr7G2rir3R0O
 674AmYJ26s/fH6/gNGzL3BnIxT7FjExfP44P8JDGdZzG2dkL8F4Adj3AeRAkiPeDMiGI4Gc
 d1toUtTNdFTVvL5UAG2nQ==
UI-OutboundReport: notjunk:1;M01:P0:KqL7hn4+yWc=;cZvFKlWpULGJspHAli8rIMJS15i
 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
Subject: Re: [Buildroot] [PATCH/next v4 1/1] package/cryptsetup: add argon2
 implementation choice
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Andreas via buildroot <buildroot@buildroot.org>
Reply-To: Andreas <and@gmx.li>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 25.12.26 um 21:55 schrieb Thomas Petazzoni:

> On Fri, Dec 25, 2026 at 06:22:04PM +0000, Andreas Mohr via buildroot wrote:
>> Support argon2 implementation choice for less dependency and lightweight builds.
> Could you provide some numbers? libargon2 has no dependency, it's a
> generic-package, so it doesn't even need to build anything in terms of
> build system.
>
> So what is the actual motivation for this? Do you see a sizable size
> difference? Build-time difference? Performance difference?

Freedom of choice (if the build framework of the relevant packages 
supports it natively; cryptsetup does).

Less required package dependency, less code audit.

Less compile dependency.

Optimize for size (for those who prioritize saving space).

Buildroot 2026.11, uclibc, cryptsetup 2.8.9, x86_64-v3, static, stripped:

817640 cryptsetup-none
834024 cryptsetup-internal_optimized
842216 cryptsetup-libargon2

> Indeed, we generally try to avoid using bundled libraries, so there
> must be a strong argument/justification for us to use a bundled
> library, and even more so to provide the choice between bundled and
> unbundled.

The default is libargon2, so there is no paradigm shift if Buildroot has 
an vanilla external library over package-bundled external library rule.

Improve Buildroot by providing more options for common and uncommon use 
cases.

>
>> diff --git a/package/cryptsetup/Config.in b/package/cryptsetup/Config.in
>> index 50fa2540ad..90e2fa4f09 100644
>> --- a/package/cryptsetup/Config.in
>> +++ b/package/cryptsetup/Config.in
>> @@ -10,13 +10,38 @@ config BR2_PACKAGE_CRYPTSETUP
>>   	select BR2_PACKAGE_UTIL_LINUX_LIBUUID
>>   	select BR2_PACKAGE_UTIL_LINUX_LIBBLKID
>>   	select BR2_PACKAGE_JSON_C
>> -	select BR2_PACKAGE_LIBARGON2
>>   	help
>>   	  This tool helps manipulate dm-crypt and luks partitions for
>>   	  on-disk encryption.
>>   
>>   	  https://gitlab.com/cryptsetup/cryptsetup
>>   
>> +if BR2_PACKAGE_CRYPTSETUP
>> +
>> +choice
>> +	prompt "argon2 support"
>> +	default BR2_PACKAGE_CRYPTSETUP_SUPPORT_ARGON2_SYSTEM
>> +	help
>> +	  Use cryptsetup internal reference implementation to save space on embedded systems.
>> +
>> +config BR2_PACKAGE_CRYPTSETUP_SUPPORT_ARGON2_SYSTEM
>> +	bool "system library (default)"
>> +	select BR2_PACKAGE_LIBARGON2
>> +
>> +config BR2_PACKAGE_CRYPTSETUP_SUPPORT_ARGON2_INTERNAL
>> +	bool "internal reference implementation"
>> +
>> +config BR2_PACKAGE_CRYPTSETUP_SUPPORT_ARGON2_INTERNAL_OPTIMIZE
>> +	bool "internal optimized implementation"
>> +	depends on BR2_X86_CPU_HAS_SSE2
>> +
>> +config BR2_PACKAGE_CRYPTSETUP_SUPPORT_ARGON2_NONE
>> +	bool "none (not recommended for LUKS2)"
> So apparently, libargon2 could be made an optional dependency, so that
> would perhaps be relevant, i.e:
>
> - Drop select BR2_PACKAGE_LIBARGON2
>
> - In the .mk file, put:
>
> ifeq ($(BR2_PACKAGE_LIBARGON2),y)
> CRYPTSETUP_DEPENDENCIES += libargon2
> CRYPTSETUP_CONF_OPTS += --enable-libargon2
> else
> CRYPTSETUP_CONF_OPTS += --disable-libargon2 --with-luks2-pbkdf=pbkdf2
> endif
>
> Thanks!
>
> Thomas
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
