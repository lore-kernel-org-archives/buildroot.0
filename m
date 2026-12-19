Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19E09606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 22:09:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kR6Ws6In
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E0719811FD;
	Sat, 19 Dec 2026 22:09:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N51Qy3PR03oI; Sat, 19 Dec 2026 22:09:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 03687811F0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797718179;
	b=GkqKCtNqjD1gHCLrXWQSBInV2E8TFGCvF0kBSKpco9fPaFJcEs9Z5iIKK+RwJJPVPPms
	 P3X7IMPm3Z6GnKu+PujcX9a8wxKuBbYmWxraodhW6KgcLYL3sy5QZabrNzNAE+IuD4Kc5
	 9M2/oPszyoCnWVlniiencelEtpQTD9eXmzrxVGoQ+kMvQRVqR9qBNgchs3L1uGJgPOGGH
	 5cNZHd1Wo3dcXlqlyN015qT7dJj7DNmWtDypZ2Aycg8uX/GtON6riOPZiPxAaxl3z6E/S
	 L3V+GLiDgmy61ycXlU6DnXlqR6uSubXS7ifpyrLZ6NahsO/BRJKU7GVDC9sOSWIslIw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797718179;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=OU7ik4W8hAl1DPBsgw99qEtP4e3ULPYc8me5HiRdAOU=;
	b=sBF42+kuwdJjpGnuoMDDS2gwCFKiYo4oki8OL6MLWEQ8q8AzSMcKrq3y9iIvATdfOxVi
	 Ma6NabLYA1omRf8Qu/crfcdJBwSRYcg0RYGhIh/8wuAM1y+Aam8VG7OBTRfLYRvjfknwl
	 uChNLIH6Gq1n3T1L/eD+SUvUmHpQvuttfBEUcm4j6YKDhew3ersaMdHu21CvR4vZpPCxx
	 Qk63kivOOl6LUU3IufUilsfzXeKD+HAFuLWiAAT28xi8XNu8qDaAkfoFrQbCYHXA9dpxP
	 Wwfjse5/Ji6zC97dkXT5vQdjGrQnI2wmIwbx282DwraY3eoYHuzKGIn6EpnGcUEhanA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797718179;
	bh=OU7ik4W8hAl1DPBsgw99qEtP4e3ULPYc8me5HiRdAOU=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=kR6Ws6InjFYDkFNGRZ7g5Q+jNZqqOJOJ9iz1sRso+9CDeWMA7wV37o0W0rfl+qZDi
	 acEl2SfvYt+xpuqGdYigvnvI0v+aUygE9psXFlg9kZrbUF9EJKjxqyMIDd2J87mLIW
	 9/Iw8mTioLOqQRTIHiBsxFbz7FHgYDPwJqCfcvPSMgPeLTRmwWmRr9dP5Bcy4j8xX4
	 ixXnOLatJ5Igv4hpogK4UgvKq+dIRjDW18Tt1+dx3iAxT2sTEK/iwR7q6ttdySz2NB
	 FV6oY122Ha7NcSj6VhsD7MXDVZwIKcYD6JfLQ2ZiSUKMrxQ81+JiTL2K1eqh0O/Rzd
	 WzuGL0t6LJehw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 03687811F0;
	Sat, 19 Dec 2026 22:09:39 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 89FF91A6
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 22:09:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7BE1A6063F
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 22:09:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4fT__oxwsK2C for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 22:09:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C335860638
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.1;
 helo=smtp1-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [212.27.42.1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C335860638
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 22:09:35 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPA id 585EBB00535;
 Sat, 19 Dec 2026 23:09:32 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sat, 19 Dec 2026 23:09:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 23:09:32 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261212203027.2398330-1-yegorslists@googlemail.com>
References: <20261212203027.2398330-1-yegorslists@googlemail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <064192d460dfaf0e3c5093295a75d7fb@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/2] package/libubox: bump version to git
 859f7dc923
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

On 12/12/2026 21:30, Yegor Yefremov via buildroot wrote:
> This bump brings many fixes, among others:
> - integer overflows in the blob/blobmsg buffer handling,
>   blobmsg_parse(), __calloc_a(), ustream_vprintf(), jshn and the
>   usock timeout calculations;
> - use-after-free bugs in uloop (interval timers, signal watchers,
>   process callbacks) and kvlist;
> - input validation of udebug shared-memory and ring metadata;
> - no more alloca() on an attacker-controlled length in json_script.
> 
> It also adds the ustream free guard API (ustream_free_guard_set() and
> ustream_free_guard_check(), commit 17f527f "ustream: allow freeing the
> stream from within notify callbacks"), which current ustream-ssl
> requires, and installs a libubox.pc pkg-config file.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Series applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
