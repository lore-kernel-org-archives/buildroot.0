Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C99606A321
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 15:55:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MCpVpQrO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VmOfBuVM
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5B650810BB;
	Mon,  7 Dec 2026 15:55:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Id27OCqR9JXB; Mon,  7 Dec 2026 15:55:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E2CC380F86
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796658917;
	b=SySjGCC27sW3tzcob1tJSpQ4d6+Ede59Dwk9wXbuxw6h2KlqC0mHvGoNr/5lMzFFTPqH
	 OGAKogKMOWGuN0OLVAABk3cUnavTxCHwQ5bPMRzS3zWDKVbAUVeDaIfww75mVfQOPdvlN
	 5QD0V6RYZqLoY0z1/+9DOjEfmDbA/Q59DSrb9ZBT9FVCTq/e5bp8ySrOcDW1LUFJDQGau
	 8lgz/FwhxK2nrI1NUsUc06HJm0p9W+RzUrhC5ZpFOIKILo4f4S+rRYCoYdu6NqvP2MbiJ
	 iWXHKjWw57NfSI8RZnVeagzgSqwu3w+jPfbscru0KpaV7PkiTlPPPanC3izyWGpREvg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796658917;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=h/LetP/37ULRvLaSi/rQ7FN3E5T5Q93jzNnmET+5Cx0=;
	b=o9eCkvA0LxLt1/Kw61w/ssDQ4VKPEAZF8PdZq/Ov7PDThJ/McfAw5HHVzxgStPZyqJXI
	 fcoKSM2na5347GlIU+4EYDOamzbFMrRZmfEfUu1vNZwnfhJgjR95335Xs7abpPy7jCJ7F
	 8UuQWlQcR8F2l0gidU+3pQ8tuEBe6lzIbSuSMxDxoDBRZjilsZuKyzS/srlo2t65v+kRE
	 eaidkGdz5HXpmx75PtnymdVrORMCcIdDEOJ6mjySiaSM/hE4pp8K9MrqGW1O/mLQxvAU+
	 Ln+IJFzZFe4Z9+Cwobh+vfFd3qVqOQKOpHdPgcFiWCyiO5l7OBIVoXwY/8PLxwalUsQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796658917;
	bh=h/LetP/37ULRvLaSi/rQ7FN3E5T5Q93jzNnmET+5Cx0=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=MCpVpQrOs2S9yjt5+ZjdVzSlPzA6BF51DqkIMPrlHFcQAPxFQNzRsTjc9Z+uvwyN8
	 QWjctgR/wcDkl7oeDxb5FX5kVexN3R72+cVQqjtXAuYKsgQRsV0ksBmXxEKrwiJv/+
	 3FkQnPHrvSWfrZwCIUhQHJkBOM/J06bkjjVoeR8kvYFMZfFau95FitvXz3BUm4Zb0j
	 Q8oQeyC9V12wFI7iTVtY72GogXHNanNfQdwMdhGz0StlM2Fm4exCQsc+PrfKz5W7Pj
	 cz9m66zWjvI8N4DcUB7WWdVDVdxVCIH9AutKVLQLRASeskP443pt58QsXHFu0n72Kd
	 BLAoVlaz3hWew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E2CC380F86;
	Mon,  7 Dec 2026 15:55:16 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B12C7372
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 15:55:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 95B1C4066E
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 15:55:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SAfNP6sokwn6 for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 15:55:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E85054063A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=VmOfBuVM
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E85054063A
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 15:55:13 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bb6057b333so17558115e9.3
 for <buildroot@buildroot.org>; Mon, 07 Dec 2026 07:55:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796658912; x=1797263712; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=eHvnmMVGIaXZJ0pacdCe3Py31FtwHyJs8C+ossUWyl0=;
 b=VmOfBuVMEjHkqPqkoJUi229yAR7OohL33utELDfll1bXdckQZ/wwNVAS8qPIekSB9i
 njLxTZO+XlA5swFIRJbTvX8B7ivqblAuxT6ZLkGU0GgtMVnkDsuPp+QbrIW9m4ecRLcb
 v9tYxB5hbh3GYoxPxvdIwJmZKBs3ZOWchgqeqQr6IvrUO3pDtox6P6lVFwRPw+PZPfLH
 GnJScd0mK6WDG5+RlP5MBFd5T1/2LtIv4hS/ARnv4iGyE1lo4iMHSWvbB0ZXKJz3HOhL
 w81n08iqoT5a6sjnXe6SXQ0bahgOrQPbs3l4Gs7AF8ngyDf9glMYPrFuyUFTocal/s0a
 ZPcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796658912; x=1797263712;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eHvnmMVGIaXZJ0pacdCe3Py31FtwHyJs8C+ossUWyl0=;
 b=m6KzPaHR52uoI2AXc0n4SxRiqfFjkH73SGMeTPd3BCw33Dhi8mbP2LINuuWMTphnSE
 Qw0bcOoh/m9LkB3FRoBEX9YvyaZ2ARqRaefWJ80VqBN8MRh2DxtQtN+yQ1W5dNnbloer
 1GM5LQPRtx9cHRu+afaGnZR+hqNAJyjEUpT6Z/M2BgGQWB1Rekt3JQGJzyRHRs09ZU8Y
 rtsXC6Rm53NowqRHxTd32WT+XRCcOs+Vzi44yqJlds85eadefL1uP0/unY2XKjOKgAoE
 Xf/DpQuYayYNhO/UF409YZaKjDlsKvXfMbegt255SpiWKcetom4qp53G7M9xCQFOvUpJ
 lEbQ==
