Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A30A5606A31D
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 12:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TF9fQYRl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6OaYL2G
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 80C0360703;
	Mon, 14 Dec 2026 12:26:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7zWtr56PkFA0; Mon, 14 Dec 2026 12:26:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 96CA360724
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797251216;
	b=ZWIYN9887tzrmMmCfQ7nguIJAn44L4b9LiAvLcHrqyRIDXB6Es13uOn2HFK7tlMSOBc0
	 V24s+ae3NGhIA/73HEMY3FcTlQihJl20gLFIGCvcfvJmwJA2Qr+WjOmuwzZZdWtYJx1Ix
	 GyaUIggv3yOjZ2hfizRJmqrJVRUDA6N4sPcM9WbVvpzbqGqjcRyf/ej5BP03pdA/s5d3t
	 TgmtKWajtTEsyM0bpFqeHV0d5uIxgnGOyJa1dIVq7SHYUtZzjzoQYAItdWVnv5egaht6w
	 spIW/9w5obuo/r/QtH20Rv3HffIZ9sfJBel6uBWc2ubNaWhWhew769TId9GhdfFzl3w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797251216;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=CKXyVxDayhgXse499Q4rDFJLVcLH95OmlKEgJrlqdow=;
	b=H0kOT4X4u2CmSPilEneTSiTz23/XwRr5buo+Ys0wKvIQKswZ3a60Bt7rt6yyobgFPy1g
	 YSKP8gHH8N8pTW8RWKsQAENSYgTk/pSIvS4YeykaQNLdH/NAxFykZN9zbPwNTCMzn5Hmy
	 BQTJXrF+er3idKVTYC4xxIYJmPLvs0UzY07wQQiwU8otke/NN8MDLxT6RNwo7Pb4f6bq+
	 yP4ZdHJzedrrrDl3bMxlTpuMZxT8rvx541Q9pp5akiQ/st4SGaMoaDdYrYFsmEszDFe8k
	 AxX3kx7Tgcf+eRyrtLkQcK7urAWGsbUpCLKyRrLi8Fg32uo+25twrGw3dgkjHHXj5HA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797251216;
	bh=CKXyVxDayhgXse499Q4rDFJLVcLH95OmlKEgJrlqdow=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TF9fQYRlSTqJndmCtBQkhlU3Id7mJa5is8g5aeoZQellCdSIFTJ7EwIkgTB0ejFv0
	 6++dNJTvZ5mJInmvrK+wLdMcp5MZJY8E7tCit9eysbPga40QWPysqcm1ytg7dWZnQy
	 A0adBj9UKoCAuYiTIHVht/+p8tmokVQqddNvBdgvssY9fAYA3ZBO7jCBGHEMUaUheT
	 oGacQaheqYPXmINn4frfaD6PQ6kY71zV35mQpa9Y8IYBdW2NgOrAhd4z+z6tQvkZIl
	 +DxkVvMytERtNwoVRzeUv8MukW3KG99Il5AcI4jhPMGmb8DrQNDTDY+QnjNOAV2vi4
	 z2IfzOapaBnjw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 96CA360724;
	Mon, 14 Dec 2026 12:26:56 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id E7A662DF
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 12:26:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CD2AC40130
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 12:26:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OFo9VGlk0Wwi for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 12:26:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1ACB54012E
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::433; helo=mail-pf1-x433.google.com;
 envelope-from=chakrabortyshubham66@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=x6OaYL2G
Received: from mail-pf1-x433.google.com (mail-pf1-x433.google.com
 [IPv6:2607:f8b0:4864:20::433])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1ACB54012E
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 12:26:53 +0000 (UTC)
Received: by mail-pf1-x433.google.com with SMTP id
 d2e1a72fcca58-8e8253e8cc1so1960638b3a.1
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 04:26:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797251213; x=1797856013; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LgkJkn02MRUsqddGSbYi7Ji8ej0lGpx6zOz11LDe4GQ=;
 b=x6OaYL2G/UyU+easc2Tqe02BeZGhiGMa30UEKAW1EQ5pr2aI/tc+B7slL8X1WbX/Ua
 yom1Z4yLmQY3UPhjNTya5kM/Di0M5pA1WRhxndx68NqLpTDICA5wBayVcRu/4n4zfNiM
 zqvPN88XpLRqO8Hied6Oz8oH+Kh/oBCpK0TqU87yAqRuFLmvia+NpotNL/xx+/mQ7x97
 7sVcPprLAOvXeJhEzcE7aaKUUCZjTNRZLkn3y5/78Wbd1t4G8dqSJisWr2G4VDQzjQDF
 6KCKRmiN68fZbVtVNHbFdvH0JVybR9X52aqPEj7yoR1Us7gT0INlJJlOyDjnY11RQ/Oz
 LtwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797251213; x=1797856013;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=LgkJkn02MRUsqddGSbYi7Ji8ej0lGpx6zOz11LDe4GQ=;
 b=W4JrFseZYd3pVQahrJxO+ZZ7aKZLeJepvSBppMD8UVQdY1WQEgxaG3TD5Z9uH/pKNf
 7QvaRxCqFleyqif5y/rxYoKuamTNW2mbqw1A1m7sXFnjQJy3oKwW/l9Nv9IQ92Ga4wog
 RJEjfSh8SyQfwz+MOoWZxJvAGiw7Q762nsXklk/updPqp5LlRa1uhoc+WuCpP0bhq8m0
 hwr6qnOHyMZ4IefBatI/oaymV1bGGe6h/IAZGtY6nYCLWdbHPk0UkprIPZ9qK9jtQkGJ
 bG/fyLwYN/et/rk/PKvik41tqYg7Z2DsNbDj86xQvb1E9xqqtC94M3CcFekgWcZMFqNK
 uahQ==
