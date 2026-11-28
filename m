Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E03F606A31C
	for <buildroot@archiver.kernel.org>; Sat, 28 Nov 2026 14:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KGCXY+Gj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=MzTxABHv
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 68E0840692;
	Sat, 28 Nov 2026 14:37:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vt-BDn7VaFIU; Sat, 28 Nov 2026 14:37:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8D27240688
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795876665;
	b=UizEzKOTIPK0Rrjg/JGOeU0SiAdjtyxBWNBO6qBzfQdGUhrwX5F0QVCLU+Iyajlow4+C
	 Yv/0o/QANtxOgMT+LfBMnx7BazIv4Wiuc1jW19B0wMi/ED4M1BZzvafPOHPxjpZW8R1sk
	 wIU+8AuklrNv1Qeo+REfUs10RevusTqr0DESIT2KbSVZ4lSJCzMHX6xekh8kjVyQsRLX3
	 8O0ohSv+35j0pT7XtKqCsMo0n8Kh2DTS2R7sBSoKYcxZt3fcUJ2rDO51bxMQ4WoUKaZhQ
	 KCwl73UixZevTFVNnAyUyMJPWE09oBAAaWeu3fcuCSCgPFr+JgVRL1aza9aCD3tPWxQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795876665;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=+XzyhJh8H7X9UZiAb5JZDSQg7BBSsDUyqF3vNn64Lek=;
	b=hy5gWFZOkWDysPZF6P2GcE4Ao4MlCfHlxyXtM6HiszUZtP5RlsEw2O9C2ppMQZlgpM+Y
	 d7qfyUbnuv5uQmfaJqdu2+lgko2+GGicUB0nbwo9LDVPi/hhziF4GgPH5xus3FgzXzXJ1
	 Qc8GK5PabVhokg2ZwpCQ+LRIhF/w77ovWWTttYmKYXX016yZ0QN3GLMe08qIOF/1WQmTE
	 Bgz54WbvxbKgU8YTuufH/I0lMEGl99er5v9BynQ7TNKQCggHGADgzJGWXJpDnf5vKtC7t
	 +n939vetf1ZoTBNuxFlOoQK/vV6m2yOTRpmK3ryEr/gjGnQ3QrZNLs6D6a8vf1yjZgQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1795876665;
	bh=+XzyhJh8H7X9UZiAb5JZDSQg7BBSsDUyqF3vNn64Lek=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=KGCXY+GjMkDb63ytZKNDJ7yGClvJSdYK35g+bWLxM13ibn5ns79pzDamjgsB7dQqA
	 CrTYEyVJOwSPEpd5vRhHwiUGjP8jijjtyB/AO6A8+0qasRJxpHN3Q+Zz6H7xnrME4s
	 XCYFB0/PJeh/ItYEw+f6UDHMNBH7+VgMOgxDXKit0JSpyAG55r5yRwbmYGCm5IklWI
	 6XvktxH6g1XZ55G1Io3JtMYEf1EDI4aCupd9qlC9t9WbZo0DqgMuT8999m1MAnQ+cR
	 c0PJIcG9YPc+kPXdfNhnVgHXujliYV0FbWwQmv4ZEYxxKod/kKJ83AtZUBFRFJPp5C
	 pJsuSujkJ0h1Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8D27240688;
	Sat, 28 Nov 2026 14:37:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E203D3D9
 for <buildroot@buildroot.org>; Sat, 28 Nov 2026 14:37:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D41CE400E0
 for <buildroot@buildroot.org>; Sat, 28 Nov 2026 14:37:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C3v8tuScosE9 for <buildroot@buildroot.org>;
 Sat, 28 Nov 2026 14:37:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 40D3D400CD
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=MzTxABHv
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 40D3D400CD
 for <buildroot@buildroot.org>; Sat, 28 Nov 2026 14:37:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1795876645;
 bh=ucmSIuE4y4bveUOwyqeLTXBBkXz++080dASG5ZwdCN0=;
 h=From:To:Subject:Date:From;
 b=MzTxABHvpESkWsJ+MYEN+pqsKvHtiCHxgGoXBR44Z4T1xn+3BJPfFMkJAzVsdHdsY
 RvyBRFQOWWPPG1xYEDudFf+W2yEREGtVn0hYxRcRy40/jdpC41l0+qJGJjcFZq6cHo
 4G6aWN6JoOLQQZ3bGSypVZlbzPC9oHSAiUYF+sxtW9N0RKtxxMHIDniSVgreVQiUXO
 0qzEqB/9uh4vdJSfMrrz9dmc0JOoyWlo9dihLQ1MCmnRrq8VrKiKV9o1J9xr7RsAz9
 xBIyvdKNWXdT3lOTWsSZreeA9FBrrO+T9EZBI2ifiGOnrcIgOlBSOuyRvDoLGQNPoJ
 Y0sM42ZeiW2/A==
