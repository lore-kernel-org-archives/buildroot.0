Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3ED9606A32D
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 18:11:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UhcvK10j
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AEBAB60B45;
	Thu, 10 Dec 2026 18:11:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KltaSvTb2dEP; Thu, 10 Dec 2026 18:11:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B235860B36
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796926264;
	b=Zjb7MJj10mzzq3IEAePEZYFYZEhWGncuAOgA7m4arKmS4/ddls0Nfpxy91T+H6qnvBqT
	 iVD+1GvWaELRo9W3PM8dejaAMV9LuGj0tT6cpx+hL/PJwM5Et4bp3OBp2vmk0pNRms0cX
	 ebNxPr9EMu858dV8RYSe4X1dMv/594MTjM349c0Ot5NORGN1GDwyrLXNtosKuhyD1lUSu
	 WWS9Oy1M/q1xrXYZ52b4aEaA18daD5TCykEmF3Cob0qLaNumGUdy7T9jawKEi8en46/9x
	 cz4Y2YzfxaCYNdSBfN6e1GZKuEw+a4J8dM87t+hDRLF+tomLkPcP/isop+b0lcMjRYQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796926264;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=rNUUUqhbXxt6np2prfwSFiHQAXRUpoPAD7/ybhUG5ro=;
	b=I8lAG3KKwbDFjBoB1YQKMXsozP2yXG+bCFxs6Zv+2tgHlrZn3Q3LAS1xY9HySMPluoy9
	 13zDtC6v7Ttw6OhzFrdA4+8Imf7vaPe19ymPG67cdty6d9Ov0wH8iwdDxovOwwDLvG/oc
	 yAXyNRUTQH+KrrBqyVMGycvqtUKHMvu3J+g7DIRv/hts4dAKC30zUxbnHT1OYLfHn5REx
	 9NCbGFNJ6l/oYwM/9owHMitumJYKMQ2i2y5sYC4HGBkbWaLCc5MdTT4nA1bOp6u4PD/sG
	 bfuEzJy5XPXdc4YdATmDKFTA19y2Ur4frcfC8way/xV6MD1ABVFoALhMJ/NXdbMGgMw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796926264;
	bh=rNUUUqhbXxt6np2prfwSFiHQAXRUpoPAD7/ybhUG5ro=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=UhcvK10jnXW7suo3dGxq/8Tv1AlFbM3n+CG2tbNdruc9TXNSen0t156I1YN4HwwVJ
	 fqi6QLBnCwXsmvm3TqPbhPbsMkNr0ZTQNc1RoOdVpOagWjLwTep6fg7lWZbhAmx22h
	 jg0hqGsGrXgNx8hnLQ3j7mC/pFLQSdTny8DoJ0xmxi1jiV7ZC8AtdRJHtdQMoZZGcO
	 j8i0HSifN8aar+cJSaTwsipUD41bMkwMjc4C+BUmaZE/1iEPJSnIPTiePD/zgpwJDk
	 Yg/IvHu5TcnXkoGL/TRky+SNhK/1V6bpYONYAI9GE45mboGFRf3yGrcEgkLDs0wadP
	 y5fO06pg6qSzQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B235860B36;
	Thu, 10 Dec 2026 18:11:04 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 611D1426
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 18:11:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 47298820B4
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 18:11:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J0JMpfzR9RQj for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 18:11:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1DC13820A8
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::10;
 helo=smtp1-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [IPv6:2a01:e0c:1:1599::10])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1DC13820A8
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 18:11:01 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPA id C85ADB0054E;
 Thu, 10 Dec 2026 19:10:57 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Thu, 10 Dec 2026 19:10:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 19:10:57 +0100
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261209214837.3967289-1-bernd@kuhls.net>
References: <20261209214837.3967289-1-bernd@kuhls.net>
User-Agent: Webmail Free/1.6.22
Message-ID: <daa5afaac03206baa94c1135b89aa077@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/1] package/dropbear: security bump version
 to 2026.95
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

On 09/12/2026 22:48, Bernd Kuhls wrote:
> https://matt.ucc.asn.au/dropbear/CHANGES
> 
> Fixes CVE-2026-146431 and other security bugs.
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
