Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BECE606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:26:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VaVZZgfN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3FF554072B;
	Sun, 13 Dec 2026 21:26:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Qtv2A-lie8pe; Sun, 13 Dec 2026 21:26:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 79F0B4070A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797197183;
	b=HOoe1Vhg8shB7y2gRQ1UkhGdP0mY0OnvmoqhdrPdQcSf2Hi4zPSbiN9xNTXRXBvq97fP
	 2VyultH0YfuPqnTOl7o1QbxFlf0DcyBozKRgPFncu3AxVVA+EsZqbMsnV6+Tqun1awuth
	 OdxxkCdliF/UEuQxzmGyHFeI+I7Hg2tLK+tjCiR86pEHpEAtPyH8XVKcA/Ij09pPXDtwN
	 DVteAuM01kRPkwo4CZbGokJGVuhtDKAtsyg9N9Wrzaao9e5W5DKj1CbzFx4ov9G606tnU
	 KQfUV4PB/MozZn3CikJwQjIlxmQ2hQbR41IL+3HV5LSeRPEXM1UnBqe0BuhNi4+ylRw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797197183;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	b=WNCwMYoI9/DRyQc7vmGKM6e0ALEmu4c6947xw8Zs3p6ODiu4BYE7bK5+41KfPIukq7bW
	 O+yxf/Z6eI1QN/5Eb16ITkf7dDHnny6K12ndZ46+mxQrPmMHP7paN0lXGGwHwRslhQZ2x
	 kiop6pwSwK8IKbQzYnzrxlFP4etaB4PFP7QapZYZXdd7O475RPvd3lp3LlmUpxO/8eFEJ
	 yZJiaufh0nx+zt153fDOskZ2BtProjTuxiABRhegfMFfPXzhcYtkwuL0mE497WME392UQ
	 /Dk+EWk6uF/eVIWUvTjW9uHMl4i8sktA/vAUiKtjepJrstl3zIZ+yOYG9tXkHupVjSA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797197183;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=VaVZZgfNp5YoFXQ1MW0E1xwWhEbiK+vtMGi7fYfDstKEW9LktyumHbZkcS8vVi193
	 LVdYxlWKpbiNw5YDVwNUuNjLqzCHMOpFbMJ2Fp6dDEoBskHDyFdjKjsjPpNo6vpCn9
	 6FIbmON4M6rZ3OKfbZswUJpzm2EZJBUtUsPCX2EgRUowRRTMpfur6zoxGXrCL1NX7N
	 /+q8n38jib0LFBh1XjTA6heb0PpdNsZNF8wp4FR/iNYzGU5DwuhUSX1XNxtH3Qerf0
	 Z0wUPJJEUvv7KSiETLBzR+vB5agAUzfLGkrzfEW5fBDj2vRtMtrIuxMCdSpswZn/ZJ
	 Y2lxZBFP44Nig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 79F0B4070A;
	Sun, 13 Dec 2026 21:26:23 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9EAF3372
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:26:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8504360677
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:26:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rhmyzuCxuYlH for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:26:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DCD006063F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.6;
 helo=smtp6-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [212.27.42.6])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DCD006063F
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:26:20 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp6-g21.free.fr (Postfix) with ESMTPA id 25674780333;
 Sun, 13 Dec 2026 22:26:18 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:26:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:26:18 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261210223840.3536640-25-james.hilliard1@gmail.com>
References: <20261210223840.3536640-25-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <c2c202551d2794342b49123fd47e5ed4@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-pysmi: bump to version 2.0.1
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

On 10/12/2026 23:37, James Hilliard wrote:
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
