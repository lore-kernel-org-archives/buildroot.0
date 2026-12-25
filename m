Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C772F606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 10:21:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qSFjvVHq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=BAIMGlk4
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3D85E60658;
	Fri, 25 Dec 2026 10:21:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3B_2w4eUoSz0; Fri, 25 Dec 2026 10:21:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5C71D6064D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798194083;
	b=INZpM5yfxgMyFNrvcb5CCCCbHCVEI5GOkrkSGYRPI5g1LfzjivzN7s8A1rd+AXIx819S
	 BZW9qqf5zt+MkxMMRoKDnYJv2Zzo/I3tqOvy2JHCD1E0tAJ+D4kSYJSdeMbmkcd/hyKRY
	 E98pTE282i33hQTpscCZ5oB6MttPJZIv3zXnrHZDQl5uinrbUVw5lik9mlVmc83BRp5pR
	 Zrkc6wrOfVBw1aRpf0DisNKbv5h3PCtA0RYkqfDtG6EDwF60TiWQ4IJBhsfII3ydtyXR3
	 3XsKOprIZajBXX9INhkbRhTJOQ+KyoWCae/GXwdrEDZWbAgQLCAqGCFaQ+74mTnBjgA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798194083;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=F560g2+p+XUZ+GCeyoik/YrIyU8U5oWXbsvTdss2qw8=;
	b=TCr7bqRRZ2MxffXAnYqfCbULjibwCyAtg/w87vrU+UA1d1X+sJ/gERr0bDycBzp5B8sl
	 YXwd0m0VweSQjkB6J2u6CiBFC59OKFXaXz+Pp31aC6/m5CKfkhvYWo0ve0nxzgOBCL39J
	 zmxrrZtUY00W2Q9hDhezM6nxVJn3ftOoACjvrwbL29agE0Q+/EQelJKaLy9EAg9vbLaJC
	 wbmgDGrFiYrnJZ9yCmiJUAKSiggZNeagtYms2mZ5rAnZ6TZYwLnRQ7nS9iwzHG1c4Q9uz
	 XvvHoYwVNGzJVw7IbmZEaq4fDKNwHZWlzJgt0rjE4BpGOixS8fd3NT/5lLtNOulQFtA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=BAIMGlk4;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798194083;
	bh=F560g2+p+XUZ+GCeyoik/YrIyU8U5oWXbsvTdss2qw8=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qSFjvVHq0aRj7XWHQj1uPq9w+XUeJzyCBtLg1XAdy7LwzXQBOyNb6RI/ChiS+OjPE
	 +SgxQL9bVZS7pcFARJIHqrabxp34LV5b1I/Gs4LZo7qjLG5cc+PTqvFDO+cQLxjCTr
	 jxfBivaSVpDCej7V5ncG8Eat7GokAaGWCFSeIVBWkTsU8H16lL5wYRRxMwEKskeSzf
	 inoJIu7y54YNe3hNLibjvg3IWBSAzGX72gLPZjde2iZYY7eMJAcex6xqs3OFRj40bN
	 JKCyulnYs0c/Qzx5gHZj1QkAa93JK1gd4xvMZgkQCxlfckbswwAVTQ2HNr4QzBmpli
	 je/PDeiYHOnfA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5C71D6064D;
	Fri, 25 Dec 2026 10:21:23 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6C00A2A8
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 10:21:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 519336064E
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 10:21:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xlukl0LTN1qR for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 10:21:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 13B216064D
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=BAIMGlk4
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 13B216064D
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 10:21:12 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h2QAxvmm7ct6mh2QAxEiYc; Fri, 25 Dec 2026 11:21:10 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798194070; bh=BRg4lQo6z36ebszDs9WQPRK1/y8ZfeLyBTgV1EbcvbA=;
 h=From:To:Subject:Date:MIME-Version;
 b=BAIMGlk4vqNzclTAFSMxRiwidNoprHuVua78UoaJYrdW4Ya3Ul4PwkGKWXDRu0l5w
 F3kJa13/vjASSVxA3No3NwzcJy4k2XpsvVMkSDqVfGDuaBab7G4M4ukz+5ul+h66SL
 aRb0hqRyOZirZ+8iRJXqA5mySwytJboRczPGAz3Gol0qiNLZTHcl4wyPeMnnDtOWel
 iU0L4J1JZvDKbyhG51s3BUY3DKjsREY8w/OlXWoaypkdT+mvzLb2s35GH7wXFVzhre
 NHspwcBJkmljHkZF7wpalhoitFR5pz5KfWLNsPgXWlfF+9kQboEpTH5DQtLI2AmQRO
 BK3r4OFawth0A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Simon Dawson <spdawson@gmail.com>
