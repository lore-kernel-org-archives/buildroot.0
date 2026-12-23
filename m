Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F56606A31F
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 18:22:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dHyFAONe
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B9C1D8104B;
	Wed, 23 Dec 2026 18:22:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3p_IUQFAldMW; Wed, 23 Dec 2026 18:22:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E38F881025
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798050170;
	b=nMZMlBpUNVD2JSNlGQJafAwWxuxUHYZh666+cEhkSKBY1zAl9fSGYr1kbOWwhUBnxYgj
	 zsXkGeuAQgr0dFRIekqoKxOqA+WejekhgLakOqeWVRhIJQgBF0xMmUdkLkAO4Ax6I7F8+
	 NrUiKC4Y5JvPLzFzuUXxwFfEB2ctlgY2QhXyxynEdvucyoXBNuWPF1gTf4ouKHUH+tN/k
	 CJYsiAj14HEco5VtAaELyCiB9dnL08fCqFWGvoe0jZH7VeOdmfMukHG+LYEH8v7NkQxoW
	 tEV8PcECLI78MCXthVmYevjklFgFpBNU1kFSk3pX1/EUbu88j5i9AIpyWr2MyDiX6Qg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798050170;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=VPcj0IRRS3Sm5mw++d7H+gBRx90dEHEQXHTm7F+zLHQ=;
	b=jtAxX6S/1j9vloXsjotmpJQZcns7+0dWSsytHHQqYT/Nz0mIVlFFhQuYTBz+QlRLo7Z8
	 CrjqXYwDBvsTazOVzclAay/mbUSH3z056oHCz48FaZnQlKNy8ANimdEdmezCd7KPyUHB2
	 LeDsypm00bXMMd82u7ioK3MsYYssF96hyBvr6BirHf950X7oybuFGQEgMOAvPAbsFWpNY
	 lCBbyZrHLCvbw87tgHoPcDh2EvKdl5g61UmlKpLeqob8SJGvWvYYgHIam4dcNMGLtIr9L
	 nIPzXPeUvuE7e8fGHGv9gEUUk3BkEm0OIJF451Aa06po24wCQe4tElLpwdgF3bMDN5A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798050170;
	bh=VPcj0IRRS3Sm5mw++d7H+gBRx90dEHEQXHTm7F+zLHQ=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=dHyFAONe3NauhxBovUl+CCpo5tW2FeKT+HdTUHS4Br4zTvzTr4fQ8pU5yOw44ZsHp
	 HWodfVk4w0lXDilwXk2QgNp3YF3VYIKEQlCFHO6pLYPR5r2Urm6AEyhkmmCKQLzXRB
	 P1GG/ptDMKenlphTtF5fpsPWruPn49z/yvektTjdX7jiKKjmecpWI05QTmD8pXdrLM
	 L8gSl7jDu3y1ZU5YH8eVbtJIYR+wIv9c6qyLMj0Tz0VlWqjnG/kDfd9qG9Jidz8Ry8
	 4p+vF9b6th55Qetws8rZpER1MrxNt7Xa93mdQFZn/j+2Rf9SC4j5supzUIWgIuoSAj
	 tW1q0ZbPYwl5w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E38F881025;
	Wed, 23 Dec 2026 18:22:49 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D66D81A6
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 18:22:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BC80160B02
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 18:22:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MtWTfxkm7eOf for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 18:22:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 87F3B6071A
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.4;
 helo=smtp4-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [212.27.42.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 87F3B6071A
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 18:22:47 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPA id 20EA019F5AF;
 Wed, 23 Dec 2026 19:22:43 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Wed, 23 Dec 2026 19:22:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 19:22:43 +0100
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: buildroot@buildroot.org, bernd@kuhls.net
In-Reply-To: <20261223-tvh-114708-1-pepe.schlehofer@gmail.com>
References: <20261223-tvh-114708-1-pepe.schlehofer@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <a4b46b782230ab98c3e2a74335ddd2d2@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/tvheadend: security bump version to
 git 8174d3c0bf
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 23/12/2026 11:47, Josef Schlehofer wrote:
> Fixes a stack buffer overflow in the RTSP client of the IPTV input. A
> malicious server could trigger it with a long transport token in its
> answer to DESCRIBE (GHSA-mxhp-28f4-498r):
> 
> https://github.com/tvheadend/tvheadend/commit/1d8e8b9092776795221f4f5e6cac024c15129678
> 
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
