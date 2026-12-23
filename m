Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A81606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=W9ySmh+Q;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Iwlka+6G
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6C405606FD;
	Wed, 23 Dec 2026 21:25:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z4v5xTe4U3t5; Wed, 23 Dec 2026 21:25:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D2CE8608E0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798061148;
	b=Yr+Ox/B55/kFNbn2RN4uOJejFhL3KCZqvh1kjfMY/D/C3/fM2Lj9eL1kmZQ5/nNhQq6f
	 Lqb7/xR0ihOivt0LoQ0LCv8v0cY2Lc/1HZGjJn4dPTNRgUtBuL1hTsPJLyRxTh++NRUw/
	 f4wxNSAt9AoC+qZ6+v/AJTelGGGxq2iYI6bk97tkJhIDzVx0qo2rCfLinx8QlzD9Axrew
	 wGbleprJ7T2qkGMZwScSPrDlhT8HedvqmH8ssxSijb7WHuozx8Tg4rSxljXV58lDomjiY
	 ZKC/sTymISF+G+rZ5oUFFcC1dRLk0CrPJ5FIqS0N9qV8oaToTdM4H9sq2bFhx4eus+g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798061148;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=OdKNKgo3SvhzyCzI6RZGCTQEhZ8EXAlBHhduFl1poOE=;
	b=gqIS3UTSWsGDslPXqRaicxnqxaPA4Y3KIzKMYIDhOMKvE48W6GEddf6i34EHPVZ2P8Ir
	 6tj4O7iGz4pLu9NCr2RRzaspqbL/Ux9SZKlsovIyaQn4t+xwBpfVUrcXlTLOpsva1RwH+
	 Ql7VduTHAo3b5nfJ4fjvN6KRRqmY+8kROivAmg0TCdn7AkW7boubUQfh7/p5KDz+GzV7n
	 9zSw9yeZysxtoI3GOaJy/PvTFR6crIky6Suqc6L/kgbpHmjP/GCMtqbwrmprt7I5vQHo/
	 kme5dPQdRRrLrt32E5kKXhwag2W9PCDg+abECCdqLU8vq6DjCMEJVTyZ7Pt7gfN/oYg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798061147;
	bh=OdKNKgo3SvhzyCzI6RZGCTQEhZ8EXAlBHhduFl1poOE=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=W9ySmh+Q8LmGBH5pkkErf/dYemaz1EQN/MwPB2LtMugOwGssffv+58fiK9lUgR5fq
	 ZV3wyowApQR4VubT44Kxio3okSJy+zoKBUbGvYQVz7jiiBJrc9qi12hlGqznwoSMEu
	 vrrHb6dPXdid9ZcvMnw9/j+Qv9u5/0akSj67Bp2Rg1xprqhpD6TiTF+HzHw2Bvhn1b
	 72fXhzg3q5i5mjiNaYoroAkrlH4ETur0RthPSXNeTyFVDxd19gazEoLo/fQGnw3XzW
	 tlOvU6a4PWToC2iGYaa98tm+RnwUbSpZA/tiu58DJ5JsR4zE7RPtVFJJrj0F7Bnece
	 qgX4wsTC9HC7w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D2CE8608E0;
	Wed, 23 Dec 2026 21:25:47 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 69CAE44E
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:25:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4FB7540B77
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:25:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M_VxfhvtPFlP for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:25:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2FDDF40B71
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.102;
 helo=smtpcmd02102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Iwlka+6G
Received: from smtpcmd02102.aruba.it (smtpcmd02102.aruba.it [62.149.158.102])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2FDDF40B71
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:25:42 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gTq7xpYhNkTaPgTq9xQiUp; Wed, 23 Dec 2026 22:25:41 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798061141; bh=FW3ajFhctrR0RZnrUX+rLXFra4/0PbAD59/j062pRp4=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Iwlka+6GqJO2W9bSAE5FVl4k1qN43MQwo/yeWGOhe9OzdqloScFf5kFyBW37S8SWG
 yOHc3G5m+lAmgQdJoavHThCwY4/zfAr9tJTHkasVBgRiPQk1qTna5BO7Hgt/RREY+x
 Fb/exF1w3f0T2jXDtRrcGvJl7UOh0sfmQnDNHyN5+Zx10An7opj9CCAKEVaAuo0bqw
 BfsUA8YbruCMKfn3gFDuoJD6IYRt5kcaBg5CoDRD7VQWTI/EPg5swdXbSxriXyjZ5j
 c51tlzuk7yjTmQbiGIUaNpyrGJN/9cU15qKsTSH1aznfHFB6Fnfqv+Hk0/3C89ffoC
 hm5Qzp8qdQ1Tg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: "Steven J. Hill" <sjhill@realitydiluted.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261005223427.359874-2-sjhill@realitydiluted.com>
References: <20261005223427.359874-1-sjhill@realitydiluted.com>
 <20261005223427.359874-2-sjhill@realitydiluted.com>
Message-ID: <179806114116.1039469.142630259545702313@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:25:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfF89LzeEk+TjFUXoTVFy8RTSRhyEct0K1CPBlqHxcX316gjyNeUsYU/rFN/Nplm7ZkyiE/kitER7pwGt6vlr7HHeGrxN/C1gjFTxsHzVumhcXQ5jS6eO
 exfer2ZSjbMIIw1XZ7e6e+ksRno0y+7KfhfHBZPJRqaGX1RS72ffW80yDJHdQYjFnAshGhtS19Gc3LT1FhcTGujPUiHD7QNl6/YMJ8zb4ZXJvAfCk8W5FIam
 YIaw+Hp0cxdBueXiOIQ29vmeGZjjxcrFuzSDIlx75Co=
Subject: Re: [Buildroot] [PATCH 2/3] bare-metal-toolchain: add support for
 config options directory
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

Hi Steven,

> +ifneq ($(BR2_TOOLCHAIN_BARE_METAL_BUILDROOT_CONFIG_DIR),)
> +include $(wildcard $(subst ",,$(BR2_TOOLCHAIN_BARE_METAL_BUILDROOT_CONFIGS))/*)

The Kconfig option is named BR2_TOOLCHAIN_BARE_METAL_BUILDROOT_CONFIGS.
With that set to toolchain/toolchain-bare-metal-buildroot/configs,
printvars showed no extra binutils flags for riscv64-unknown-elf.
Forcing the CONFIG_DIR guard on then gave README.md:4: missing
separator.

Please use the same symbol throughout, check its qstripped value and
limit the wildcard to *.config. Including those files once would also
avoid parsing them again for each stage.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
