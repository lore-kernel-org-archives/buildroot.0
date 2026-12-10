Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AF8E606A325
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NpdoW88F;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Up+GmGQQ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 242D140C59;
	Thu, 10 Dec 2026 22:39:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kZM8rRVR74zL; Thu, 10 Dec 2026 22:38:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4B1D640CF3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942339;
	b=bmxn15Nlm2imNMt7YIiscFvSC6/DdW9lgpQwYZm8GcKLI+VMthQP2xUWb5IWJcTPE1Tm
	 KKuxpBvALNU/lzlHgzwmB2qFAAw8RWOgMOjh0UTe4pbc5LpZKhCuzebD608pcMNwX7Mjz
	 ij/GLyRRl8L+La5mGps0FNPz+Nf16FjFMB3fb/PZeEK3KZY8/HmE3j6CKHyz1Jv98ykcg
	 kRwQMjP7cD/4mpA1N3VkgZf15KPdnS0HN9JkqxyGoTV2Nl/mFKQqsmtEHGiu4ubUWH8c4
	 2dzYoaAj8VCaqdIr7g8QsVcx7I6ZMrGTdm7pM3y4Sp+PqD1By2vxQiU8er4cKIx3nZQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942339;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=+K4ulK3sVYXgqXBHWPXC3JL9PVcoAtCu1vTxD0Yn4Us=;
	b=ZnPP10RiDNZc03U+JJ+pD1VtrBmgpbuMba85mUjl5Oi2MT4vBZbHqyCUMkeU5snJwFlA
	 TD5nJtV/F8bRExLt6oPG+mmjph9zaufq656Aqoh5VJpFXjZoteEjvSgrbxzca4wyCFlUT
	 GnPQRoZ8gS+uDBfoKucWpptWzW0uttGWxPznZ9tXqe66xFkXAUbxFmDucaKcOfc27BUsc
	 pw8yyFdu3KDFODYGMZ2QR7jfEizhM7laO8LaT9ShgHUH4j16kSFWhALKPVhueaBcVzU1t
	 nxlAk/7GlCF9nTyuYMS1UNyNik7lxaxDMzDIZJgA4n9LhxPUAWUcQq2e4hxyQnPy5kQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942339;
	bh=+K4ulK3sVYXgqXBHWPXC3JL9PVcoAtCu1vTxD0Yn4Us=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=NpdoW88FNe7T6jP7GerQjEPDrX90+oTLB5zmHGC4n+3hoP8cHLPUUu7Fg+Cr0BM6C
	 NtbMAwVV+gDla3ytSjNsDfOktKUT+O29S3QtBwwd4Onx+uCbN9HD9CLIZFV4Vqb6Hq
	 L+Tg/zLbvjzP5Y1p3R4nNmiKVq3wzITANOdTWPMf0lJRkawd3vLAi5L/FOFNnHG2aw
	 MROlKmD7KsQ0oFn+522Vfx870iWzXdAh3CpEtw392eb5i5aBVtRXcaRRZ9DE6ew9qB
	 dDzgxuCgJvCmhLFiafQUu24+KVANtX4qTRJbd+vogf+ZP6QZaSIqlQjlqjV/t67DTZ
	 HhFJbSyJWyB9A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4B1D640CF3;
	Thu, 10 Dec 2026 22:38:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 31BB8D3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:38:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 046A840149
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:38:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y2Cl7gctZFVn for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:38:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 16DE640658
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::335; helo=mail-ot1-x335.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Up+GmGQQ
Received: from mail-ot1-x335.google.com (mail-ot1-x335.google.com
 [IPv6:2607:f8b0:4864:20::335])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 16DE640658
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:38:53 +0000 (UTC)
Received: by mail-ot1-x335.google.com with SMTP id
 46e09a7af769-85ac281604dso222718a34.0
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:38:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942333; x=1797547133; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=04O5iOgLFvqHfGlzB3AUrDGW/AXDsCt3RBykBdsVZfg=;
 b=Up+GmGQQPSmaJFRG1gD4KXXTPTCEgAte+UYVpgHuG8rcAq6fB0q18ZhvBwDG6ERx/e
 kpIXarNUAwsrnuSCqP4AnqACmRr6fRU5H2Yo8MM1/pobH88p9Zozk4iBVb/r1xw8GX4d
 6Q8J20Oy7Rb643TNCbxsFVMCbnEUKIjZTaBAKi+DyrIr0tzXPL5YT7LiekivuEgdxixy
 Z7tCw6RmboCHuYGOr8UYJn+t1OgnhJ7tY946LB3ntrrEpwJemxC140ThoyqJLeBY4o5C
 Y3lETWHUcz+Xb5AA4t+pA9SH3gK/X29CYxTqNNn9CeNP+gxmrpmvLRkBzbG0rjgiyuRR
 SurQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942333; x=1797547133;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=04O5iOgLFvqHfGlzB3AUrDGW/AXDsCt3RBykBdsVZfg=;
 b=2a6+gDx/21O6lNPlCIUwE50bsVQqN7RvCYwLvjztGiXlIy+5qZkDybwHEBL8sPN/zE
 FLeMpLYxDHHVHeE8ZlgNwugj0Go8Y39znoRkWl7mJNFVOlJVDVr6WEbzPyeL2p5vlLp9
 JjBHTL8kywRzTCn69EsmZveYMpuvEAB8+SvJg5zHaEX/Kln5CZ3EkMu7C4IiyIDR76O9
 rYaa49oix0qmm/34FDhMhDwFhTIXMJo07GnmUXEPaekJzK4GFA1Qi/II/ixaF3To7Trw
 wcUD7TsSbL9g+Y0K8Tby1Dz8+Ad3vjaIhof7ZfWfy1y8LM5PHmqOCP2Ja9sLDf/+Li0D
 9psA==
