Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BD88606A31A
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 20:11:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=j+uflIqg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=EFbS6GWn
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E7DAA824DD;
	Wed,  9 Dec 2026 20:11:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kmpBSthGv5WD; Wed,  9 Dec 2026 20:11:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5341C824BD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796847100;
	b=Agwrp4Z0clEM1CFckjZZKbHyszFhmClXAnKZaKSsiXHAQ/GLAryiBdrvVdMfs3Er1Et2
	 AHpN6FjOx7jpY+qeKvadWFVSxRlAJooKdSZ4hn0UXrRLxHGq0WeDTY507FZ/JIodPuKmC
	 llkUVLuJ0v9kHAmRkPy2gJPUGGmy4GbsPFq01tUkp5dj5Vmvz4SeXXKeItpBmhH3tkEWK
	 AJRFEk3/MEIYlQQUItBcaybwsLLjsfipJioPmiVH5C94illW0Muf1DCLye9/6O2SDSBXl
	 +PUxkaUf7LfqpMfKhcdkkhnuFDN32RY9aIm+bwWEzsc2lVJNrz0XTnSJ2HI2wGOaz8w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796847100;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Cc:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=pQGyYOzMvjhbWaf5l6jR8RuygBy2OfTi3kkbjAW9Z8E=;
	b=GIHV+dL3Mg63Q+pS6AhAYRuoDWaN8AZXrNY19SbsiQGpna1Kw4wlUsmf9iKyEoPa/5K9
	 1BIAd9r937znWqXHezUCGmr7/c+BT8jLew08a1gEc2tgyp9HWHknUoehEpjF4io4z/4Cy
	 AofxebY5JqokP2AWHZbwx8v1oUoAsOGO2IBQdnWCV1P6zIuogdcQr1woDEWoP8/bv5cgq
	 3drsfxbkVliLseuByS40yIdnAHmnjYkl0jaqBOG/zYqqur2TR4KlUtO6Hix9tnnrUvEtr
	 FIVtttP73sVb2rAxQbT1bbuGN4GEjHaCSEEIsDYp14mlCKJvfNnTbKr82mQmqxqmh7g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796847100;
	bh=pQGyYOzMvjhbWaf5l6jR8RuygBy2OfTi3kkbjAW9Z8E=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=j+uflIqglBaYSEjHLSPtmUggUpX659CV5ZU7M/rEvH9IfJ1AOZ4cl1am4bjvhej1P
	 iJdqqwNs+uszhELaTPX6K4a1ZHlXQSXscyDiDtKA5fbVoX6Jh08Ie2ArTgndPCeLtM
	 sV3l6JlrWX7SymobsjkVVs2vHeO85+osC9NTQZ5KVbjq/ftPNh7c6CGgWf6DmVlLuG
	 tr3gLj2dvBwlU7AzQGkK2qp7IAj1ihB2QUvneMQP+CWpi8MgKfzWxbXdvxZCCMVbkA
	 KW5fIoxPgJgMwIftxO377hZeJs2jqDlYFvyTmNPJqtfO1ru94fQ4NEA6SfJTYsWzD/
	 5gjezoOGx68hg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5341C824BD;
	Wed,  9 Dec 2026 20:11:40 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 07C7D2FF
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 20:11:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 04FA740159
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 20:11:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XBeGBK9jvhMq for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 20:11:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3087240112
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=EFbS6GWn
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3087240112
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 20:11:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796847075;
 bh=fZRuingaGYFHFSiMR9rpjI4orZRN/wX6AL+iMuX3OCQ=;
 h=From:To:Cc:Subject:Date:From;
 b=EFbS6GWnCk/5OoViis/LmIavJCi/4KSimHxIHZV3Qxb0qssTYj0IuI8weXwQOlT0B
 DQS12Hm+ySxl/twbDweqwqc8cvSGZAukc18AiF7cLPr/vwwrPqrSv0F66M5BRT7DOJ
 Hda3TAiSNhzUD8wDbHVcdk/N12nOBjShZ91wNcZ2o2Mixb7mMZUnh+/KU3TESsXSww
 y1b2M1NbvEcBSvNzzSERPs6C6JWzJdK6qbjHdiT3l2pN+ILq89JlrFzbZmofs9fzlt
 q2oj6Y0en+zU2WocHepa5NkgmSwYNQQM0R0/DlmK9S3REb5DOsimIXekayxIDNpS6R
 xHfHld/cEjmYQ==
