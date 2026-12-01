Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB253606A320
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 21:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Na2PcU0/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vESxfKdw
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7434681EB2;
	Tue,  1 Dec 2026 21:54:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1GnwZ2AJxArE; Tue,  1 Dec 2026 21:54:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9CE3581E52
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796162095;
	b=QCPLckMbuEmbC2wwNSmiRnz+ruMHYXM1QVrxL2ecfPsNw2VWbhzFoZ0liiDiUbX3SX+Y
	 Sl8rq9SvLE3AIC5mGIN+IxGxrVDPMKHm+/F5OXAnSjRia6eAhoSS4QaD5x2MlnHhV6X7w
	 7gy9Bj+Ssab0PZ204/mTylYV0vWrBQd27wvRu98nz4M1W+n+PIFYVPYlsV/+8l9G5VtvD
	 THWGT0A1mUe8OCup7Fv/8Vx4Q9FjFthhxu1ZhSYGozngxvai56gHBmF6SIbx0INMH4/qf
	 Jps1aynhJkdxh6gmfr7p4qYd40PzQNaC4iX2TXpNR8Krh11dkKs7iy2+8LeB1IJh7Xg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796162095;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=laE0MhdrnKIv636Mj+0CnR/2Q/5ZdDhnbZn30LZk6eY=;
	b=fSiGkohbDZ4Kraw09hU44jVSAl0FP2u6681+U/P/RnTwiHlBZ/99+N833kL+OWFwLAHM
	 vFTUiX+Y7SPdH+bE3e6KvTK01RXlyfV0VkhICyZzh6kugKTerRlbPMD7XlSAzN84LOELK
	 D46K3p7zp8QrsZpgduQT31SbS0j0g7rPmMZsJHD1H2cb8msyWGMC+ylpOfggnY1tzm5OW
	 K066GoTycWh5jdsg4EMNzxS8IsAUPFuhNokZuiHlEvIiFj8QEmOEObq0rZKnqFdHcuU1/
	 2u9mY/WNS85FL2qIV0/fpagBrfW7VKzz6Bdjw1aC63CHhErCkmGREBpOKbw8fWO/+qA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796162095;
	bh=laE0MhdrnKIv636Mj+0CnR/2Q/5ZdDhnbZn30LZk6eY=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Na2PcU0/fF9OpDEIsgK/P+xjil4uQVA9yaJyhiNWx2B6EPUrzysOZeea2SRgxtLX9
	 pYS1Q9YNdKJj8ZjVs42pVlbisBSvGYcxLrS8PoiTMRTQyGFbhtdMCgHF+TQ5PH9AFR
	 8rSuF4ftmbFUrZ5G2hqLlhW5H9pbHlIyt20+h78CwE1fWSJmPBBzPPwyxROJ6+e9cy
	 L0Fwio3liDhGzep1M4di88X0bv4bg7du/uhLdaedmNVDrVJyaDbcZMkeOKrzMjbGdR
	 sBg4HRkxp3PN3KsREFWHe+Y9uRQVBM8hhA7rL86/AFon3Es/Nxetv4dszaIgap3rHW
	 W30cvgOwxPVEg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9CE3581E52;
	Tue,  1 Dec 2026 21:54:55 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 14FEC472
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 21:54:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EF3D44038B
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 21:54:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8aAElqOc00xP for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 21:54:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D474C4016B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com;
 envelope-from=mr.zoltan.gyarmati@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=vESxfKdw
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [IPv6:2a00:1450:4864:20::32a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D474C4016B
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 21:54:52 +0000 (UTC)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4b467581b98so114902065e9.0
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 13:54:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796162091; x=1796766891; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=papT2QjKV5ixOCkhNAeJnyDiMtay8DVVtu/QaljYZ5I=;
 b=vESxfKdw+09AgLemAbCBbWHHdhHQ9GycbMD7fKufRKxSQmVQbyrOanwk70Gp8R6ddN
 J6XbPUKvhese9KtRtm6GjRIfR9KQSVGjNkegHi3ec/MWD1LGlj/ce74qSkCEgR/Kd2LV
 uX0ZLq7eE3j610KfXPHcJ+6OqxQMWFvuBFhXwtS6Yg76uksOZcEYOsrOWELHUgCHIR/j
 HmpRPNNsCJrr7tecwls64ahhyrFJnZurVmJGsxiuu+zpSgESf8nu+fYwTKvy78WvDUpO
 kha171z3jfk+GBEHKOA1IcqN77+G68ahLxrwJpJmh87DXvmAQ9gyCJ7k7oeciNwxkkFr
 ckjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796162091; x=1796766891;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=papT2QjKV5ixOCkhNAeJnyDiMtay8DVVtu/QaljYZ5I=;
 b=lzS/jFTsJwBWXPU+yxxd110aaKrzEoSM1Kj3zIadFRBHF+nHTfgUadSCbFxhf+qNWK
 kOGuZyupzoFcoQ6cKKQPQ95hVaNB6s/5qmtyMm4Aa8fqvm6LZggRyN7z+rzs3F0xpx3z
 tk111GxquXR3cF2zfBO4Gvh7eBx+X4JMXbgXddCkG2j/qhp5dLHtxcE8xo1qe+53z6dF
 0LMLe9YRC0R3D7844VUrpgc60E59hp6V2JERd3BmHJJizohuzeYIMpW7KXTscC/AN7oO
 sHTp7+1ctA3PI4Wm/1FW3moEOAwoeUf8Xe03IrUFr/Nkl2w2Z6YB9UO1SCQGicU2Eku4
 xh+A==
X-Gm-Message-State: APuU4Z+b+XHFG1vQluxg4caVCfmH1K7iQF+Jw7beFwoKusYk5b2VHy8x
 HNK1jtD5hyL3a02Hcq3atLOHGO7Atebz9mTWus/tas1H16WN7PfTGodsf4UPhg==
X-Gm-Gg: AZFdTZcWQVjsEjGP/CQ6qXg3MM6qSfTjfDf70Y7vx6JRCdB76CK6MtRXdUMmAJEayZG
 lzlaL8egnElYQMx6+jc4MDH1oJniisHj33tP08QlxAcDd8lDIkU120zvNYy/M9Nk2fiNsv4/PKU
 pOQU8vhBcijL45/OQRwaxGZsKsarsk6rb2m/b/kaecoetrw04NSM0g8qKbFMLObRCD8dKsgQV7f
 Nh8vw38kqo2S9cqRIzvYQOEFMW9XeltH0hoKHzxV2VrAoyNPFvSrXDOiJn2vqIYLSYtIjefRd+/
 vz4P0rn3n/uNJtMbt988SNiwdA9u2IG7cAzuYQMz6rAn+DHHnKTxBj58cYPPqegmtS8ePDPMs4z
 DY2wzaQQkRHdXt0SHEOjl1FD8If87rQ4vRhdevg5yf9SMdgttBY/Y/TLGx0XQFCgY7gVkCy16W2
 eds8Z6RZV0oOvcbJGIf7hmQH2Wmbk7/zu/Rey4lYBbjl2Nv4yxiiIo70W0iL+QzDjab/QQd+uE8
 drRBbru9kBSoMnUBhFBJcSZ8yrGaaRHxiAqSCCMTb5mrh8YXL4+vO0ib5nLaCCQz/PMwod0rjTS
 ixP6cJHXbi861//uWcMgP7ps0sbeQ1tvcmxKL/VSzbqCN7m1PjR6yFWfsnmVT/SfaOo4qsppX53
 57Pq1rPMwmBT6LYu8RlhXGTV5Ng==
X-Received: by 2002:a05:600c:468c:b0:4bb:6d61:af7c with SMTP id
 5b1f17b1804b1-4bb88944bf5mr754711175e9.35.1796162090439; 
 Tue, 01 Dec 2026 13:54:50 -0800 (PST)
Received: from PECS-93BMLD4.foss.net (254C2389.nat.pool.telekom.hu.
 [37.76.35.137]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbb97e5356sm383641865e9.4.2026.12.01.13.54.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 13:54:49 -0800 (PST)
From: Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>
To: buildroot@buildroot.org
Cc: Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>
Date: Tue,  1 Dec 2026 22:54:45 +0100
Message-ID: <20261201215447.1344966-1-mr.zoltan.gyarmati@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH next 1/2] package/spi-tools: bump to version
 1.2.0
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Release notes:
https://github.com/cpb-/spi-tools/releases/tag/1.1.0
https://github.com/cpb-/spi-tools/releases/tag/1.2.0

Runtime tested on a BeagleBone Black (SPI0, MOSI/MISO loopback) with
spi-config and spi-pipe.

Signed-off-by: Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>
---
 package/spi-tools/spi-tools.hash | 2 +-
 package/spi-tools/spi-tools.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/spi-tools/spi-tools.hash b/package/spi-tools/spi-tools.hash
index 7a840b9155..0d6f7efea0 100644
--- a/package/spi-tools/spi-tools.hash
+++ b/package/spi-tools/spi-tools.hash
@@ -1,3 +1,3 @@
 # locally computed hash
-sha256  f6a93ae4f729d42e9200ba491cf9088202b63cb88e011cf6bcb0a7d12432cdc4  spi-tools-1.0.2.tar.gz
+sha256  907d56e77c6fe403cce32b8bd2c89efa105cf39f60e15959fdb02dff4bdffe80  spi-tools-1.2.0.tar.gz
 sha256  a01259a1b522cf0de95824f9860613b453153eebac468e96196d5d7dba84786c  LICENSE
diff --git a/package/spi-tools/spi-tools.mk b/package/spi-tools/spi-tools.mk
index c3732fcb86..6da35bd30b 100644
--- a/package/spi-tools/spi-tools.mk
+++ b/package/spi-tools/spi-tools.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-SPI_TOOLS_VERSION = 1.0.2
+SPI_TOOLS_VERSION = 1.2.0
 SPI_TOOLS_SITE = $(call github,cpb-,spi-tools,$(SPI_TOOLS_VERSION))
 # autoreconf must be run as specified in package documentation
 SPI_TOOLS_AUTORECONF = YES
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
