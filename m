Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C688F606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:59:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LzADP6g0
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A043B60C0F;
	Thu, 24 Dec 2026 10:59:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JoE6dRIvPD3A; Thu, 24 Dec 2026 10:59:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8025660B6D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798109964;
	b=Xr/n44NKqyX1LJXiEaiblrhd1Eehjlqni7KMu6pMzUgK64UpIBbZCd/tuWGK/RV09m11
	 jURJ9K8jY1FmWR+RjzBr2OmdvbOX65TaOmZ8Pg89uBxnJKxm88LDf8DKMw04pNKLRzLyD
	 Y0V8FPI4J6VQCft4iTxV6izMU0SnbBPOXkU20ylZyow7cdp8eViCx4QZzURnDUYGEx1j4
	 7ehZdiI1HAq9IY8FfLvU0AkAPZJr0bH5JYvZs2wXW+Dwm4PS3bF+/2TkU4FGPvvuMB3k3
	 j5FGTlqHkHe9kJOxPACpCF8HMwZxiv70yV3eoKat4iA5zGoh6zsgNXLQs9xNcN0wZlg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109964;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=UQpCXZwy8pp7fZnbaQxJxwf3KA0eZRjrybGkKMToQqc=;
	b=Pu7442UHOUPMLvgbbHkjcCtCMqA6wGFpNhPvqMnBopXo0Gv6D7RMWcGoml7lWzSbl4CV
	 qcg4dqp1KFDr1kDKaRdr2KJnD753Dkgng2I4tiejWNHaOi4BKrdf5oEuyEfQ0g6Jzv7hn
	 noO82E2kgha8az/bXKpYsLa7W0Yq7ieIdGwjKb6HzJlyfd0dkq+YvNQbz0LgBwU5bnLz7
	 niESndUR8g/R89Sut0bLkszVs9II5tSL7GwWw2Q++KGJsCCm+9ySEAHReWzOMhgJf5gwI
	 IPnX45RWr1gC8ghbyhQ6iDvTdpIbsv5ZEE21O4VwYhRMIQ5CwlF+H5IqA6vWxsqyNDw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798109964;
	bh=UQpCXZwy8pp7fZnbaQxJxwf3KA0eZRjrybGkKMToQqc=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=LzADP6g0RgK2dAQTifMLcudAwmveDLYKrvlciq+qJ4VIzC5mHlbPnojR2F9ds26ep
	 BbGwPyzETByDvmGwPXdyI4rzKwAgetUgmnnj1WVG0H0jQcXMYVvX8g1I8pho0Kf21K
	 G00aJaWsH++MBGQuTv7QuUn4QZvtvBmb0Yq/5HdKwCjvupCejux75PY+JvKPVXVlkU
	 77GqqCSUHReQuA6t2Btj46SoMSyiSZ7Dj+nBcz7UM/dcren2Sn6isPQ/jylVF/rAar
	 spsRbx07ZUSxMN2qL27HsuJVK6YkOhC4LoqiPLUzgfLv+6RqsAlBuCM9f8mKY9NyJ4
	 euo8KgFA0LWjw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8025660B6D;
	Thu, 24 Dec 2026 10:59:24 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A5189D35
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:59:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7EBFE40D95
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:59:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cWzVkZH8isfR for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:59:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A993C40D7B
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com
 [IPv6:2a00:1450:4864:20::336])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A993C40D7B
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:59:19 +0000 (UTC)
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bdbc3dd062so19956305e9.0
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 02:59:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798109958; x=1798714758;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=RdhaM8it+EETosVO8t+l+quAmB583vVGAEq7jUJnyfE=;
 b=w4lmK7ml1IvgmznXPzE/umybp4xJj3bFoP0i/TYINEBWDJ35hPFoT7AWyQ65aTLIXZ
 coSPKweUY7xxnpK7Kw77hDDrkPUxu6OcLqipRjjlbk4+ZvCpq5ZgLulSi7DnZlHVPySQ
 6aQ2/gt+r+0Hs3oHP761IEPgNhLLgs7CgJOPOJ2XpFAFGztphmJrcob1BL1+hCt6O9Ds
 JZexZ9eN8BOdqKMUZBbkE29v7Gq1wdD8ZPDgB1PVN+csLF0YUcnoW1ZGv20g2VTTXsKV
 jbpS9dJJnIcAhxqiww6zOEVHrNRypdeygKaK8IqcejNZpwvOSQSc3v5gvaSjLGNkkiEv
 Zecw==
X-Gm-Message-State: AB4q+uFS0pXt1DQp4KUg0CHMOpfzzmnkRRDQfy1c4oCul6mxgRnM75h4
 lJg11iiugFZCZS6GTFLr2s6B2TnRZTknPTrX5xA9HqGSjsYKahOiQohhMGOsKqkroZkKj4KXSHv
 XIMc2s2Y=
