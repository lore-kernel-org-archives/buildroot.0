Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B53B606A320
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 21:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZrkcrRKZ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E17DA606E1;
	Mon, 30 Nov 2026 21:18:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xdo0XwIZULgH; Mon, 30 Nov 2026 21:18:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BC7E060706
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796073536;
	b=prIFIQEyABtOdXSnNX86P1HyjH7DdIe/htUd05ofDRsYCbH2URNF4SGRp3JnIrPk3lXK
	 5Kyyk9kHHI/b9k9xtQWbE0Kjuaivverpow9dok9EjzBOXxqVTm3TT2/4/LGCldthOIgH0
	 1fv0MEtzSbLj1jMJ67GOIO+uspJDb+A2rDm8Eqj2un0gqI9jsXDzkcTEwndnhJ3+wSjDG
	 vOKlVWKFRZ7x04XPJJxcv+4EpAOgO6rzbJ9ymKlfpZn8QQjbJUTYA6+FMNBI4+3dqQH8X
	 5JNZR1Q33D+zpxNQKIM8e2kpS+8Y80Kap4VhyFb62QbPuNwTAthd5aCyP+ESx7QmGyA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796073536;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=Ay78GeZu0r1dKjLYOtnNfkCqdl4YfRSJ9hW5oq7s8BU=;
	b=WxYCSG8lLIsqyAPEET7vRPq1Fbb8drxERZ/3dMWv6VNMFzbFYpH6hhBzak23J2oaYl+u
	 e+kkx5QmsU6QXnVO+jI2auTsk4jNJ0wxwatkOMDSeDY/67Qk+yST7C61KJVShA1L903aw
	 oqjywkN765IpBh19CuoFQxTzADkRvGLP/KOAStMQ3Vo8LgD0wAnG0dweOeqrhNl3/C1ke
	 fQ34wJrvpe0sKzD2vP7HW34uhQpXtjFXH1//a2RZohb+kB6Fp2d1XqLEV9kD1yHTpbbp+
	 +LGgELXw6105vLR+awEUOwdbLUBDrINUJAG910JBHFmZCvpE5ampGXq1TGj8HO7Fd5Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796073536;
	bh=Ay78GeZu0r1dKjLYOtnNfkCqdl4YfRSJ9hW5oq7s8BU=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=ZrkcrRKZgsan1baMhHRDVnyw0vFMyW1DlkWJnhBti7jakeM+SgzsPt07cfyt+Kppm
	 dqWtxOEcdtuS8ayE/aIZVhlxKM1bDoaZ1DK15ozk+LTpG4icXjpVDP3y6iV+1nOGoC
	 t3XlajHGUJxakvQkDr4iDuQEAzCAS9yXp/5zjyjE/JwWslgOURd++nmLle7/wj1MvZ
	 dHIEmM0TbkFwx0j8TOIObosJ1Z9fJ9MgvYvsEMLTRvtsWV17c5u2rJGpS/grnM/SOk
	 DpOxaqQ3oU5A6Xn5G6zIL1sUQY8s+8rNa9VSLB6Bhbzug2dLSrsDPFrSmWTqFRnIwQ
	 t9IpUD7VB2Utw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BC7E060706;
	Mon, 30 Nov 2026 21:18:56 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4B4D9325
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 21:18:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3CF1D40728
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 21:18:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4pJq9pXXndoU for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 21:18:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C690940706
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::10;
 helo=smtp1-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [IPv6:2a01:e0c:1:1599::10])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C690940706
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 21:18:52 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPA id 5C7A3B0053D;
 Mon, 30 Nov 2026 22:18:49 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Mon, 30 Nov 2026 22:18:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 30 Nov 2026 22:18:49 +0100
To: Michael Fischer <mf@go-sys.de>
Cc: buildroot@buildroot.org
In-Reply-To: <20261130090808.18549-1-mf@go-sys.de>
References: <20261130090808.18549-1-mf@go-sys.de>
User-Agent: Webmail Free/1.6.22
Message-ID: <1cfcd1f2cb979e9cfcb4e43e9683f214@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/sdl3: bump version to 3.4.20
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

On 30/11/2026 10:08, Michael Fischer via buildroot wrote:
> Stable bugfix release:
> https://github.com/libsdl-org/SDL/releases/tag/release-3.4.20
> 
> Signed-off-by: Michael Fischer <mf@go-sys.de>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
