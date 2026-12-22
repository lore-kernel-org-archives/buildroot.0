Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78253606A336
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 17:46:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=S5PPZ0pf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=eF+4d/FC
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 10B2360816;
	Tue, 22 Dec 2026 17:46:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DeHQKLsKkvVw; Tue, 22 Dec 2026 17:46:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A5AC460A9D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797961576;
	b=BLrdNwrvBrPrlG8sBY1WnkBr2lZ2P5yyNT5nJveOTfLZfJKkEsJbrQIaRyZ/FPj8Fwpa
	 iQs3/qtHv9dNNjOnyTikgempl3tWmkXaOi5Dk8x3czbFTUMY/xRt16zj/lyjsMNgw8nO+
	 EWJTLKmpkUx51EVMG9OjI7NWGQ6qWzpxA1W4gCTOiiKidPrUuGDy8n4Z34hG9mvcRzR1y
	 p0xsx11m58gd/For4olWlloR/71rV2XG0AoBnQWXbADCKSMQkPuPKXb/sZpcb4R4T0Q3A
	 aBsIqwbxHyQHf8q7E9XLvnMcT8WwIFLfImDyuubrLBrcfeygXqdY119FvpCz7u3zzbQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797961576;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ObYjpzQlEWUxfyyvBpUSbdZB6bNe1aJWedRjYl/xcgE=;
	b=jT70eQX22Luoy28Q5JRkxZn119LEbvNn5GypusfPfwBIMxJ+XEsllAF93zv9KBha1SgE
	 PtAz/Hf9f4Z9qjOJJBbaFVboCb5aXjZF5T9qZ4p70QI/jq0dobG+/XYDgMU3PTwTsGW/5
	 9bPrBoPRZHscjNnbXv1UCfupaJskrc51lP0FmA4eiLLi9BpXN+9MYlmzvGT6XVKWPGh8D
	 3GlYj8kC0yXtZUxmPEaPpou8KIj4NBz4EJXiQh7BzDjirLD17gyh2JM+a9SusG1C7p1jj
	 2+qE1RL1psZWtp+9eniNat3tcYClFbr0f9pMbJVu68B2yl25huC9KWTL6Ye6HeP066Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797961576;
	bh=ObYjpzQlEWUxfyyvBpUSbdZB6bNe1aJWedRjYl/xcgE=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=S5PPZ0pfCCQncD5UlXvvo+INWDIbe7xw7BBIBgxWWNVGQDtSMZ3q81TT/g2t3bMau
	 QeVo3Tt0hALdcUG3v3cbh321KadERL79jEWKHFvtv48PPwatNK9mxQxai1lT32Ezoa
	 YxcC9vGwmzCqqJbV2y3eUIjjU+6Abvj/welLOQYCh2mEQ0B+lSJAojG7Y+acb4/GXk
	 eweP0+KGz0bfm6+UkrEKlYK6072sEVHMUen7DR6X4igCMz0SIaPYT+C08MG6P9jgNg
	 wQqcvWDjmrLRZ3i6Kx+e917e9RQ1dElq+Wd0W07BwvJsberIKW1HTQocBoh82yd0pn
	 9C/dSzhBemx5A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A5AC460A9D;
	Tue, 22 Dec 2026 17:46:16 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 795A4352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:46:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 458E740661
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:46:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rY48cac_Ui9s for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 17:46:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5FD694065C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=eF+4d/FC
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5FD694065C
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:46:10 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g3w8xQIoZW4Wdg3w8xeFib; Tue, 22 Dec 2026 18:46:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797961568; bh=lhsG3IlNNhNQcw2Y+ix6JYReA7mCbgLRNJzIFMRaHPU=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=eF+4d/FCIo9AS+fp2x6DS6aLPorLvn+uUd59VA3Tt8d8BCT8VUcsLthR6yhj8IzHP
 OVlAwqtRvadfO3WJ5Xfyh8vV15KfSlsekrUqbEC+WHfC3lT+9+jgHfBKInW2SGhkQb
 W8cUNhSHz2oLJIYf1wu9UaeYAsCmhOkt24BLoNPqGXE4lWu00PTEysT83CSNqjEgfx
 nSKHOdRwIXHLo9HWNek2+H7aw/3ChitpnCRx5Lgb3Oz9olSF/cxh4To6wxbcvEahhP
 k0V64GeZH4/W3yg/K4AH0AxK8BsM0iwOum+DE5+Ty9rRoY5kmXwQE27Av4Qi+u+TcV
 b/A3bLQvWi44g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 18:46:08 +0100
Message-ID: <179796149694.934420.9542503636161194306@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261105114038.90685-1-yegorslists@googlemail.com>
References: <20261104045834.3308280-1-yegorslists@googlemail.com>
 <20261105114038.90685-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKrVP1be6ppfJsqDvGp0o60N0gyfmKMU+4NbCY/+XengCgi3pgjCJjuYGKlMORewTl8adaINGaI34wDcGiabglxAawwDHxnEc1oe1FF9xtvmDFoAB1bl
 RLRJCFdJ+uZB55Tu/LwiBclVolAclH842Hz9fyGhWIkKNaQFlGHShz5TePp3qjQ43129q2gdJJ68xt5aHFRU2ajNjpSVW3eu2KuCxCuZ+0RDj6HIsj6OIHZT
 SGkGYCrppI6pwh03h4HfxawSrIyvb1jJ0ZwYrOZrY98=
Subject: Re: [Buildroot] [PATCH v2] package/uclibc: fix copy_file_range()
 declaration without off_t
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yegor,

> uClibc-ng 1.0.59 declares copy_file_range() in unistd.h under
> "#ifdef _GNU_SOURCE", while off_t is only defined there for
> __USE_XOPEN or __USE_XOPEN2K, which <features.h> sets when it is first
> included. Sources that include a libc header before defining
> _GNU_SOURCE, typically through an autoconf config.h, therefore hit an
> undefined type. tpm2-tss does this in its FTDI SPI TCTI, which includes
> <stdlib.h>, then config.h and, through ftdi.h and usb.h, unistd.h:

It looks like this has already been addressed on master by commit
1ebfb47601 ("package/uclibc: bump to 1.0.60").

> +-#ifdef _GNU_SOURCE
> ++#ifdef __USE_GNU
> + ssize_t copy_file_range(int, off_t *, int, off_t *, size_t, unsigned);

I tried make uclibc-patch on b13b064aaa with this change applied. The
new 0008 patch fails with "Reversed (or previously applied) patch
detected!". The extracted 1.0.60 include/unistd.h already guards
copy_file_range() with __USE_GNU.

Could we mark this superseded for master and keep the fix in mind for
stable branches still using 1.0.59?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
