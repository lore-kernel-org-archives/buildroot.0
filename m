Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FA4A606A32E
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 15:28:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gLYDXZQM;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=TdDAqOAi
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 64DDB60ABE;
	Thu, 10 Dec 2026 15:28:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PQiUG7ptIlsE; Thu, 10 Dec 2026 15:28:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AA63260A58
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796916500;
	b=QjA0RzjtmPeKl/Zo8DzQ5rPLfv+wG8E69AUyMulPv4mKAx7eANLJ6n8PVbU3YQd2P0CD
	 B5HyJmEfInS2zuSa8YJMeXKKGZhYcelBglVIZvTqqCEkvXjh1fYhOhP1SPE/rjImnXEc/
	 xUSJrLs03EqeZ7m1raX0js/M+7dL/QOpUO6b2A+LNOgg2J/AqmEIkJ4Qr2Xs2DMMoDVg5
	 l9Gj7qs/nrM0a1Os82Osiuf9FjcrtBW8mfxa4FAgOg+48qQd8wS0Y7EGsYXOJ6MqbmAtD
	 w5dGA08/qrVm5x9T6IZrmt9vQymiaitQKI7sRyO+lSf+nqS+KTry4wbaQ8/Q4+Ks4WQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796916500;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=+m2YhmPrrPlFV3LJnKrA3GMm+wlOVCLZG7ULenORBeA=;
	b=oF9mP+wHXOQPJYTtyP5S7NkO1mp41R6m1U9BRU204TA6XUO4YfsuKR2fsYaQYUOsIadd
	 OnmCL0X7wNjgaWuB7KmYzSgrK6PpRPg4BE6CyZo0LYZzJB5WbEb6KXmMcFAKf0Wp0qEp1
	 YUI7ksXNSPJFcgmdE0MKhMqcjB+DgLyyzMzIGxfiyH+QA5REDQS7peQF9XLzNWYXlzGwg
	 YJKD7860kDH+l4HkfDXsN1VqJumuKGxCOvjca7eJjEPS+9vcWmSVx6llLQvcilH5AffSz
	 LMhmimhWIDUEkXwvQtOLFiw7pln7F7isO3jv/m68cng9oxwjUlbB7Y8X8S2wwIyoREw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796916500;
	bh=+m2YhmPrrPlFV3LJnKrA3GMm+wlOVCLZG7ULenORBeA=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=gLYDXZQMQBQv+1LOvLcUIvzEulePNjFqjVX/KM2ENgp//W47PS3SZEDo4oiRhgiiT
	 1hVZHcrFMHkCP2gQzEfYiLniazD6PWji40R1pElMiTIdtdoLY79NfrGBQmeXX6NFb3
	 jodugOjW+I4V/tng0+Oe1X4c73FgrARcr4znYN8ldZWdW4egb03EGq6VeGJkes+5fA
	 Lx2uIAgbHiSi6S9kCU4xHuPx2r3H/a9B29oUmYh9SEAt6iYDEPS7wQ+NFQIrBzQjNt
	 Jt8tNbJDE/Chelp8P5TJWDxo/6qNcgd/k5ZDg1uv1m75gbMOwyB2/pFMKWT8dlP66F
	 D3lhK5ROHp56Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AA63260A58;
	Thu, 10 Dec 2026 15:28:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 24638317
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:28:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0A1E740634
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:28:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kUV2NKwsUt09 for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 15:28:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B814F40622
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=TdDAqOAi
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B814F40622
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:28:15 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bg44xdrDq6VShbg44xXk18; Thu, 10 Dec 2026 16:28:12 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796916493; bh=3+RCxRVGiTXvCXwIR+iF9VyXR4D0vgFgSgD3iT19TIs=;
 h=From:To:Subject:Date:MIME-Version;
 b=TdDAqOAiXDjLCoJ7RJWkrd2RiGgUH39MD8ldmWT8sAgSb2I4wsO9Z0q2ooDrzJc8t
 JjVsr7rkmsczWsqq5vJVn4eeZjyRSuPRTJ0amBsbuGH4N3uJPJi/f5OImA9hFMfCER
 dETVCXYvGfdNEywr5HmIanO8VER+gyWSObnD4E4LwQpqwd9fjT+0pr7ZKtRHAUCdnG
 t/Fyqw/1J5pISi5kGe+Gh9dfAE2+/BEnA1/RShyeqZOi+nuBekRCPq4OxNvtcZ157V
 Dtc3rRohEZw9YC5Ki0DZPwC6OVRBjYysJel9P9mSx52vtLK07RQPWr44QDn9PJ+5Vx
 G4HZeuWmbrtlA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Thu, 10 Dec 2026 16:28:12 +0100
Message-ID: <20261210152812.3801409-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJqc55OpF4HR5M4/ylf3acraUUkmpGsSHBsoYvx/ZxObCKtv5rmtclgL+uo/og0VyI7ezPtaSAqNRYQrrrQ7jodjk5u5PAFPKURvRWBLmakaBR8k70bs
 rbdDgaXRCiwWlfSQkjracdikhldYjddrDmx3Ld9+ZTwWICvqjMCzPBn8G+LMhmVXN65VAz+Q/GoCLLoUSq9WJLtgJdJWRp1OT7UhRmxS+5LWHB9er42Jnvbi
 MAxtFRrJZgP+0/VFXR6Sdi/hv49op/rGd0n82Jp7WzG7+335rcMIJL8uWU3geLmd
Subject: [Buildroot] [PATCH] package/tmux: bump to version 3.8a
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Bugfix release, fixing several crashes and redraw issues. See:
https://github.com/tmux/tmux/blob/3.8a/CHANGES

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/tmux/tmux.hash | 4 ++--
 package/tmux/tmux.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/tmux/tmux.hash b/package/tmux/tmux.hash
index 0b50aa9127..08744c7a5a 100644
--- a/package/tmux/tmux.hash
+++ b/package/tmux/tmux.hash
@@ -1,4 +1,4 @@
-# From https://github.com/tmux/tmux/releases/tag/3.8
-sha256  e79c699c7e949dccd0a4a125e17b8d1261e311b16979dbc8eb34542f3966d82e  tmux-3.8.tar.gz
+# From https://github.com/tmux/tmux/releases/tag/3.8a
+sha256  fabf29af2d69e2760f3d07aed912f281907290a25ec4459e31e4b8cff154d0c9  tmux-3.8a.tar.gz
 # Locally computed:
 sha256  2116115d46eeb1e736acfa562eed14fe6c34760794bc5b484642fe694adde0fd  COPYING
diff --git a/package/tmux/tmux.mk b/package/tmux/tmux.mk
index 74a8633bde..5187fbd994 100644
--- a/package/tmux/tmux.mk
+++ b/package/tmux/tmux.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-TMUX_VERSION = 3.8
+TMUX_VERSION = 3.8a
 TMUX_SITE = https://github.com/tmux/tmux/releases/download/$(TMUX_VERSION)
 TMUX_LICENSE = ISC
 TMUX_LICENSE_FILES = COPYING
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
