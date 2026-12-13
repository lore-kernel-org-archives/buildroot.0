Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48144606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 14:11:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=B4YqubUm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=IKQhw+0Q
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 884BD40685;
	Sun, 13 Dec 2026 14:11:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hcHkkFx6jNna; Sun, 13 Dec 2026 14:11:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9FF3940708
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797171061;
	b=M8Pvcxfo2c9UJPcALw/M1UwxuBZGyLKdoHYqBt08b7qL7910WuOSN9lAjTsusaKGNuP0
	 6+JoDuk2ORq7HkqUNGU9M/yPNxjOGthBSG8XgxuEsofyLcCG9N2Wi1Ws/5KDfbqtyfRSS
	 3WRmd5/SOTwujOOOS1F4H9IfkXBHS3Ycp0oqsrjRzwDwRCheFj2jFUdK8ijxg57e+BUMm
	 FwZAnh1Y3LjgE2Wg2w4frt8wAPFVYIu+xgGSgW7cCyKrG34zuDvSfAflg+C9U4KZhVeX8
	 mHEJPmbI4rCt8SI9F8kty1z1ZGOtsx0YuJtG/U0FEVbqxKGQz7IJkiP+aW5CRYrLVug==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797171061;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=8bmU80+iJGUGplNUejmF2Skhe2woIdCNzK1GaMOBOcI=;
	b=RNXgkj7Gmy2cONrfNwnwQsf3hL4viUK8aZ5TcTqBvAqbk8flE2zwve8/i5kOVD3ffK+j
	 gsQhzELXeucyo0poUTnDpItoUn/dvYlii+uMdp8tKtLPgDOA3g7KdeVJ34+GOCLNjGhz0
	 lGkd+I44G+gogph2lU5Rkbxt/hxj80mC8o69+/HKF0XD42o9I2lzRMbAGkVDWIVI13n4+
	 VwToPhN5KNgu9OVH8SZ/7rZHU7VkpxOzcmAwFucpwR2cDnpwZPk02cb4oeMTYDtXtTuRU
	 TudYrLfJaDqWZvjfJ6xTEB2vrgYNU/EY5HIsfE+6tBqm4HuQGN/86i8YdCmNo5L0A5A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=IKQhw+0Q;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797171061;
	bh=8bmU80+iJGUGplNUejmF2Skhe2woIdCNzK1GaMOBOcI=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=B4YqubUm5qN2VJ3kv/eKsBRzJnheL6SIE7MAJNFH2KkXvjXrvToUOJrIB6c/dqrk1
	 pJynOiyW3ZkwRJNZ5ufXRSnwrnYIvxFxvnTINelvOK9SqmynVzlyU0iezj9odXbB+g
	 n0gE9Mgf2Qpryp3TS5zMqZfSLoGl2lrsrWfFQ0YcOHUfPRBA/2ULwPQWrA8tN1J9wl
	 dBTiihsdd0yXoUf2Ntva0TR4maNtsBZolqrDKOMIyv22UP86F4Xp5epwDsmJrLSJI8
	 0Ct+1moRNs5IRzm+Rwpn2y8LlK6t+6gqu3TIifa1uESJVirKO48mfsmxpcQfBS+jhi
	 XdVSN98A4kYlA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9FF3940708;
	Sun, 13 Dec 2026 14:11:01 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9567A364
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:10:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 865DF4062F
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:10:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J_uKRlSiBaME for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 14:10:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3978C40623
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.131;
 helo=smtpcmd04131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=IKQhw+0Q
