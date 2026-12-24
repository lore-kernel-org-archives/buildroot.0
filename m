Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BAB2606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 14:04:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lnk+sw+C;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Z0lwJovs
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DDA0540B69;
	Thu, 24 Dec 2026 14:04:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z2Gj4aTbeaW3; Thu, 24 Dec 2026 14:04:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0201540719
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798121098;
	b=cZbbEI16n3kE7FhDvtPKi+FVMcspjbApdGr3WyTNwpRKijLv7b9hU9GGaaGPq+lWnUcT
	 t7YZkjvYC5CWotSjuV/7TJ4mbTn2UdO/6ITjodDH20V+fZV72kRblrhdCEmHr4aWFtCVJ
	 oZWcBP1brjlZLg+/gOWXdYwQR7MIUmKzgjfs8qGjY/SBmh8zuLRImVtgWEx3li3DFwBgN
	 O6hgqUzIYYkDr8/tbkfSiHtxbGOdFCz013/nkujgBUioyvfR4mwbHxQCxg1t3TSjoHX21
	 R7OAnQdlVyOHLRj64YAJ5qdVC6Uk1gdtiDN+/8K/Y5uRfPq1lXWRliBA+CrnQ9M+/Ew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798121098;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Mps5lMSes1KZD344YAJt6W8ncKUDFWZAtjqamqwgQiU=;
	b=cIDzSQX4Wpz4rJWf9L8WSWnHjf+9cEGxzfAyK7amhHKp4tW6KuGJf7mstI/Yr+ZGpZEl
	 4VujUNBILv+0FFmcidO+6vy7cG2QiiXVlWIa7GF7AIq2ORVJxtmZJTa2hG9Ix2U9oLwph
	 hOmZJ+H98AlhDrSdUv//LHJVrg7mGjDelVMAfOS76j0NIiNPHq7T2lmSmMLG94XCz7Pj4
	 6BKcQw5VVemegFnzukfHo9N15gELiRVczgRxz9+Skdr82KuZlviLxAbFx4+d+EhZUvRG0
	 uEbFFHB+GBMNKddWfoXx1TEeuyKFrbFPJs0LdlFPFSYz/PUP8uwOxeB0Y94r1WRXyMw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798121098;
	bh=Mps5lMSes1KZD344YAJt6W8ncKUDFWZAtjqamqwgQiU=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lnk+sw+C1JYvwMf7bjd0YNmfKflan87ohZ34OkDodl/NgSEc0JFOsvrF4G/wPlM3P
	 jpC8IJ9myK3tFgVlskBfiTBlYOuRgLlnykK5HX/3QfeTgvhUEA3SKeD+A0e9QMuJP5
	 ZL2v+zbA/yJOU1uS54nl5U9yg1U0bCdIYXRCtRCkYbEv17Vd3AFPasNn10ZJF9in7i
	 bs791JdLDx2GthG+0zhqhXdIHT54bx1HwzKbm7qcWRAAO0I5rodWdnqzzvjHDelMMn
	 QysjAU/HgVMRbxSow/I26u72hzXGoJqBEw2iaW7wR1jfMaopa1fXHJXlODH/M0Wh8X
	 fuM6MN4Et2fPw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0201540719;
	Thu, 24 Dec 2026 14:04:58 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id F270A75
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E46B880F46
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MW9YCamnwV0m for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 14:04:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 022F180DEA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Z0lwJovs
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 022F180DEA
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:55 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gjR9xOpJQiOfWgjR9xA8rb; Thu, 24 Dec 2026 15:04:55 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798121095; bh=n+2nHmkUVu9CEp7kNBX1qolQJcOiaAn0rcii6rdP20c=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Z0lwJovspE9+RWuVLLtq/bvj/0FlRIf6GbMhN6eJNc0allbFL/SSocul4hz1NL/ho
 SJ6N0PdEbvfoSA/1CNROeJT/1KwP9iYPW8bK01JkOM/MzSTsBDpZHNA+J5etmi/lKG
 fY2a9JrfyeUQ0HHKcy72rK6kdOTACZmVAmzAhenF6m+ew6hG/Y8BobLNJQjetyBgGI
 jO9zeDkDYEFBe/HObYh3m885IN5rEaVIHUVFm5tzSwVufuYgGMGBhNR+TGb8lZ2N+T
 lwUn+1fh+WvEDYowrHyj/p1jCianLl5TyvOcxx575yrmzRxqx8L/bPeN5+yebDqmax
 ALsv9lE50F4TQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261024191920.2149450-1-james.hilliard1@gmail.com>
References: <20261024191920.2149450-1-james.hilliard1@gmail.com>
Message-ID: <179812109561.3799525.11897883204918732923@benettiengineering.com>
Date: Thu, 24 Dec 2026 15:04:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPHAPssBO3fmTXJUS47haYQ6nF0K9q2wVGxF6b3bfPFgq04jYdkFi0jseBDUhBT/qVHoTWqdGW9uVfLsFIgHDdX3WswweVKvkt6iL7JDanSfUvy7//Xi
 oI5cg36Z61FUmMJPYPoY8wFY6rDCpsWwRwT6ofy6T0/tWqakS8HFWaq0v+BETlFAdk2iVpEqRaoHHIf1M1WFYrviYoHGK64gHxmAYEB0izn/KQ2y0A8cI2UD
 bbb6bVbaZPIfw7wGTcWD6nK2mnUTl4rAJreWIIXurFs=
Subject: Re: [Buildroot] [PATCH 1/3] package/python3: add sqlite support for
 the host variant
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi James and Waldemar,

> +ifeq ($(BR2_PACKAGE_HOST_PYTHON3_SQLITE),y)
> +HOST_PYTHON3_DEPENDENCIES += host-sqlite
> +else
> +HOST_PYTHON3_CONF_OPTS += --disable-sqlite3
> +endif

I enabled host-python-mypy with the series on master. Kconfig selected
HOST_PYTHON3_SQLITE and printvars included host-sqlite in
HOST_PYTHON3_DEPENDENCIES. I built host Python 3.15.3 and ran a query
against an in-memory SQLite database. It returned the expected result
using SQLite 3.55.0.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
