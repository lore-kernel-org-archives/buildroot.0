Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB9B606A325
	for <buildroot@archiver.kernel.org>; Sun, 29 Nov 2026 20:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HhZmwmWH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5E15980BC0;
	Sun, 29 Nov 2026 20:45:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kWpG6IQeQeUT; Sun, 29 Nov 2026 20:45:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 57C1580BB2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795985116;
	b=NYqJQj4QoauXkO9fGyEO8zj45abjA/RrJeaPYPGS4LGdf0WpxSAoUicY4Hc5TK0Mc/dG
	 ZPxi0Ai14rRG3rsN67w8Q3QOWojsmuhzVKh7CmtKYdWLf+bUvrHGQONmkAE2f0sDBBbp8
	 W3YLV0Ryxsak6I+nw4SFg1fHT0xZ3B1+mEpx3MrqRbSW8VBclEE9HgnkxDIl1WLWQM0LR
	 Vn4ZpiBDjxckaHe1jpEY3UgbhMR8Z+uT8QoQAXdfdRcfoN1BYxQN2U0MtAw9TfaUjC1MU
	 7bMVRUEzaQlEvRSKXUPvFb0aH9iqRoBCcOEtR2eRIK5fTltHpSrhfWF4Z1rWvpnJPng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795985116;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=9grDJOiyIYdgcs8IbwxeKuMgDlJ39hZ18hO1Kv/4sfk=;
	b=HpaOHOxlboCFJ70QZ9zAEvHWMWxSUh+D9d/Dzo3yrnT7ZyCFYO3Ldfgl+MnIo0nIc5mB
	 THhhD1y501Ve98x1hghV6SgNuh8fAx8NnQHK49rSY+v9pZY4cX9EC+8G3jg7kSG0h+CY5
	 U2YFFBJL0cvGhkMiNfBWC1TfiwBz8bLFzqgnjuSxvqMlqAEVPSZKrvNHCQSlZ1hqEWD1h
	 20jNTylgEZlF/I4mOAahEvVDmlTteOSIOpsGL0vatFxgKzc5ASvMXEhFzLrgb/PYs+NJ0
	 u3MYdWa1zWE2CqcVIkAY5yQFIDwxOd7P1wHisnNFB60+BxecQeQBCJtodG+joCQkV1Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1795985116;
	bh=9grDJOiyIYdgcs8IbwxeKuMgDlJ39hZ18hO1Kv/4sfk=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=HhZmwmWHbl+Afu1cNROKw2qgn1Y5zsOvHYoQp1yRdFWEpoRSvGjAOzGS43P2l8Ftj
	 l49z8YMaC4s1kY1mISPoI0vE9PPQ3UdIb2zfCMPovJIP+ESRwuUF4WWMguwd0sErxM
	 zwYOqiyPHuS4rspBvU99pso8NdoqzWgX4MIwz7zex0HG0YWrgJJYStvMpGBrpzvVwL
	 Zhy4uIJK6e0Ne69Vjc9sOAZW+6a3toGseT/udqbkkvTdVL92q83izT4+qEoL1AJJLW
	 g744k5J0dOcEzSUOpSWJc590DiQV2TO8YEejFXHRDrkHR7dHcmUF0PkUI99F+llZq+
	 wtQ3q1gyMfvPA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 57C1580BB2;
	Sun, 29 Nov 2026 20:45:16 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 07B4DD1
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 20:45:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E198240592
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 20:45:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U1xhYqMOeH-O for <buildroot@buildroot.org>;
 Sun, 29 Nov 2026 20:45:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 307CA4058A
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::15;
 helo=smtp6-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [IPv6:2a01:e0c:1:1599::15])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 307CA4058A
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 20:45:12 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp6-g21.free.fr (Postfix) with ESMTPA id 0CDBB780333;
 Sun, 29 Nov 2026 21:45:00 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 29 Nov 2026 21:45:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 29 Nov 2026 21:45:00 +0100
To: Fengwei Tan <tfx2001@outlook.com>
Cc: buildroot@buildroot.org, Fabio Estevam <festevam@gmail.com>, Fabrice
 Fontaine <fontaine.fabrice@gmail.com>, Gregory Dymarek
 <gregd72002@gmail.com>, Hiroshi Kawashima <kei-k@ca2.so-net.ne.jp>,
 "Wojciech M . Zabolotny" <wzab01@gmail.com>, Woodrow Douglass
 <wdouglass@carnegierobotics.com>
In-Reply-To: <MEUP300MB00453EE8BA4493D9AA174817B5412@MEUP300MB0045.AUSP300.PROD.OUTLOOK.COM>
References: <MEUP300MB00454F7593FD1E072AB8FDABB5412@MEUP300MB0045.AUSP300.PROD.OUTLOOK.COM>
 <MEUP300MB00453EE8BA4493D9AA174817B5412@MEUP300MB0045.AUSP300.PROD.OUTLOOK.COM>
User-Agent: Webmail Free/1.6.22
Message-ID: <b0b6c3c15ff167d26c9c7013a740ae7e@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH v2 01/14] package/libnice: bump to version
 0.1.24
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

On 27/11/2026 16:14, Fengwei Tan wrote:
> Update the COPYING hash following the addition of an SPDX license
> identifier:
> https://gitlab.freedesktop.org/libnice/libnice/-/commit/a04e4a05ab9cfc5fe257d9d06c43488f057956f5
> 
> Update LIBNICE_LICENSE to match the upstream SPDX declaration.
> 
> Changelog:
> https://gitlab.freedesktop.org/libnice/libnice/-/blob/0.1.24/NEWS
> 
> Signed-off-by: Fengwei Tan <tfx2001@outlook.com>

Series applied to next, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
