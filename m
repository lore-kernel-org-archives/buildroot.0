Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2B66606A322
	for <buildroot@archiver.kernel.org>; Wed,  2 Dec 2026 20:48:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qmKSzi5/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9E6C550AC6;
	Wed,  2 Dec 2026 20:48:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tFks21Qw3UmF; Wed,  2 Dec 2026 20:48:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A59F450AC2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796244532;
	b=MMjYKLA7UQ6aHJiHpQNkY5p6GgKPCFuotgbDbsuKytZnivuEhTtSaF7Df6F32cK7+eZ5
	 noXjEsbhPsr9Q/n/rgs67rjNATwXh21a6f3NxOF7QESx5F+Oj/vigDICvtT/i+MR9MwXr
	 8dCZiQGw4tgPiov64vo1ffsPumhF7b1aqEDdvsa6Lbh9hkiCi0ABa0bmOg5z7KiDQMpyz
	 j7U2JoSoO6i0rXii8LBYKDqQMh7LEotuQjgC81QzfiUrL4JD5yNjTSxbvJHDwEqai8kT6
	 49JkTa4IPsctrOwwgP4b+EiyJWdWObVpIruLFUPzDPqnMgc0oSU/HK4Bph+7gHNz9qw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796244532;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=WIjrk3kqbQMJ275kma0EQuwEt6K1/poxKWaqjU0BS+w=;
	b=hn5O2cB5jD1bPZCRtWpJ5ZgsQEjYUHbH32dMWs1R7i1RKY6OJUmAhKxfsDkefqPXyBGJ
	 /UEAGNNUoljeRF/vsS0Ath+sN40FHP4vsqGIWLX9o02z2kdpVO5pQOzCA2Cb9ozcs3SZ0
	 1C4tN0o6STRFAUDbpnSvEqTLxoM6a5DUHnMhNULniyV0nbG2fm2LRt1l4qWZQQVIo0CWL
	 4L0sdKXPbpgf+ViqbxWRAI8pDuHuOXxHaFLxNERBqJIaRXbWp6okULgzaJhI/KAl/75L6
	 99EbaokTuVEkQbzgk3xM2xxNSouVhuxTWOwLv7RNfZbZWXMx6wMhcuPHkJ+i1RJlOqg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796244532;
	bh=WIjrk3kqbQMJ275kma0EQuwEt6K1/poxKWaqjU0BS+w=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=qmKSzi5/359KjCrWAE6iBlqNk6WZpmyQKvDn7lGSYFkX5CXTjMNDVtOUVb9z7IAfN
	 RacCk4MADIvpyymlVbL96kmtRmIQH3MhSfzw1lMxfHJ53H6ulRwIjJc6ylKrlkdaQQ
	 iBe5C34bczYCUWGjcuf/3dxoMspp5OrXLGeK6rTNIrPbwEwQEzHStelV3/rnMxpbQl
	 80KDqQJOTrmJ3CISEzN7vyh8myrx/eOsbX2y9DlWVf43//YRgO+Aa1zd4kXxhPt/ah
	 +RCpKgq9ATHfTOvaRtJSIdxRon9SjeNGCtLZDtTj1q1NB3cDfnR6CpWfhehbDGwZtL
	 ni0l92+3u818Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A59F450AC2;
	Wed,  2 Dec 2026 20:48:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 346DB39B
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 20:48:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2635E8591E
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 20:48:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AaQpkLuPRzaZ for <buildroot@buildroot.org>;
 Wed,  2 Dec 2026 20:48:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 28429858F0
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::11;
 helo=smtp2-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [IPv6:2a01:e0c:1:1599::11])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 28429858F0
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 20:48:49 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp2-g21.free.fr (Postfix) with ESMTPA id E9AAA2003C8;
 Wed,  2 Dec 2026 21:48:43 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Wed, 02 Dec 2026 21:48:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 02 Dec 2026 21:48:43 +0100
To: Maxime Leroy <maxime@leroys.fr>
Cc: buildroot@buildroot.org, Thomas Perale <thomas.perale@mind.be>, Vincent
 Jardin <vjardin@free.fr>
In-Reply-To: <20261201200218.3300504-1-maxime@leroys.fr>
References: <20261201200218.3300504-1-maxime@leroys.fr>
User-Agent: Webmail Free/1.6.22
Message-ID: <d09fb0888bc3c9e41b7ebe4a6664f18b@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/2] package/dpdk: build the unit tests when
 an application list is given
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01/12/2026 21:01, Maxime Leroy wrote:
> When BR2_PACKAGE_DPDK_APPS_LIST contains a list of applications, it is
> passed to DPDK as enable_apps, and only these applications are built.
> The unit tests are the "test" application, so they are not built even
> when BR2_PACKAGE_DPDK_TESTS is enabled, unless "test" is also in the
> list.
> 
> Add "test" to enable_apps when BR2_PACKAGE_DPDK_TESTS is enabled. A
> duplicate "test" entry is harmless, enable_apps is only used to check
> whether an application is in the list.
> 
> Fixes: 49e7a554f281 ("package/dpdk: make apps selectable")
> Signed-off-by: Maxime Leroy <maxime@leroys.fr>

Series applied to next, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