X-Gm-Message-State: APuU4Z9RSGFSnNMpFcD3hpz6Agf77uvmVVQ2qgO7DZCMFLtmUuP2IIMd
 JOcZsbHUYSOChQ+mwn48iKyrtwpU/dgqZ3hX241j94mBdPVUeJc2I8zDAF8FbIrl4JQ=
X-Gm-Gg: AZFdTZcaXxhs4AyevZAOTehjABcfJNp2+rK3VBGrzLoobkkj1WKlqkwVoWVYgnIlzJh
 vhPP90C0WYHv0fRISq+lSYBlAK1El02pHvT9KhvFncUZY8+CDHiNoXU2LfKv/bweZI1hyr0QQVK
 WjZeJ37oPq5MgDkh88BtED25Sgo88PC90WMQxUAqS/wROkh9snxvTrUnQmXdsgSfpqV3vm1p2uJ
 lzeR8LKsoorT4l/JTjVVxPWaqE5iSoxIPp3YFA5NRASnjTXW3k43e38hLCPhok7e+rkZiNugTEh
 N2264N6+g/QFNe0RNlCClmCdKo92/oHeQgXpCYwAVXyCJzer63eUgBXVvowh5315iEv1NkGYmpf
 kggSAMdL6d42mHkwOqUcg/aZjvStNaaukAAwDFFAeFNgjbCuPQMSyo1g9RwUC1QXbfgWeyUlSI/
 aKsXzuZymNy7/yngviiego1UXjZFSTrKzrOwzpX5Rpd+pG403TT945OcmxzWu/2iKK3bQEsok0U
 Xzq7w56YvV1p+Lx+tGsR3gjdCWOoKvd6vdcVThOf3afbQUfywfVeAVuVVlyt63TC4SYMgFs3s+Y
 AKf5PHD4jwzSmgQGVYyAhid+R64snF5zWURqfsxHfaeedgrfFy7wnGbznFP6zZjdBmgHSQyyYEE
 vRAiIALXt0CndvFgiwmupO7i7P7aOPG7FAYslNvoi0rvFdVnwlWU0rV7MZyRQPpPslq/KfWX7zf
 p0Y0kEsHbdZISw6H4iVJzsKVstpoclG9oRLDsjGhGMXGu8r1qNJRuzOplYFOTPD1Fi9u94u8zeI
 fOAwodjDrrDDYemUdxI0CzQ
X-Received: by 2002:a05:6830:4c0c:b0:863:acd7:a725 with SMTP id
 46e09a7af769-8645bf9aa73mr1270846a34.6.1796942332652; 
 Thu, 10 Dec 2026 14:38:52 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.38.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:38:52 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:22 -0700
Message-ID: <20261210223840.3536640-8-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-dtschema: bump to version 2026.12
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-dtschema/python-dtschema.hash | 4 ++--
 package/python-dtschema/python-dtschema.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-dtschema/python-dtschema.hash b/package/python-dtschema/python-dtschema.hash
index 5acbcf0e05..b1b7fb6007 100644
--- a/package/python-dtschema/python-dtschema.hash
+++ b/package/python-dtschema/python-dtschema.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/dtschema/json
-md5  5409d40ee24f16fdda2814c63ecb9a4f  dtschema-2026.9.tar.gz
-sha256  d50aa00414f09b7aadc776afabe623915b8f94e59d6eddef80920d6505cba671  dtschema-2026.9.tar.gz
+md5  204328596cdd89619552a8a838a58784  dtschema-2026.12.tar.gz
+sha256  5e87cfb6e157ce9d04f39fab7f7091fa33cade6fb8714126121c72a8cf8a6726  dtschema-2026.12.tar.gz
 # Locally computed sha256 checksums
 sha256  ca0d66263406dc684fe9db60577b234f65ffdf620d7e041c708e969447b69111  LICENSE.txt
diff --git a/package/python-dtschema/python-dtschema.mk b/package/python-dtschema/python-dtschema.mk
index 6f6b0e6b18..6759bc94b1 100644
--- a/package/python-dtschema/python-dtschema.mk
+++ b/package/python-dtschema/python-dtschema.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_DTSCHEMA_VERSION = 2026.9
+PYTHON_DTSCHEMA_VERSION = 2026.12
 PYTHON_DTSCHEMA_SOURCE = dtschema-$(PYTHON_DTSCHEMA_VERSION).tar.gz
-PYTHON_DTSCHEMA_SITE = https://files.pythonhosted.org/packages/25/61/0ec805ea47bc1411bcecc65d2f9fcb129455c0f859624fdc06c4a22f8579
+PYTHON_DTSCHEMA_SITE = https://files.pythonhosted.org/packages/71/28/0151f4df6475bb1ee0d6ac5845e2b66306ed7b14fe66ead83070335015ff
 PYTHON_DTSCHEMA_SETUP_TYPE = setuptools
 PYTHON_DTSCHEMA_LICENSE = BSD-2-Clause
 PYTHON_DTSCHEMA_LICENSE_FILES = LICENSE.txt
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