Date: Fri, 25 Dec 2026 11:20:38 +0100
Message-ID: <20261225102048.829656-4-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225102048.829656-1-giulio.benetti@benettiengineering.com>
References: <20261225102048.829656-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIQ6aAdEW+NtZswSmCpmvR+hZaXwRkV6gxTxFbMgbJoCbFayVdJGNNd862zziSNuhsKHsEJsd1+plksAvgCnNwiJ2O8QBNn2kcB8cdP/vOPGKp2AVSqK
 3aIas568oPTwkAufZpZYxxWToO1gOXDqIXjEDKqEW0SmDEfzV6+yy5oP7b8//xKLZpKbOfsjFVoOiskzrzhcKbApGFh+y0RZoqnXKeb91UqRsWNwOn4nqPyF
 vEbmTpAWrOtkV8DhMN9qodULJ+iO9IDNxbEEDTLNO0Q=
Subject: [Buildroot] [PATCH 04/10] package/neard: fix parallel build with
 tools enabled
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

nciattach includes near.h but its object file can be compiled before the
include/near header links exist. Backport the upstream change that adds
the missing prerequisites.

Fixes:
https://autobuild.buildroot.org/results/65e423ab89f75b8dcd0ab3959b96e723bfcdb995

Fixes: ab65f51ab80b ("package/neard: bump version to 0.16")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...kefile.am-fix-parallel-issue-w-tools.patch | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 package/neard/0001-Makefile.am-fix-parallel-issue-w-tools.patch

diff --git a/package/neard/0001-Makefile.am-fix-parallel-issue-w-tools.patch b/package/neard/0001-Makefile.am-fix-parallel-issue-w-tools.patch
new file mode 100644
index 0000000000..43e24aca58
--- /dev/null
+++ b/package/neard/0001-Makefile.am-fix-parallel-issue-w-tools.patch
@@ -0,0 +1,36 @@
+From f7fc9ae8a97182499133cd6f34a8185f857acfd7 Mon Sep 17 00:00:00 2001
+From: Nicolas PARLANT <nicolas.parlant@parhuet.fr>
+Date: Thu, 2 Jul 2026 18:32:23 +0200
+Subject: [PATCH] Makefile.am: fix parallel issue w/ tools
+
+nciattach requires generated local_headers too
+
+In file included from tools/nciattach.c:47:
+./src/near.h:41:10: fatal error: near/dbus.h: No such file or directory
+   41 | #include <near/dbus.h>
+         |          ^~~~~~~~~~~~~
+	 compilation terminated.
+
+Signed-off-by: Nicolas PARLANT <nicolas.parlant@parhuet.fr>
+Signed-off-by: Krzysztof Kozlowski <krzk@kernel.org>
+Upstream: https://git.kernel.org/pub/scm/network/nfc/neard.git/commit/?id=f7fc9ae8a97182499133cd6f34a8185f857acfd7
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ Makefile.am | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/Makefile.am b/Makefile.am
+index 592fb7c..1f6fbaa 100644
+--- a/Makefile.am
++++ b/Makefile.am
+@@ -263,6 +263,7 @@ $(se_seeld_OBJECTS) \
+ $(unit_test_ndef_parse_OBJECTS) \
+ $(unit_test_ndef_build_OBJECTS) \
+ $(unit_test_snep-read_OBJECTS) \
++$(tools_nciattach_OBJECTS) \
+ $(tools_snep_send_OBJECTS): $(local_headers)
+ 
+ include/near/version.h: include/version.h
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
