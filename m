Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65977606A31F
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:46:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Sor75KzW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Mgatp1TN
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 34B9B8089D;
	Sat, 26 Dec 2026 15:46:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7mOfCgKgm_io; Sat, 26 Dec 2026 15:46:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7F3B980881
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798300008;
	b=n0k/Gdt4oFaL60yb8nI/OsSEjDNkjzYu2wYkuxAcB9yRbJSPfSoeJgXbwUtWNQDWN/YG
	 n6w3q/4n3jPA3Pc1iffCEARxjdvgJo9/r9N7bG7hch0a9VUhU077K6vZxBMy/lf2txW6o
	 FoIiPqa0S6a4HDj/J6gS11QqUzvCaLKsR5phuw7b6q1dwNV/gfobVvNmeSJSTQgB/m6UR
	 EzsnpU6mUDJnygb4McVsMpepvt96OCq9imKpFBIMEzc2GvUDb9P5OfDzT8zYsBVTYjch7
	 u1NPH5tVcgTEWWtmAiCsjewtVs592MZeVwQU2Fyf1fdahFKc/8QA7FKODivaczwTX7A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798300008;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=hYN93m1Mi0x5rAWpG9kMkx3FMckQt2ELIOs8m7lvZRo=;
	b=bJVUX9w8TJas7nC/nx6HCcSR4NEQI2/gCW5pFtGk4LNK624lwEzqso1R3+OlXXgxEWsM
	 C8n8gl7Jte2fUy8LglORomukw1GUQOI8dTL4G8C9ZuBFhPKNdJxK7/qH6kGF+6A6G6EbA
	 MzhU/qjVLa5/253wAL3U3JqJa266RrbraxYGLjFTAy3xgmZww/mmT55RGvBv9Fn4BmZAb
	 JnIDjALgUkQ1TeEG0gGnqscIzu3crz3tRRlHxuPHTBLZgSmFMEswsAbqUj9nMkEjfv/xf
	 Ba3W4kQETHckx3r3eTB+TTCjYunNdQp9HkEKMhKJRcGYPY3cy39FCGgrZqnuN3b1lfQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Mgatp1TN;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798300008;
	bh=hYN93m1Mi0x5rAWpG9kMkx3FMckQt2ELIOs8m7lvZRo=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Sor75KzW4EQS4us2JzJLqW7/EMZnRkqQKZt6kN+4wTvoNBnV+ieWmHV8ODNgK1tQu
	 yi42JJhDhQackwcbUJ4zeX56gMCA4ItqS0PutVfMtIFtA6TycsMntiON7iHfTRIX5I
	 xLJds6D6njVFXGSZ7IkSjwSotUOg4cNO4jufoMARSNkDpCAwTScxxUWLKdW4silrhO
	 IOhcMdjJuXo+geVoMTNhIY9HxCE2t0tbIFz5l2rgVfSH0UzCrlhdOcqK0veUkSFwGs
	 arWn+w5xfLVcfzuNC0lUCyyyatFGcyezBm18W3UJmEVIzamqs1y1i/7TvMl1Vi8dfQ
	 KRHgkoIU9Lnlg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7F3B980881;
	Sat, 26 Dec 2026 15:46:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8DE9922B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:46:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8A56880892
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:46:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BgFxKWPpbo63 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:46:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B991380821
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.151;
 helo=smtpcmd13151.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Mgatp1TN
Received: from smtpcmd13151.aruba.it (smtpcmd13151.aruba.it [62.149.156.151])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B991380821
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:46:42 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTyix8DJlct6mhTyjxIa5T; Sat, 26 Dec 2026 16:46:41 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798300001; bh=vEW/oFLPDNO99KMlSl75lh0vag0vNaoV/sj+Ro1OYUU=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Mgatp1TNChlBpd+wH78Ahxn6q9AgbJSD2WzuvqOZQEbALDKfr4KQSxZD6QZUghXRv
 FEq2okVlhsBcPV9yxrSQ5tomH/OcN540Gg2dIdgxztuOSwlLRjdZEBxLSaOtEXLojr
 G9GI9KaVeXaUvLGdyvkwlCNV29TbGYEEqK5y6di/GW1DTokiQsCRXn02z2HZ3dd8mP
 Pt8DtAaDBMgBmQwGjtPiB6BPjtkRmgq/KzT0rNZ1sBH4IB6N3EUfF6vQVxgtPUcgs+
 Ux2NaIL9eAdLIiyeZ/2rW1Xnv0gs0W25gA0Aq6/a0/WtRREhlY0iMg1/9+F0huMH6T
 pzNSaPycfoLZA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: yegorslists@googlemail.com
Cc: buildroot@buildroot.org, pieterjanca@gmail.com, raphael.melotte@mind.be,
 thomas.petazzoni@bootlin.com
In-Reply-To: <20261118154103.1925436-1-yegorslists@googlemail.com>
References: <20261118154103.1925436-1-yegorslists@googlemail.com>
Date: Sat, 26 Dec 2026 16:46:40 +0100
Message-ID: <179830000099.3125045.70816527560214612@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBDujRmw9Fp0S1W7kVPXOoT+5LYSNUJdc+IlTuMGWu1wzHDMsKXS348SL5NXICj6qm16773zbzrtAKYInK4kh/AYdjPUp445FwQbRmZwLKeWeTKKshM6
 +db4xl+cl5lYsmEidF0khmcohRqEthK07hZJNfJjX72xfgD/dgcF2rnkrgRfSLr0HwxKF6iHoDU6WiTyESDnrznDC9SFRMab+/fQFPaUT3nT85ziZMbBcRzh
 M17WKWyR8tOY1/LfLAHOZTI8RcUZHF9soWSYJaiVrb7/mmhSuLKfQxoq+3oiCkblwIMHhZ/vEXr1Vi2NV3PHGig4xWeT5a96i+r0YjBbRI7JJbJ2CLJxM0yA
 m1PQAg8tnxrh61vKJsriqzSj9zdYlZ6JgQaXzhsQikcfz5ShuFg=
Subject: Re: [Buildroot] [PATCH] package/linux-tools: perf: fix BPF
 skeletons disabling for kernels <= 6.6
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

Hi Yegor,

> +	BUILD_BPF_SKEL=$$(grep -qs '^ifndef BUILD_BPF_SKEL' \

I expanded the make flags against tools/perf/Makefile.config from
6.6.166 and 6.12.90. The first now gets an empty BUILD_BPF_SKEL and the
second gets 0. The distinction matters because 6.6 tests ifdef, where
even 0 is true. I didn't build perf itself.

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