X-KAS-Sym: v3:f51bdf72230551df:Z+rvs14upuMEgK4Tpo93XH2EefcrEfdca4DWWzuKFXAm6
 CHIsIpG+lpRpX6PHDzii9vFqW2KtyRIYeVHDVf189v+ilL14Ae+n11vuSWK7QJxTDH7de8kK/ID
 1qM3u/6j3faqCo3UvnTkzWB7FbkZAqKpXg7+o/he3A+E81oMeyYfxYfDvVA1N6F4unb1ZWiMdlG
 CIg/TCAnwO2POix/89eQSd6BR9BPj2PlU8qCCdri94pWivVxGK0/5FhmyyOPBxmkcusxz0XP7Qj
 K8bvm9W+c5D/M3ink7NCIepRhGMPSur7pbxMmTnlQ1CBm24u3PgksOsEH4A2RImMN9z4QvAw==:
 vbjVgc4qYRUvvr1Xhs7ZitScmtbKxVS8aYVPSlNoO13QtrEANujdNCVveJeqP4Z6QEYgnd4kA5f
 sdc4fSbQ/yEOf5lqJ1YbmZr+TrkUGRhU9ZccehmqZ5MOamSKifSVrt7feufBg67EhlG2V8tBZzJ
 WO9pPbtkyyBZJwHql5i8yzIfCQXKbpbiWWPPeuedorSUH4Enx7HQmZJXg15GF7BTZV3qmViGHGK
 hxu3y3LwgTk/wORb+VnHcaYOvfje9iM5ENnBmmK97rU1YgMvpOiU8lsSyYTbbh166gAnFzm/mXM
 j6YWOfx3ovgjCOA98HsTdjCRYWmObH3tGDJQYjEAo3LAKhO/EequFvw7fm89IW193NJLh5D/dWS
 ipUtoOCT5cAQ4PCzaCS2rAQFzY90vqaPiMdXyACsP0Vpo7m+dAFE2hFrRdiCT0BM7JqIgvSwNpJ
 +BOHkqAHPqiU6xEub0btGhbL4Rd4hCJ5/WRZFgFDvbfv7NIFjI+xwwU2+EuSOjDcNSXD6V0Y8Tp
 +vAtxwqF38mxh4pPlRNH7h1oxu2xrTgFYfNpObUfkcsi/9nlUXDmE72RmeP4BqCfyqE2QO2hgXb
 JgVa/GfZXRBgeZP5+d3xGiK1MDGwsoCsTfnBB3ZYO30mwpyBmNEXjhCQVFvpa0Y=
Received: from fli4l.lan.fli4l (p5b3a0ee0.dip0.t-ipconnect.de [91.58.14.224])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 97999A4C59A1;
 Wed,  9 Dec 2026 21:11:15 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:42412)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xbO0R-0000000089u-2glr;
 Wed, 09 Dec 2026 21:11:15 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Cc: Joseph Kogut <joseph.kogut@gmail.com>,
 Romain Naour <romain.naour@gmail.com>
Date: Wed,  9 Dec 2026 21:11:15 +0100
Message-ID: <20261209201115.3945579-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: /
Subject: [Buildroot] [PATCH 1/1] package/{mesa3d,
 mesa3d-headers}: bump version to 26.3.2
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
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://lists.freedesktop.org/archives/mesa-announce/2026-December/000878.html

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/42630201bad852d755a3868f0a7b605c02789c37

 package/mesa3d-headers/mesa3d-headers.mk | 2 +-
 package/mesa3d/mesa3d.hash               | 6 +++---
 package/mesa3d/mesa3d.mk                 | 2 +-
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/package/mesa3d-headers/mesa3d-headers.mk b/package/mesa3d-headers/mesa3d-headers.mk
index 42091f4f9e..29e123241f 100644
--- a/package/mesa3d-headers/mesa3d-headers.mk
+++ b/package/mesa3d-headers/mesa3d-headers.mk
@@ -12,7 +12,7 @@ endif
 
 # Not possible to directly refer to mesa3d variables, because of
 # first/second expansion trickery...
-MESA3D_HEADERS_VERSION = 26.3.1
+MESA3D_HEADERS_VERSION = 26.3.2
 MESA3D_HEADERS_SOURCE = mesa-$(MESA3D_HEADERS_VERSION).tar.xz
 MESA3D_HEADERS_SITE = https://archive.mesa3d.org
 MESA3D_HEADERS_DL_SUBDIR = mesa3d
diff --git a/package/mesa3d/mesa3d.hash b/package/mesa3d/mesa3d.hash
index 1a3d9e3ece..88fa090a77 100644
--- a/package/mesa3d/mesa3d.hash
+++ b/package/mesa3d/mesa3d.hash
@@ -1,6 +1,6 @@
-# From https://lists.freedesktop.org/archives/mesa-announce/2026-November/000876.html
-sha256  4e4e438eac7b840a9383988cbb7c08dad8041da544b9319fc26d319fa7348961  mesa-26.3.1.tar.xz
-sha512  9d56fe98a0b3199f671363c1e3c195eaf5a7465cff6b4fddf6663ca2272537f950b666c466468f5e94318d660f6ef503c4e523feda42c0d1ef89b31392a26272  mesa-26.3.1.tar.xz
+# From https://lists.freedesktop.org/archives/mesa-announce/2026-December/000878.html
+sha256  a517285df253e605b5f5cb3ed600c2b2d44540e32ce46aa118d244bec89b103d  mesa-26.3.2.tar.xz
+sha512  5310730e3f3e4b8c258667dc0d38cb363da9ba29898ab20f47616e229817ca023ba6b2e660abf4392f72911e3211320d36ead699d09a615b3316060cbfd3b31a  mesa-26.3.2.tar.xz
 # License
 sha256  0d1a0472ecc81830e75c20d59b0ea02841e3db21255e0ebad97ab682c54d6615  docs/license.rst
 sha256  323c587d0ccf10e376f8bf9a7f31fb4ca6078105194b42e0b1e0ee2bc9bde71f  licenses/MIT
diff --git a/package/mesa3d/mesa3d.mk b/package/mesa3d/mesa3d.mk
index 1f20df6344..2e451601d1 100644
--- a/package/mesa3d/mesa3d.mk
+++ b/package/mesa3d/mesa3d.mk
@@ -5,7 +5,7 @@
 ################################################################################
 
 # When updating the version, please also update mesa3d-headers
-MESA3D_VERSION = 26.3.1
+MESA3D_VERSION = 26.3.2
 MESA3D_SOURCE = mesa-$(MESA3D_VERSION).tar.xz
 MESA3D_SITE = https://archive.mesa3d.org
 MESA3D_LICENSE = MIT, SGI, Khronos
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