X-Gm-Message-State: APuU4Z9fYVDjhm31VzfhGUgCBMMra56T9JeLPFBUbxCpgVqr+9r0NM+F
 yWdXS/ps9noGw9+wFNW+gq7CdpXzEmfFmNzGvE4Rp3SyEmTiNt2zSoXDvjhPPkmo
X-Gm-Gg: AZFdTZexZ8JxH7lsy10N0uZlQQlBLWtkPlCGL9DET4CP45lCUQZZz5slh/H3JrgGSi0
 BA8uA0pGbO9UVD+GbtZbbDxknwMcAXW6UalqtZCEnvX9iNhUNPIxb+rOrE9IcllOf+qn2IpAsms
 shy80SIPIxGDkg9QDE38lEaPAvrjFWW2/edn7qe8YR5MFPesm/3OGAZLSm6+MwlasjAnhZKFBhx
 crk5ogMRTOVH1VdRrCofW357Sor9D/3HLsFAnLkZz9NYSMWooNpf09K882YG35Gb/LPKgTEqwXS
 1MS5T9qxsscQ1IgMUXZ3RrOFku9nuo6o9qpE+8TyH9NRCKFidlDCxmROsr83EZ3o86sMlzFtobv
 5x7tV4VlIP0IKNxaKkCuYRGuwtpr5TPpj1bgaMD304aYDjnUV50a6J9WHia3k9M9lpuSlfA8EVI
 guekXEzcyPe/8sJcgouhXxY9N5A2/vRiGO5s5p8eiv44lg12QLIRr/Lx6/wwBLceo+/oWRvEN/l
 dW8Wr+SOIXy0njueKXlob+lyYKvMluDzXlv/AxDrMx2xZDR1hsYRC34urFOAOIDty0VFC3mYZNo
 AfeEyx84Co0JSpKxjHj9WENmQ/aFpCXry1MKJmkK87lu16Y8UqQitmP0dgqBAP/vKDpvexaL
X-Received: by 2002:a05:600c:3ba6:b0:4bb:7bee:5496 with SMTP id
 5b1f17b1804b1-4bbeb8997ffmr273319875e9.13.1796658911871; 
 Mon, 07 Dec 2026 07:55:11 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbf17a6d89sm97174965e9.2.2026.12.07.07.55.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 07:55:11 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Olivier Schonken <olivier.schonken@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Mon,  7 Dec 2026 16:55:09 +0100
Message-ID: <20261207155509.3458196-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/qpdf: security bump to version 12.4.3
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes the following security issues:

- GHSA-248r-xqc3-9538: unvalidated linearization hint table counts,
  causing memory exhaustion when checking or showing the linearization
  of a crafted file
- GHSA-xx67-gh88-599v: heap buffer overflow when decoding a crafted
  stream with PNG predictor parameters (regression in 12.4.0)

Release notes:
https://github.com/qpdf/qpdf/releases/tag/v12.4.3

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 package/qpdf/qpdf.hash | 4 ++--
 package/qpdf/qpdf.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/qpdf/qpdf.hash b/package/qpdf/qpdf.hash
index dad4fbeb5b..3124f4d266 100644
--- a/package/qpdf/qpdf.hash
+++ b/package/qpdf/qpdf.hash
@@ -1,5 +1,5 @@
-# From https://github.com/qpdf/qpdf/releases/download/v12.4.2/qpdf-12.4.2.sha256
-sha256  8a58af5b6141319287c1883bec8bd1bd545b7567b7fc5e6ce5d25a1c85f36397  qpdf-12.4.2.tar.gz
+# From https://github.com/qpdf/qpdf/releases/download/v12.4.3/qpdf-12.4.3.sha256
+sha256  c65364f01a47bdbbe3347288fcb47974138192b780827ef815fc677429733563  qpdf-12.4.3.tar.gz
 # Locally computed:
 sha256  cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30  LICENSE.txt
 sha256  fb929ac30decb4dc3a2eea2bec6c43296a797c5d2d602deb3784ee39430583d5  Artistic-2.0
diff --git a/package/qpdf/qpdf.mk b/package/qpdf/qpdf.mk
index 659204de6f..78dcaa9a03 100644
--- a/package/qpdf/qpdf.mk
+++ b/package/qpdf/qpdf.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-QPDF_VERSION = 12.4.2
+QPDF_VERSION = 12.4.3
 QPDF_SITE = https://github.com/qpdf/qpdf/releases/download/v$(QPDF_VERSION)
 QPDF_INSTALL_STAGING = YES
 QPDF_LICENSE = Apache-2.0 or Artistic-2.0
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
