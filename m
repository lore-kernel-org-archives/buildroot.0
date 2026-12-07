Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EA12606A31D
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 17:56:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PbDoHPOr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E07BF80F2F;
	Mon,  7 Dec 2026 17:56:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r8dg7mYcOsjS; Mon,  7 Dec 2026 17:56:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F1DAA80F22
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796666211;
	b=a0DL/6FJNWrABp8sGuMj9g9gSlMWR58o3Z8/kBOba1ERVeYkHxXpQxTI+983zmtFbZMV
	 15/3mlv1S5v2Vog5hFzUusEGNxtYxXnj2rFKPi8EL7Xt23TuMPYvtMHWWnYdlYMV6sbEY
	 0jC3uu6mYmlCXXV9hvycZPDevSVT+hd8S/RLE7rTMNxjqfl/1UvVFcyQiSJvsoSC8AyZS
	 asgHnbp+mlJmO+VLhlPtzh5DoOPlqR2XsJje1Ao6cRFz1ni9oru/1CYjfSHlRGlWnyava
	 WAtSr6mZxIhKgVY+UmfGZqWNeYCM10SwYErS/cK+aEgr4yf5mYz+6xFj57O2sXRsOxA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796666211;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=AnbXYGIKJuX1e22TjZ+Vww0jE0FF6ZGuc5LaSUjb0nA=;
	b=Aq1S1TpU82nOOPmTE/gdCtmeAGPX0Bb/n9picTlxFKwssDsuuP5O483zUzNsblUnCcMs
	 QCULebJrsJO0Wr+nZK3RZIGgjRtMJaRUjyc9inpRvxJIT7Mbwr7CoyibU+eYjj7y9MNUg
	 jGTPCaQ9gV85Pd7a+Jw4UmZ9xnsrsUb5h26eAYoCe5cfgat/bgEChyim7p3EDXuiA7qSY
	 N+otWDw9wiUikwLmncAr2LzuC+y/tO4ybp5T3Rb3r1D3CcW6treQHTHXywxU7gL4bSaYA
	 nLyH0h/1rQtgU76kwZbD6WUzJj2ycp09tkwMlsLmC/6WCRXeezYDKCfyv+CCnIkQRaA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796666211;
	bh=AnbXYGIKJuX1e22TjZ+Vww0jE0FF6ZGuc5LaSUjb0nA=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=PbDoHPOrF2QuNFx3PYjBKX2sJrhDFkSPlg54XTkC+2FFsfnp1Oy80Gjv48UpJI892
	 YsELc33lYuYtSYkg1s8CLhQZTSdJL/BzfJbLtrkD/flay88Txk/NKlBi6priUd0iwi
	 1FHpRSj6eh1aQgIeVsGOmQsCBH/KuUIolAoXn2q+qSDh/LR2JYfqpHcd3iG7LCDn/6
	 79pEbzvwHjXCQvsnxc/OacUO7YAye+dVdASwNIF1QCQsX5/y5fM5ubIf4ximZBxMtK
	 VtwMGCB5q9RXmNlG9RoA2/85lkCXNLLC+vZ3vis94lmZ/HTJJuRvqH/P5ix7/yBIUR
	 539mpHM4KW7zA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F1DAA80F22;
	Mon,  7 Dec 2026 17:56:50 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7D8E025C
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 17:56:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6F1EE60619
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 17:56:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u5F_ZZrrQyBL for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 17:56:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 410E2605F1
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::12;
 helo=smtp3-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp3-g21.free.fr (smtp3-g21.free.fr [IPv6:2a01:e0c:1:1599::12])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 410E2605F1
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 17:56:46 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp3-g21.free.fr (Postfix) with ESMTPA id 3C46B13F89C;
 Mon,  7 Dec 2026 18:56:37 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Mon, 07 Dec 2026 18:56:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 07 Dec 2026 18:56:37 +0100
To: Marcus Hoffmann <buildroot@bubu1.eu>
Cc: buildroot@buildroot.org, Manuel Diener <manuel.diener@oss.othermo.de>,
 Thomas Perale <thomas.perale@mind.be>, James Hilliard
 <james.hilliard1@gmail.com>, Oli Vogt <oli.vogt.pub01@gmail.com>, Marcus
 Hoffmann <bubu@bubu1.eu>
In-Reply-To: <20261207115817.455168-1-buildroot@bubu1.eu>
References: <20261207115817.455168-1-buildroot@bubu1.eu>
User-Agent: Webmail Free/1.6.22
Message-ID: <a1f6e8507edef9004a736b33427033cc@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-django: security bump to
 version 6.1.4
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

On 07/12/2026 12:58, Marcus Hoffmann via buildroot wrote:
> Fixes the following security issues:
> - CVE-2026-124827: server-side file-write via RasterField assignment.
> - CVE-2026-132092: potential SQL injection in range and in lookups.
> - CVE-2026-115868: potential cross-site scripting in the
>   truncatechars_html filter.
> - CVE-2026-125673: cache poisoning via dot segments in request paths.
> - CVE-2026-119642: information leakage in admin changelist via "pk"
>   alias for OneToOneField.
> - CVE-2026-127929: information leakage in admin changelist via reverse
>   relations.
> - CVE-2026-132809: heap buffer overflow in OGRGeometry.wkb.
> 
> Full release notes:
> https://docs.djangoproject.com/en/6.1/releases/6.1.4/
> 
> Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