X-Gm-Gg: AZFdTZd4YwE9qSj7pxS+EXGZiahaBovBnOi05JAnDcG12dR8VH5/U6yiMEzCWgdP7Sb
 p1VHP/mogcxtEHFQ9OUbtMnTOUj37zOJHvhEGuKQf2tb0qHxYzjLrZZOmNxGTpXnvtif9NGfhdE
 zSrEXdcAPPN+eiXtnX827e5v2/hpgQiB6HNPhf/5Sd6/cZW3dG+4OgHBPqOflJoC40vqpDkzeQN
 V0fkY4R+/6tPxXMSl2qNfV754meUlrp9dFj7wdiW4uVC8r4y29uu2pKnpOsyJOd4DRrSK3gmSbO
 MlJraU2OkkRjZs/sg1WtavyaokyJ/4Nc8/1FU7cdzOFDNjDEm8qPFBZedCOIE6xg439CLMNw0hH
 UzwIFcN1KBL1NwsnnNp7q/flVp32TQRuRpFWGy1cStSbfz8JVGN381KoYlDjkvYffNSRzVoQrw9
 TDGyQ1ziuIUOv417GwD5HX4/v5Fkb4Ru9NXxSgOjNHufJ5s1FStOUoW1gwV1UJMi5Ue0/7mK1D0
 qn35HWBQMdyNqst2lRwX8XA6wKVmgyIXyMCfSkIgC3Zk2Id7CLYQpbK5LwswucM1GXovGw0WwWH
 RpUbw7V8C1wyb0tQU7SFK9czlRstmWK7QFipR/Ib1Jua/ieOFns5SOQk+sjQjSe4lNUoG1MKqA=
 =
X-Received: by 2002:a05:600c:4e02:b0:4bc:3399:c9a6 with SMTP id
 5b1f17b1804b1-4bdcf8bfbb0mr166928235e9.16.1798109958297; 
 Thu, 24 Dec 2026 02:59:18 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcf88c139sm188936715e9.9.2026.12.24.02.59.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 02:59:18 -0800 (PST)
To: buildroot@buildroot.org,
	Titouan Christophe <titouan.christophe@mind.be>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Thu, 24 Dec 2026 11:59:15 +0100
Message-ID: <20261224105917.689923-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221164433.282865-1-titouan.christophe@mind.be>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH for 2025.02.x] package/samba4: bump to
 v4.24.11
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Rapha=C3=ABl_M=C3=A9lotte_via_buildroot?=
 <buildroot@buildroot.org>
Reply-To: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> This fixes the following vulnerabilities:
> 
> CVE-2026-151236: talloc array functions truncate large element counts to
>                  32 bits
> CVE-2026-135115: Local privilege escalation via ncalrpc_as_system
> CVE-2026-125632: Unauthenticated heap disclosure in the svcctl RPC service
> CVE-2026-125636: Samba AD DC checks userAccountControl as a decimal value
>                  but stores it as octal or hexadecimal, allowing a domain
>                  takeover
> CVE-2026-135112: Samba AD DC checks only the first of several
>                  primaryGroupID values in a modify request, allowing a
>                  domain takeover
> CVE-2026-142144: Samba AD DC numeric attribute OIDs allow duplicate
>                  objectClass elements in an LDAP add request, allowing a
>                  domain takeover
> CVE-2026-142146: Samba AD DC paged LDAP searches with numeric attribute
>                  OIDs use freed memory
> CVE-2026-142145: Samba AD DC frees a running search while it replaces
>                  extended DNs in a modify request
> CVE-2026-142149: Anonymous LDAP search request causes a double free in the
>                  AD DC LDAP server
> CVE-2026-120375: Unauthenticated clients can make AD DC services allocate
>                  up to 256 MB per connection
> CVE-2026-135113: Pre-authentication heap overflow in the AD DC LDAP server
> CVE-2026-142147: Heap overflow in the Heimdal KDC while decoding the
>                  transited field of a ticket
> CVE-2026-154253: Heap overflow in the Heimdal Unicode string preparation,
>                  reachable through PKINIT
> CVE-2026-154254: Heimdal interprets Kerberos addresses from the network as
>                  internal structures with pointers
> CVE-2026-154252: Legacy PKINIT requests of the Heimdal KDC can be
>                  redirected to another service
> 
> See the release notes: https://www.samba.org/samba/history/samba-4.24.11.html
> 
> (atlernative to commit 870235c83c52a337060ec5f65c6cff389a5e6d23)
> Signed-off-by: Titouan Christophe <titouan.christophe@mind.be>

Applied to 2025.02.x. Thanks

> ---
>  package/samba4/samba4.hash | 4 ++--
>  package/samba4/samba4.mk   | 2 +-
>  2 files changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/package/samba4/samba4.hash b/package/samba4/samba4.hash
> index 823e968cdf..1bf3378088 100644
> --- a/package/samba4/samba4.hash
> +++ b/package/samba4/samba4.hash
> @@ -1,4 +1,4 @@
>  # Locally calculated after checking pgp signature
> -# https://download.samba.org/pub/samba/stable/samba-4.24.10.tar.asc
> -sha256  73e4347dc8cda4614a883b62a8988b53acde4d208f3d7a008f31d847f7fe0071  samba-4.24.10.tar.gz
> +# https://download.samba.org/pub/samba/stable/samba-4.24.11.tar.asc
> +sha256  0b8b35538014ba122fb016c4f7e1833a0aedd81108ea2234a2866fd1d8ec3968  samba-4.24.11.tar.gz
>  sha256  8ceb4b9ee5adedde47b31e975c1d90c73ad27b6b165a1dcd80c7c545eb65b903  COPYING
> diff --git a/package/samba4/samba4.mk b/package/samba4/samba4.mk
> index 0d2ca34bab..b1d1564800 100644
> --- a/package/samba4/samba4.mk
> +++ b/package/samba4/samba4.mk
> @@ -4,7 +4,7 @@
>  #
>  ################################################################################
>  
> -SAMBA4_VERSION = 4.24.10
> +SAMBA4_VERSION = 4.24.11
>  SAMBA4_SITE = https://download.samba.org/pub/samba/stable
>  SAMBA4_SOURCE = samba-$(SAMBA4_VERSION).tar.gz
>  SAMBA4_INSTALL_STAGING = YES
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
