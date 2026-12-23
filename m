Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 734CA606A31F
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:50:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=N+yx0IAr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=lkxsMPP1
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 483A280FA7;
	Wed, 23 Dec 2026 21:50:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZNBs1zLx2pf6; Wed, 23 Dec 2026 21:50:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 716A980F59
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798062600;
	b=En9LEVqNTxHT3FjFtO3SSOQG+5NEvTQoE09Ov7gRsyPD/jeZ/qtJ1mtA/fPxglCTA+8z
	 uZ5vAeH8t/bblC2fVUy4nEwyHA4gKjAonhfE4KjsE8kxmNuSB/98vATCTMqVpjzMJmAS7
	 4e18TcCH6eFhGZVv6CCCBj8pE67SHH9QLGJZ7m3JlwAbBCxl90V6m9moHLHRpIxxodJ+j
	 dZj7T11FGZDVSyTCWcwpYS0F07t4dMXebaLV2miUUguH9PgjZ1yThR1n5omVRlTOZX0sb
	 lZoRrv4eWzZrHDldmt6Fm5TziVhgSs6mldfUTuU3lyoKJb080lfYymVasdLqPHXVfgw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798062600;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=jlcIguRt+AGyLh80EhR5Pbk1dBoBT9jJ3YjAU8h3XCc=;
	b=jcjW3VNS0ScQAA6jobjumwS2CvlBa3/ntORkdtfuHxF2WLenbdvOBN1dAsEFl39BlUqM
	 CV9DUUqee5Pq0knQfvaO6PX/siecnTV2CsDdIdkHUqkR0a7rvUIHt2FXAZvCcQ47GlUvg
	 IIZ1eKLwYc+970Cb31vWbXW8boruwhV8bDLnRHkeWPuFMwNABLwOfko86EXVP5M7/RRIZ
	 RDevEdByb23hZS8pxyQQp7GOXWxedWd1otYwoVZLG8+JaORGfHk2/W4YQS920dRflsMq2
	 qOBe48e45nOiGOK7Z0+xkEdRjzQgMNsYutXnEtSjHh8XeOmHUqyPq4eRH7zwjo5vUag==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798062600;
	bh=jlcIguRt+AGyLh80EhR5Pbk1dBoBT9jJ3YjAU8h3XCc=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=N+yx0IAry12z4sUrckK6ygMIBEl+vBRoxkv/hMa4vzRa2/MBKcYRFYbsDY8A837UZ
	 +ExKJXINfjdrQPEQblwOOeVJrOGiOi5o1zFb/0JyqUWSgab/ZIbW2JF/LVjkBaWcXM
	 IkRr2LDEwdAwISRfLPy8r65efj+e6rsO4HEfaZ/r/t8TDh6Io4v8N9pOefGdg8xXh2
	 EVhkcfBjGLVO3BCBkGxc2fhAF1S2gSILPguDLB+UIF3PDSDNX0CO5Uw1NejzpmkiZN
	 LBx4WJGOyLACqyfzA3cxM6o3dt1+jf6B1MedS/7z4fPC0py2HvY1283sPlYRIVGUNp
	 Yb5ikFW7LxxCg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 716A980F59;
	Wed, 23 Dec 2026 21:50:00 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id F04FF3F9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:49:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D1A8E40B41
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:49:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RmDllizuNsr0 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:49:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CA1D840AE5
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.102;
 helo=smtpcmd02102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=lkxsMPP1
Received: from smtpcmd02102.aruba.it (smtpcmd02102.aruba.it [62.149.158.102])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CA1D840AE5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:49:54 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gUDXxpeQxkTaPgUDXxQkR7; Wed, 23 Dec 2026 22:49:52 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798062592; bh=F8mj321n3OBWROuRfVD+A2ar5LqPU8Uh0wqxzS4JGXY=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=lkxsMPP1DOvD5jH33JVGeQn0cuD6kI5uScm7Xs4+GnWDFV1g5h5hFKH8oxAuXasAb
 HeK/rG4M6MolZHVoVf6/owZONWoVgWd9aW51R7UQQ/IYGv1saEeap0tXg1fgTNpyBM
 FsJKJCSFLsuNFbth1fThsMtzt+/4Jg16l0GByjtgu1gIr8jtABMQsA7e/4hvP8vCUl
 R6AAzCvJoYy9pIm+OLrnm9nlPaMhZ9cV7ES0SLaG/MJjLhZG34M7aM0F6RByUVpjDk
 E5jJVwwm3QBi+vmUmOFOfwHYKJLBHnY2s9E2JLaNTQQDiHPZhfb/aAh2pVSj0FXiwN
 T2daAL7ZUWWhA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: kilian.zinnecker@mail.de
Cc: buildroot@buildroot.org
In-Reply-To: <20250101205435.1513140-2-kilian.zinnecker@mail.de>
References: <20250101205435.1513140-1-kilian.zinnecker@mail.de>
 <20250101205435.1513140-2-kilian.zinnecker@mail.de>
Message-ID: <179806259196.1821916.17951299352348065173@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:49:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLVMkj+8K5MA445dOrIZnTS/ViWi1PFb8nUDrRW4IjYwMID/5W9SlI4WbTWKZ2kaYEwJ1eEZf6zDBIaBuzfRxQ3fXf/hVjxJ0ThOmAB1CL39y6B6I8tC
 PRbkiLafZtm1NnLdAy5OzWyuJjZq6Xp3MS+rwyDEltFVWtzSYlZyv3n0ybsilyRyHI17YcKoGec+anNvqZK/Bh8UZqMS49pRXzZ9SqY16Wc3b1CIHEN5sRqy
 //Z3gVmMIr35YtBGVjKlmwmA2wcIXrbQDE25BZLlSSM=
Subject: Re: [Buildroot] [PATCH v6 1/2] package/xuantie-bins: new package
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kilian,

> +XUANTIE_BINS_SITE = $(call github,beagleboard,xuantie-ubuntu,beaglev-$(XUANTIE_BINS_VERSION))

I tried xuantie-bins-source on master 9a36dce716 with the defconfig from
2/2. GitHub redirects this to refs/heads/beaglev-1.2.1. The SHA-256 I
get is 572f1184459da9890329eec023fc6902e81fde98bc26d4d7c76a60b021c87c86,
whereas the hash file expects
ec0d3d7b0976de3288aa127d14bff9d5154a7d851d39593a1b7aa0ef9143f8ef.

Could you pin the exact commit you tested on the board and regenerate
the hash for that archive? Updating just the hash would leave the next
branch update free to break the download again.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
