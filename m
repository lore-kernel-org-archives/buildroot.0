Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA1A4606A31F
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MNTWS1iy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=jHSOJYC6
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B7A4880F47;
	Sat, 26 Dec 2026 14:06:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4rxVjXLFk5oW; Sat, 26 Dec 2026 14:06:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D3A5080F45
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798293973;
	b=iZfUP2eqEaci1B2kfN21y0b9SziD8eFPi3cCoIwaYzNZo3LSB20kepw6ElIJP1k9HFQO
	 vhoqXsCWC4SytKst+EhhU123l8aelUNiTci5HJpSLSVwJrvSJhTRfVtqO23MYUTIS1frs
	 epJymjZxcokL26Vs4b/iX6AOtAMCY3tbZrPohkTx6P/b8N+3gxpQMx8cH0EI2tOzHnhBS
	 Sq4RK82sIYhttqcq7lK4GR+6lRqpzye/ZUtPfb/u0rB4BhedsdWE0/uKlDQnt2Nnds71c
	 brSZY3gzZsyrXFktV8Qww0kEjJgKKxvdSVc0GrPEpAiLzzzdm6czHymdTavxuBz7zSg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798293973;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=7MMGR6mVboHunQDMFeVLSBKtuXaC1StGPgSP9tNf+W4=;
	b=KNfWHR5XV+mDhYKhtelKZLCKBLAHGyJLS5uVFnmHKJ7IlMu2pXNy6NQr1PWlizU4GD0X
	 zH1g5PJj69dzlgjJCxLpE8BRZzyM9c3cgeFQBkDnEyElgS+uMpE+0kkJ+DeqPFQfJE78l
	 m7gYM3THIz6sxkc4ahDQfM1M5kNO7TTcp//uFoNsyOjm2PZzg7x3VRp2i8Fr8dHa0Weov
	 NJgbeG0AyFDDD114Et5zO/0n7kCCsc+n7fvN70JnFis5MRBfsGNDJXdQJsBBCfBkQRvdk
	 fryCcLgopGG7x8d4eBVuW4OtGO7Ktf9XfXSPqfiZUV77TXwsj0ydykUkbqzBS/CWMDQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798293972;
	bh=7MMGR6mVboHunQDMFeVLSBKtuXaC1StGPgSP9tNf+W4=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MNTWS1iyesLbezZL2YYGCdmhiwVkO49H5+vZCqQ3IrarhCOl1KulatzUr5/PTalas
	 Fy4yE6VAZP1RGwsdQTXxlZDsNFRyVe7eZYNwNZHNADjkfaL0w8aFObENYXLcQWM5QB
	 1TClzGXojnwWBYa/ch2dRNppuXxhQA6JY2bTCVIVlJ4rl8kpyoVVxzSMkxHShqu/sY
	 76XGLsiBbn6rQeScc9lu2v7J1O57JHeHnvzCHnEGQFJlbGpXFKUCZdTj9KwkMYJBUK
	 GZ6rEso9KVV0rsMjn5X6OpshJl86krb6/I47W/8Y9axy+ObogVryUxIbfdb5cLyShR
	 Zl190pDeQkrwg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D3A5080F45;
	Sat, 26 Dec 2026 14:06:12 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 851B01A6
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 75AE440A85
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ekk9L9mUsiIa for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:06:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 56A3840712
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=jHSOJYC6
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 56A3840712
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:07 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSPLx7Wa1ct6mhSPOxIJSi; Sat, 26 Dec 2026 15:06:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798293966; bh=HAmyj/6Ae8E21SYB0zroiu2n9oEINZUycjqqZ9owwY4=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=jHSOJYC6RDSLhkwXhkqPjzHAoqvc8ohAdz0iEitKQIhJmHeqf8y0U8pRxHQG4rB/0
 pOm784JEQA1SLDFhO3cQw2Abrefa6QPnXLs03OLaOiSbIep367jSToNG6yy4a+5kUG
 xi8eMollPUEqHpWg4AczD2cQKlAZZdHo2bKScP4FLAmkXFfvvbpU8HGsOr1wmKlrR1
 28njocxgtMk49ZFlI1nlwaqMXeS4sS7QZjnaV4K/rgI5AdgCUuxXvOkwKRiNOQhTHq
 MalAt6oelgNsOB0vVUkc18fiNElOHWW1bNldb9TKonUWudy2oIWsQzShnXtAuJrsah
 4g1XqYbvnps5A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: florian.fainelli@broadcom.com
Cc: buildroot@buildroot.org
In-Reply-To: <20261028213744.511429-2-florian.fainelli@broadcom.com>
References: <20261028213744.511429-1-florian.fainelli@broadcom.com>
 <20261028213744.511429-2-florian.fainelli@broadcom.com>
Date: Sat, 26 Dec 2026 15:06:06 +0100
Message-ID: <179829396623.3112765.11967594456581136021@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBCGWR+TO26Em1y1+7Hxt5/h3b1e1LWHvrVegnacdbWseZnBz8p5CqCk0tzhryFXns/BK6nZmw5uKnOext1LV3I/spPp+upjFcIzM1Svwd606QIeJc//
 CodKHRkJjWtVa/J96wdX0oJyLFzIk5MUUmp7Ca5rc9Gal6uiLgvuZQ21c5CxXuQ7ko7ttA/hsJdDxGxIFxBou+0okK/M0XkSoEUvOI9zkPUgbVaRRGnGpWQw
 Kyv6rWHK0xMtn0q16gPSVlTJWZIvaeYWvMnyLVV3GOUxBzcx7chDBuPdLq9sg7i2
Subject: Re: [Buildroot] [PATCH v2 01/23] package: prepare removal of
 <pkg>_DIR
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Florian,

> +$(2)_TARGET_DIRCLEAN =		$$($(2)_BUILDDIR)/.stamp_dircleaned

I tried btop-dirclean with a buildroot-build directory inside a
temporary package directory. After the full series only buildroot-build
was removed. The extracted tree survives, so the next build can reuse
stale sources. Keeping the package root for this stamp removed the whole
directory in my test.

    $(2)_TARGET_DIRCLEAN = $$($(2)_DIR)/.stamp_dircleaned

On 02/23 (infra: introduce a global SRC_DIR variable)

> +SRC_DIR := $(BASE_DIR)/build

Could we introduce SRC_DIR before the stamp rules in 01/23? I applied
the patches one by one. After 01/23, printvars had no SRC_DIR and the
new pattern rules already used it. After 02/23 it expanded to
output/build. Moving this assignment earlier would avoid depending on
the intermediate make rules.

On 03/23 (package: fix <pkg>_SRCDIR and <pkg>_BUILDDIR values)

> +$(2)_SRCSUBDIR = $$($(2)_SRCDIR)/$$($(2)_SUBDIR)

libtool is a useful test for the order here. I ran libtool-extract after
each of the first three patches. The first two put .stamp_extracted
under libltdl. This one moves it back to the package root and triggers
extraction again. Could we move the split between SRCDIR and SRCSUBDIR
into the patch that changes the stamps?

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