X-Gm-Message-State: AB4q+uGxcT9oKnPu3fSiDagcdXaE+3JKYE/pxRbWZtneBkm5Rj9II9uO
 1ntxO1Qz33mL0OhscuWe1P/5GafpvgJYdNJEnC8+0dv1OTASw1+Fu7kG+2Rx9Q==
X-Gm-Gg: AZFdTZdCH+kkvX7XixnAS/BVzwhRfs0p11b1EfENUE4VGYJkPOzOTu267+n3Rf3v+5S
 kawwIBbPzlneehpjh/u3pr6fvOwivQlKklEgiTPbIa8m5kCgO0T9h35uJg/9U67KBysjo/U/ql8
 QajeU86FGjo586VBx9kqOjOcjOMmK6xuW1ZXGJBE5ydnYC/VfIbuTz8QpzViRa2KmDBhOM/W2A6
 nq+QwBM8lyun2+Fo761NRuUGXjq9EyDLldc78WOh7wjp2tRhiUtNcmb3Oo77uwWldzs9Krj7Tg9
 BzZmcXcTgjs/cKuHLF7pkpqciR6eUyoCDDE+3eYDLW1/MekgQVbDMkC3oIMg4TaM6gSS93ceqru
 0WrfeyTG+9U+Uk2xXW/HhrvNTiB3ZnZjfZqBmzgkn3mJPotrl5UTrJh5ZjB9ynk/DDKYG+dvJdQ
 SyIVtdk+mi9kyF4WD+lcdmp0C4OEf1RP4l5m9yMZUdXIp3JqaFIUB0F7D2xN3bsdoO9/jXhWlfu
 MfaCFQl0XNvvULjbFVSDGAdxwYpJcdJOCjwgKcAmLoz/zYjB9AvY9BrH9Ppu+0rB03CFEDoDdmC
 Z7rHarNVi8UpWUs6EP+Ojh6iWN6brCeSCenHYIbholhsSAvB9n3IbsRoYNzPCQ==
X-Received: by 2002:a17:90b:3fc3:b0:3b1:8396:ebf8 with SMTP id
 98e67ed59e1d1-3b8e9fef5f7mr4305989a91.36.1797251213154; 
 Mon, 14 Dec 2026 04:26:53 -0800 (PST)
Received: from fedora.taildae27b.ts.net
 ([2409:40e1:13:cdb2:46cf:e836:5c4f:e2aa])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4b3b70e18sm43474225ad.44.2026.12.14.04.26.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 04:26:52 -0800 (PST)
From: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
To: buildroot@buildroot.org
Cc: Marcus Hoffmann <buildroot@bubu1.eu>,
 Shubham Chakraborty <chakrabortyshubham66@gmail.com>,
 Francois Perrad <francois.perrad.86@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Mon, 14 Dec 2026 17:56:29 +0530
Message-ID: <20261214122633.2293302-4-chakrabortyshubham66@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214122633.2293302-1-chakrabortyshubham66@gmail.com>
References: <20261214122633.2293302-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 3/4] package/libtommath: add host package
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Added host-libtommath so host-tcl 9.0 can use system libtommath instead
of its bundled copy.

Defined HOST_LIBTOMMATH_BUILD_CMDS and HOST_LIBTOMMATH_INSTALL_CMDS
matching the target rules, installing into $(HOST_DIR). Passed
CFLAGS="-fPIC $(HOST_CFLAGS)" so host-libtommath builds with -fPIC
just like the target package, allowing shared host libraries like
libtcl9.0.so to link against static libtommath.a.

Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
---
 package/libtommath/libtommath.mk | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/package/libtommath/libtommath.mk b/package/libtommath/libtommath.mk
index 66b258641c..cb35357f47 100644
--- a/package/libtommath/libtommath.mk
+++ b/package/libtommath/libtommath.mk
@@ -21,4 +21,13 @@ define LIBTOMMATH_INSTALL_STAGING_CMDS
 	$(TARGET_MAKE_ENV) $(MAKE) -C $(@D) DESTDIR="$(STAGING_DIR)" PREFIX=/usr install
 endef
 
+define HOST_LIBTOMMATH_BUILD_CMDS
+	$(HOST_MAKE_ENV) $(MAKE) -C $(@D) $(HOST_CONFIGURE_OPTS) CFLAGS="-fPIC $(HOST_CFLAGS)"
+endef
+
+define HOST_LIBTOMMATH_INSTALL_CMDS
+	$(HOST_MAKE_ENV) $(MAKE) -C $(@D) PREFIX="$(HOST_DIR)" install
+endef
+
 $(eval $(generic-package))
+$(eval $(host-generic-package))
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
