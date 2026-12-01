Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6E61606A322
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 22:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FEfjSU+B
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 82F7D408B6;
	Tue,  1 Dec 2026 22:29:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PhVghnjf6_yp; Tue,  1 Dec 2026 22:28:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B7F49408AB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796164139;
	b=fQmBrqPvubjUjIq8fAVyz2oBIfzkcjybGbpIoThXo0SsG8qKu4yrlGUV4T6rtaVu2XFv
	 Xv4Lk+ZGBWzg6YyJzwQYbp9HIBcba09c6ZAD97Phl+yqo2OIbI4i0637vFhrfxWma+DWv
	 PoEIUtU/no5b4zLBsmGpTROcg7GxOh4LxJkuJeIVh+3ax5OgpgMWIbrnI0hX+rt9f8V/D
	 LqekBH+zexTf61mlJAMukhfQAYfVlmv4RNO5C287kf4pq0WNAI0vpVyV9gh/RiQwj7pms
	 0YqhRdQM2krHUClI0gl/o4n/NXMnK2jQPILpeilFJdjW7a5xf2UgHiCVxrClIjfD42w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796164139;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=JcXwVMHOFa/SFs5JuQ2XhkmunTsNqYH7nTagPos1gg0=;
	b=XRcc66FBwZoa48jA/bGv875puNdiE4UzZ60gkAlO2VRuKsvTFf1wOPJ4Bq8ED4q+xXZG
	 4ThmQi4m9pMt3sIbWrzfElSVJuzwH3/L6r2f2D0M7mOtqboGZ1V+6zsQLyX/AInOCHdRJ
	 AmKUZXMGAThpf1wc8H8PBP6oDiRGmmLGqVCqzz598AmdL9OgRWjzC6aa2aid1cPUMQmMh
	 HWiYrgfkAiInCZbi8ZcujgGzICGt8hhs2s9B3HJxoZ9m5cXZG2u7Mg9REyXUY0L0Uxz+m
	 OJJfcWutowrtkBP4QJZkmr+DI7vPzhIUotQ9bgL2ab0d+q8p6oQMQ/9g0nZqQ1vovMw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796164139;
	bh=JcXwVMHOFa/SFs5JuQ2XhkmunTsNqYH7nTagPos1gg0=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=FEfjSU+ByY1FdklVWipmkr9EV4mlW0O4FlKwTrK9xFuVoNeKvycxoX+3/hShUMR6V
	 DyQ8WzDlNfKUWlaF47bE5pA5vp9mErPznHJkOnrLRbJ02t/zjwgThXoRkIpK04iGCL
	 6Mrh0gXyw66ooVTIOIwQOsL3umF6R8nW9fUPfhus5yy7WJ2PNtWAtgaFRSQR+1Vm/S
	 Ly43ALmdxn8Wgd9a6Af69X15Rdt2+3upn96DtTZTtJBQuWf/aR/IaBOiPef8i2gsZq
	 KqcuW2T+I3JT0IxeykYvXCXrWHYJpuU7KN7YY1R0Dhva2lkAeBYkb4nPXR7qHm41Kf
	 UDCI8de6JW+mA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B7F49408AB;
	Tue,  1 Dec 2026 22:28:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8FEA2AFC
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:28:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 75B814038B
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:28:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NXwIhQzWAWG2 for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 22:28:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 98DD24008A
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::11;
 helo=smtp2-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [IPv6:2a01:e0c:1:1599::11])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 98DD24008A
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:28:56 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp2-g21.free.fr (Postfix) with ESMTPA id 917042003BE;
 Tue,  1 Dec 2026 23:28:53 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Tue, 01 Dec 2026 23:28:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 01 Dec 2026 23:28:53 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261201020116.1873731-44-james.hilliard1@gmail.com>
References: <20261201020116.1873731-44-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <a52fa5831419de208f39cbca55b8533f@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-semver: security bump to
 version 3.2.0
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

On 01/12/2026 03:00, James Hilliard wrote:
> Fix CVE-2026-140095: limit work when parsing untrusted version
> strings. Select the unicodedata module used to compare numeric
> identifiers.
> 
> https://github.com/python-semver/python-semver/security/advisories/GHSA-3qgw-g8j9-rcg4
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
