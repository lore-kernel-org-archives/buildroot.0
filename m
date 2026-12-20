Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A829606A31A
	for <buildroot@archiver.kernel.org>; Sun, 20 Dec 2026 17:43:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dKBkqmJl
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EEBDB60638;
	Sun, 20 Dec 2026 17:43:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KxtrLU96hzoY; Sun, 20 Dec 2026 17:43:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 18A5760621
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797788600;
	b=AAZhL5T0x4rTLuT3J9nhNRtcI3SGMT/D6tXnB8Czw+0AK3K4P5lfKwi1H3W2Ooskmw73
	 zTYWS+pf2K9kyP8PirrDzDW/lv04OshVbJco8hhTeYv1llUPa3HLJlQMwDFiPXbtLdqAx
	 bznSbfpGXn8BlByQvgnhK1DluaydvO23G0qq+pl8BE9mUDsRhjGIFohBKVm2Um4SaVybH
	 wmIl/QpADEfnJxmML2gFE0QmYUByp9Oz31ECoTmlKLfHuV6+hd3L4gxgZOLS26IGGRcfe
	 gnFHihNyycjgjM2NF0Vy9XzVi1o+Ak5DcrPR0c7uKiDpQwnU0iQEfv1j6Xv7zEudErg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797788600;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=lzBb9uV2B4+A5g6PnN+XjX+Ku/LHCxbMQWfqdBFeZL8=;
	b=Y9D3aXADjHtghkKRNv/ON1OY9FV7bajW3b2KnGlgpjyK5nsL1Wm3tFkTFhsXOciDPG6N
	 uswXHY0GmzMgD5UKYSDZouk8DEvhlAhzcUpGFyXEcg6CtHzZdJVgtWjXki25BMK7c1FvG
	 D0cE4FtOc5JNSaNx+JwklsXWZPRUx+WfNGHhvQZC1/XZXXlu80a10cJRm0XIRtS0ZahyG
	 D6sdJPb/iU/ICtduxmnWyduR0byOO+hngbmZbhWzQV6NLVFOVGojMFT/iwmgupZFq8vPs
	 6if6xaSVz8IWiANO+yqfz3bV/h/3WoDcHXE4bHPWGw/Gs4P85eqdzjK7/cL4zioD3cw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797788600;
	bh=lzBb9uV2B4+A5g6PnN+XjX+Ku/LHCxbMQWfqdBFeZL8=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=dKBkqmJlmXVVdc7PABJspU7s+IMGkmRw5qsvrSAxg9/Rgw4a5kFHrkJvkL9WPR/Y4
	 SzYVr9/F4WuL2o68YAFigfupXMwDumMEfOqe4PASL10+TGqWiENPVMT/bL6jbqZ0hO
	 +S34jjruoRNzQeAKM6X8YN5/xxXSlCBCeuCU3aFZq36ZJ4uxjWPlQAlxAcl7+iBjyf
	 OhcHWfdfJmakXPEAK/D4qnC+HXAGY4nveiv4Xx8ediXyiIpvbm86MrwawJbzGepz0W
	 WlI5BmSvlKzf2vEbMoMP62zg2812XKKYbAektsc2NDPIfRrYFg5T1vKchssNYmgY3Y
	 JNRc1xWLfcZ/Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 18A5760621;
	Sun, 20 Dec 2026 17:43:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B48A3F3
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 17:43:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A534A60615
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 17:43:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YkJKCCLLT1GR for <buildroot@buildroot.org>;
 Sun, 20 Dec 2026 17:43:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 06EAD6060E
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::11;
 helo=smtp2-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [IPv6:2a01:e0c:1:1599::11])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 06EAD6060E
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 17:43:16 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp2-g21.free.fr (Postfix) with ESMTPA id C8B6E2003D0;
 Sun, 20 Dec 2026 18:43:13 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 20 Dec 2026 18:43:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 18:43:13 +0100
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261209185028.3937852-1-bernd@kuhls.net>
References: <20261209185028.3937852-1-bernd@kuhls.net>
User-Agent: Webmail Free/1.6.22
Message-ID: <752c1c8106313b9ca08ff56f66a331c4@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/1] package/spandsp: bump version to 3.1.2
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09/12/2026 19:50, Bernd Kuhls wrote:
> https://github.com/freeswitch/spandsp/releases/tag/v3.1.2
> https://github.com/freeswitch/spandsp/compare/v3.1.1...v3.1.2
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
