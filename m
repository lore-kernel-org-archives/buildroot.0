Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A1D6606A6AB
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 11:13:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ohviX9p4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6B26580E7F;
	Tue,  1 Dec 2026 11:13:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z3esImPWu_3a; Tue,  1 Dec 2026 11:13:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AC7E880F28
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796123622;
	b=kYADvSrvvB8Gvyz6py3Slf5en4fly9FmyW1/sD3JUJmzwfmpbZdxgX9sw+kMIFBbVLEj
	 s3tcSYX5gzalkIE3vqN4AeOtXXasGGt/5GZkCzmuusuBwySzN+BWUTGXh3tdP9gcTCYdX
	 /wHGRer0wmSfyW6qkGogBPUgDLI6Ez8z5dX1YMvxq+mgYZhJfBXf7n0b3NyL+MQESWkJc
	 8z0fkVtjPcPEkGJG/GLVjFKZxqllwweTyuU5isCZ9fWnZrUjF+0fUYO/Xv+yIRutI3NIq
	 LzuWkqXtokTQeBUXO8LCLwf7CraRaM9mucm7CjSF++Eo2AtxM24qkkdfu+3rHPfD1fg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796123622;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=xu40K8bYxaxXWRiMFSR8Nrt/Qi+2p0nYwEiVF/YfTVo=;
	b=rmZ+qITUFIWJGw9fUVLCaZ5DgtDnYlMKj6zlxKm+Qe5jIsln0hGrC+aN+y+DLcwrqkbn
	 2o47BicyP3poFNS4f39Hwz0TuE1eHUOYpBWIpE9rb6b9a2z6bzQblsMXe86cMZL/Xkatd
	 jrwj/72Kq+E8BBY6hjX2LoylcEDR4LzXd18ZOekFS2u92M2PaLzijYzkmJEWH4hPZP5TD
	 qRHFXqJOymPnYwFJA/f8pMyXTI72tRHUiwHhM63ZrhnzpPA3ACCCEDbyX4s2yTNtvHACz
	 d+PfuPoJUXwmTtL8AlieXdMaCtKY6WN8U904EoAjgecIlMs9DAzaUGbfFRM3sWrVM5Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796123622;
	bh=xu40K8bYxaxXWRiMFSR8Nrt/Qi+2p0nYwEiVF/YfTVo=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=ohviX9p4YnnJ4CLV92X7fcGs+xZHI167GtJww4sgMjW/SsUVh9YIxzhRY/Gkss+0p
	 2rU1U01zhr5EqFgh5ogjvzxsaNpeJcPlWjP5JxlXF1KtICmpyfgR5YCU8whznAsEz6
	 /IbgY/fZmFUJxIfq8s1fUR6O/Y/36OmRsj0qZThAQ795iI52QRqEAoxxuCTEZ+vp0U
	 8U7SoTEWZpHS7i/I3EDvAHQG+RN0qu4PMwWa5+xxCllvP/c6nz9qDvTVQf0f7V+6ZI
	 mbJL8hmtY0B7/vv8j8Y9GQ69buGgHDqbaKeoGtz/1vYELW44ClIAs3y+kXW+o6LDTX
	 XhNRCioqn47fg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AC7E880F28;
	Tue,  1 Dec 2026 11:13:42 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 589FA373
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 11:13:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 568E180F28
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 11:13:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mcHgzOwRklzL for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 11:13:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3665080E7F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.3;
 helo=smtp3-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp3-g21.free.fr (smtp3-g21.free.fr [212.27.42.3])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3665080E7F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 11:13:38 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp3-g21.free.fr (Postfix) with ESMTPA id 70A4913F88D;
 Tue,  1 Dec 2026 12:13:35 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Tue, 01 Dec 2026 12:13:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 01 Dec 2026 12:13:35 +0100
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261201074609.18379-1-bernd@kuhls.net>
References: <20261201074609.18379-1-bernd@kuhls.net>
User-Agent: Webmail Free/1.6.22
Message-ID: <1819a5e21655a2c566601a0484aeb2ea@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/1] package/samba4: security bump version
 to 4.25.2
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

On 01/12/2026 08:46, Bernd Kuhls wrote:
> https://www.samba.org/samba/history/samba-4.25.2.html
> 
> Fixes CVE-2026-120377.
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
