Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 257B2606A683
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 11:18:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hT0yU3zB
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id ED6336071E;
	Thu, 31 Dec 2026 11:18:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7tsyODHLYjj1; Thu, 31 Dec 2026 11:18:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 1EA4F6064C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798715890;
	b=rlO+Byy1Yc826gzLWlV7jQPmo9I2j8qzGVsdfk1K/vITVjszkdry3QXAT/1Z9kO5SHgY
	 OW8fb9I+W5thRJEwgv4o6rEnDFkrHPrpNpu+hej9xeTHSsJAReuX0z41t6cmnRb8v1bI3
	 Zuk6Fgoxo8cAf7EsHWWsoLWEKtmErZSz8zMR0VwYgo9pWJmhiIPUTIKbnCO0cAHzofSDH
	 mACsSgwPMd7oSpiB6kLPjIH3Shwpv4p81+7YMs5OYUVXtTQtScfp0J4ASryiV4F/Vi8nT
	 JIJLWf33Gc4w6iW1jxP7PcITqSwqlrG1LKcDw1cGRwXm+4ihThovqJBJGETi404qPBQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798715890;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=xNEP1lXZa8IAV0KBSecWV0LVOF3vLfKeOgfWjw1yW80=;
	b=eIudzfMg+bSLfFETYmLIMzYYAt80b+vK7YawL/FSHKjqBTzRHUBBTcc6njIv0+wtE1LD
	 p5/AQJwBpzdoFMuHnPafWSbHAyAHA76Ihyk0wd71ICE6rMByCvZYxhXX2NtlNwvdIE5Dp
	 Zpb+YmapBWpPsdEh2ZrCowVwSJU5Ej2/yCbJEXtBAj7jnrgf83lGSn7QUoiecoNEoCFSQ
	 B7dEbhEaZ+F+jGqs/VPcq6edqEE5porI0ZAtY18c8k/JUuog5usZ4cR8hs/PG0RkHGMUg
	 NtRBns15AqGhU5IoLTQNy+vdfYl6rwWcqTpEQHapjCa/64n5XkO6XtYZwXAM1uIgXBg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798715890;
	bh=xNEP1lXZa8IAV0KBSecWV0LVOF3vLfKeOgfWjw1yW80=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=hT0yU3zB0throD7A2LD5kLY9bDmXaaNCJCeoru4eEGv8yBpgaWnvSv5mjh5E0r8lM
	 N7D48ak8pQ9o5IyNAYyfPl3qk1n+Szn5pZViChl/oRZ0Q4kWy5PTb+SqhjdqwwzIKx
	 5nSsko2SLcF+LqytLLuYo3x4EVOCqqsN6hGQZ2aGr5Kn/geVsRh/KILMyY2aI0auLg
	 Zueo1fpm0DBUyTVceNMundSpEj0m2Lq4nILJ3rgZhGJIN5DqMTVdlPnJZasPHaclO7
	 AXa7D25kf0jnGWiJvQX3lY930BoXVS3eqq6mhQkwBLkBGxYG0DHwe+c5NmsJhxDlmm
	 NEB3fHmV9xpMQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1EA4F6064C;
	Thu, 31 Dec 2026 11:18:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 72160E2E
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 11:18:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 63AC14019B
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 11:18:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ffAHgUJwNauN for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 11:18:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 52E9140149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.4;
 helo=smtp4-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [212.27.42.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 52E9140149
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 11:18:07 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPA id 91ED719F5BE;
 Thu, 31 Dec 2026 12:18:02 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Thu, 31 Dec 2026 12:18:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 12:18:02 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
In-Reply-To: <20261230225342.2650317-1-yegorslists@googlemail.com>
References: <20261230225342.2650317-1-yegorslists@googlemail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <0e6e5e59c9c202319d6742cab3c158f1@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH v2] package/python-dialog3: fix
 SyntaxWarning for invalid escape sequence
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

On 30/12/2026 23:53, Yegor Yefremov wrote:
> Backport the upstream fix for the invalid "\s" escape sequence in a
> docstring, which Python >= 3.12 reports when byte-compiling dialog.py.
> 
> Affects 2024.08 and later.
> 
> Fixes: 76cd14167f5eb3ffe22e131ddbbecf9bc61f2ef1 ("package/python3: bump 
> python to 3.12.4")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