X-KAS-Sym: v3:f51bdf72230551df:IVRVEGNjUsOXRFauXlN5x7HTTDuu/xCUMzXaOG4iIKEAp
 0Tre4w9njR26K82LkyAFqu2qcImR4xA1EzNjFI/rrB1y3oOfxVogkyYIJq91QaI7Z5exg/VQQy9
 L2QB0Zgq+nQLbUIqt551ir2aJHA4iVZlxgt33GNA5zvCkDcy3tS/BQiCsjEXmglyaweuy8d5PXf
 pcpyzAuIsW7rSvTzTepSf+a//1MgSVHNXqttlpUI29vJXDsX2pfoL0T+IEUyoyXV+z5cng45COR
 JKi5keBvigCn9jYhlSxNjGrvcHl3Wf8QoUqufObhxDbH04EcNTkqN5bQCDnKUU6pNp9ZitoA==:
 cqigR684jWko0YO71YkFSXIWbONe8L78QLw/yyRT74DYvQQDkE/icmlm28y3Sd7zILtz4zAZo4X
 VEnx+OOoLr+NntJ/qYSlAJA1fQGbzMUp0jRlIA4ZunNF7citkizBzb7MDU9OPPLfXs9BTh7X53t
 KQEwjGx9VAb98HQ7cAdaecwEV1H8Lpb8EkBQJFAFolWRQCMWlKWliFHjaRODcSoKSXqQhrtSuGs
 jLr5U4RTf6gyGUFfOiGnNJ9zMKf6975u5qfuJh1Eg8orjaDruVPTbotfWx08g4UGk/9bCY6GNes
 3SvD2Loag88YIrLMaAPrTIFcj/Opdy1xoQsAjVI0u3Yk2lC8EF7NXv7TJq75YDREteyZhMiSA9z
 OINR7s90Lb+iuvaVMprJDlVjkxfAKuL/v5HXi3tMjVbbxt0gErvniLzdfAlijmefsf8Wv5xl97R
 JuhkT6qqexntPE2gBfQB9U2jBf78gzXhkSJ6h4W4m8YoAF6PVu4PSuTM/kW83I9H6VGWu2CoLKB
 +7qr8TpQQJKIBDB3dorTFrpqHWnlZLcy9jR5CKNIEgiSnUPXoGLNl8tOqh3iZzXj7P60AVXnN/7
 ozFZ
Received: from fli4l.lan.fli4l (p54a1bf23.dip0.t-ipconnect.de [84.161.191.35])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 6C3CFA4C4E67
 for <buildroot@buildroot.org>; Sat, 28 Nov 2026 15:37:25 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:39690)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.2)
 (envelope-from <bernd@kuhls.net>) id 1xXJYK-000000005uY-2RNr
 for buildroot@buildroot.org; Sat, 28 Nov 2026 14:37:24 +0000
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Sat, 28 Nov 2026 15:37:23 +0100
Message-ID: <20261128143724.1278360-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: +++
Subject: [Buildroot] [PATCH/next 1/2] package/intel-mediadriver: bump
 version to 26.4.3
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/intel/media-driver/releases/tag/intel-media-26.4.3

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 package/intel-mediadriver/intel-mediadriver.hash | 2 +-
 package/intel-mediadriver/intel-mediadriver.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/intel-mediadriver/intel-mediadriver.hash b/package/intel-mediadriver/intel-mediadriver.hash
index 3b5fdd12b3..8db088c2f3 100644
--- a/package/intel-mediadriver/intel-mediadriver.hash
+++ b/package/intel-mediadriver/intel-mediadriver.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  93e82dc3c3682feab12b8c861be8762730349d09d8c20f7dd78c0f533049e24a  intel-media-26.4.2.tar.gz
+sha256  eb19d3aef73c57a72ca4272daef16b6398a548db28aa7e175f83686ecd10df6d  intel-media-26.4.3.tar.gz
 sha256  74979d5aaee78b8da82e3aafd415a216b6131dfff6d95d6930927c8a4e3bded3  LICENSE.md
diff --git a/package/intel-mediadriver/intel-mediadriver.mk b/package/intel-mediadriver/intel-mediadriver.mk
index 871e52f04a..8ce98ded8f 100644
--- a/package/intel-mediadriver/intel-mediadriver.mk
+++ b/package/intel-mediadriver/intel-mediadriver.mk
@@ -6,7 +6,7 @@
 
 # based on https://software.intel.com/en-us/articles/build-and-debug-open-source-media-stack
 
-INTEL_MEDIADRIVER_VERSION = 26.4.2
+INTEL_MEDIADRIVER_VERSION = 26.4.3
 INTEL_MEDIADRIVER_SITE = https://github.com/intel/media-driver/archive
 INTEL_MEDIADRIVER_SOURCE= intel-media-$(INTEL_MEDIADRIVER_VERSION).tar.gz
 INTEL_MEDIADRIVER_LICENSE = MIT, BSD-3-Clause
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