Received: from smtpcmd04131.aruba.it (smtpcmd04131.aruba.it [62.149.158.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3978C40623
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:10:49 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id ckHnx7AbKtleFckHnxNIFc; Sun, 13 Dec 2026 15:10:47 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797171047; bh=mZwXj6/TKvF/Swxg2G1YAjFOgIvFkftTvEshJAhmKAI=;
 h=From:To:Subject:Date:MIME-Version;
 b=IKQhw+0QFgQGNE7/LtSzPNUh0rZEI2DSRbnC9zR5QLO4ZYRC4zRmbRTtjv96+1r7e
 CguwgmxE8pzBNkwHTC2n5Wkt6VP+m5yyukBEqEtjmcQjR/euqKPCeVJZpW5mVxkK+x
 IPOHGbU+JBajVqBgDJzNC9aYlXeu+Q/jRLLGnozgY+AKMXrWYgmkA11FNwOFW26lUT
 oaiRY3kLpR1Qx4I5rP+NWpb8keJKg91TcHZV/7K/Nzmyk7kj+HWYHL+fK7tj3W39BZ
 8+vsCjlUVUuXzkPXZ5q0sMQkOWsq2T9obdC68upgL2mAPT7zwA7bLBgWM58EpOAO9Q
 rdM+Un73eKRpw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun, 13 Dec 2026 15:10:43 +0100
Message-ID: <cover.1797161636.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAbCgInrNrAZXAaKmEV16+lp5Tw9JnLWPK6T4Fqfv+AOod/vZPL+fedmhIy8U9I/pmKEdA4U8edy94rJS83nV7pbrDMR8TJzRcVHdnAhLFUzYE5iAvu9
 H6Xbp93VgR4Wtu+5KKvsvBDxsG56zSARblWeXSWpl3a0vcGJQUcRMSH5bMn57j61W9CekyfnPvU45RFB07JYqNgZ+kyq5+97YElCYiFyVHqxco/ljL+xiqbP
Subject: [Buildroot] [PATCH 0/4] Runtime tests for rtla,
 sunxi-tools and mongoose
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds runtime tests for more of the packages I maintain.

Patch 1 fixes a bug found while writing them: since rtl8812au switched
upstream, it builds a module named 8812au, like rtl8821au, so when
both are enabled, one silently overwrites the other in the target.
rtl8821au now can't be enabled together with rtl8812au.

Patches 2-4 add tests for mongoose, through a small HTTP server built
in a br2-external since mongoose is a static library, for rtla on the
osnoise and timerlat tracers, and for sunxi-tools, with the tools that
work on files. The FEL tools of sunxi-tools are not tested, since they
need an Allwinner SoC.

It applies on top of these series, since all of them add lines to the
same DEVELOPERS entry:
https://patchwork.buildroot.org/project/buildroot/list/?series=2588
https://patchwork.buildroot.org/project/buildroot/list/?series=2591
https://patchwork.buildroot.org/project/buildroot/list/?series=2592

All tests pass with support/testing/run-tests in the reference CI
container (utils/docker-run).

Giulio Benetti (4):
  package/rtl8821au: conflict with rtl8812au
  support/testing: add mongoose runtime test
  support/testing: add rtla runtime test
  support/testing: add sunxi-tools runtime test

 DEVELOPERS                                    |  5 ++
 package/rtl8821au/Config.in                   |  6 ++
 .../package/br2-external/mongoose/Config.in   |  1 +
 .../br2-external/mongoose/external.desc       |  1 +
 .../package/br2-external/mongoose/external.mk |  1 +
 .../mongoose/package/mongoose-test/Config.in  |  5 ++
 .../package/mongoose-test/mongoose-test.c     | 55 ++++++++++++++
 .../package/mongoose-test/mongoose-test.mk    | 19 +++++
 .../testing/tests/package/test_mongoose.py    | 52 ++++++++++++++
 support/testing/tests/package/test_rtla.py    | 72 +++++++++++++++++++
 .../testing/tests/package/test_sunxi_tools.py | 61 ++++++++++++++++
 .../rootfs-overlay/root/board.fex             | 19 +++++
 12 files changed, 297 insertions(+)
 create mode 100644 support/testing/tests/package/br2-external/mongoose/Config.in
 create mode 100644 support/testing/tests/package/br2-external/mongoose/external.desc
 create mode 100644 support/testing/tests/package/br2-external/mongoose/external.mk
 create mode 100644 support/testing/tests/package/br2-external/mongoose/package/mongoose-test/Config.in
 create mode 100644 support/testing/tests/package/br2-external/mongoose/package/mongoose-test/mongoose-test.c
 create mode 100644 support/testing/tests/package/br2-external/mongoose/package/mongoose-test/mongoose-test.mk
 create mode 100644 support/testing/tests/package/test_mongoose.py
 create mode 100644 support/testing/tests/package/test_rtla.py
 create mode 100644 support/testing/tests/package/test_sunxi_tools.py
 create mode 100644 support/testing/tests/package/test_sunxi_tools/rootfs-overlay/root/board.fex

-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
