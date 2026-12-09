Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F365606A32D
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 06:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=k/Pw2tEz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=AqtzTfg0
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CE4AD4064E;
	Wed,  9 Dec 2026 06:38:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M4uGnWOyi4F5; Wed,  9 Dec 2026 06:38:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2AB344054D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796798327;
	b=aK9s4AepEjBHBbmXyjJA8Mlv6sOMdE4BAnH1t9/XpCss6UFRnIP6c2BbC2KE6gIwbu99
	 Ywx5f9RiWDLLhZ9seOSkIJlVxm4Lb7d0RcmNfVNweP2E0tQRL1ueq+yjxzj0LKOqzsDw3
	 moisJS9qNSmHjf1s5tPMHX5svJGkSMQGEq6r1x33Vrteqf7fXjajWSVdDzANwOGsYCFhc
	 4Tc3O8BNrd/qbVdSLzY2OB3UV/sxuwI7MPjdDdEsKVEl/HllrZWjYoSDGADZoF0Ot5TEF
	 N3JMVjo9MpXZ/WtMg3zyBH6uQafNNH9Z6BBPvl4i6AC1zQUMfv0hiEO3Gby+6Iv74Gg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796798327;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Cc:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:X-Spamd-Bar:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=uJ1qebxM0zwB/6wb1uegBlT4UAUXhy4VRqjqOaJw8yE=;
	b=SFz/xCgIsb9nz9iPOYY4pZPbEFRbvvQgeQPv/zUY39KTkIpINK4F66uTanEqZ4cu7APW
	 anbNyzlRYgiGGsGlFa4A2XGq7xSAWz3XfJZaIkHjx1AFOU27tpX8CzdF2hQF6BcM8Q4JI
	 +wgHYwQsbozHHmDuI7SJFfMTQe3FOppP/Cy9U9dCg43XQk4nak1uop+DQkze0Yi+31aw9
	 4yriS+2YB1Vq/M5c6F6rj/TamE+Lai8ripS5yn2tg/6FmrRAStG1XnzCiBlFjyT0wMdnN
	 H1kseYs5eMsOcscKCN1Wp6Wt1ZY12oFko3zPvehcP2VYmrYr00mPy7k0kgpe67K3nNg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796798327;
	bh=uJ1qebxM0zwB/6wb1uegBlT4UAUXhy4VRqjqOaJw8yE=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=k/Pw2tEzayggnPxMW9Oi+yoa04tRTGrCscpXN5056h2U++vLFdwa8vWliReHeS1In
	 3ljwx0BhNSOTDPp+3WMUh2vVQX7XjyoWAFqIOoo1wO3gxg2GsLEaKGEaJ+NlWiYbS+
	 VqFr6aVlrABWhJvM7CPwSr9Mv+tZZXGUFEvvkC6EmtMGkppLoXy+gGHWSDxlXmSEaO
	 j2TFj+tS1tKAfOU7gXtNEpjUSf0FfP2IeESVTn+7/liriC/XtO0mVtrmfZzqqcPUMX
	 1mLk7fMISwTfh2q5iKEjsoydvROsEVVbROL3wSkbjHqFXl0JsWNspHuAXMzpyTvhhl
	 Ne7nl5Eygbdyg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2AB344054D;
	Wed,  9 Dec 2026 06:38:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1A462325
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 06:38:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0C19B80A9B
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 06:38:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id boa66iH0f6en for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 06:38:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AF1AA80A84
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=AqtzTfg0
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AF1AA80A84
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 06:38:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796798309;
 bh=78n9G/VaLz+9JoeWdVyIVbmI0LQwo++GjRmngxPfFtA=;
 h=From:To:Cc:Subject:Date:In-Reply-To:From;
 b=AqtzTfg0/6QSXWw5R7oR7djT57Lka789eiqa57wxujJ1nj7MDBk2A4SWJYM819GxW
 uD+/vfX808FDbdpKpk9UOWPP0a3FrcAS0bsl/ApghcPGoCdcTsKDc0Kv7+pkU4V7mX
 Nw+wzYkNXAtQi7bYpWk8rZVDU6xOvQBwqzE31zYkK1CDwlS5spx5Zk1LkvdGpRl+0q
 SBrCDKfZqLtBXujbxSWFyQEVLz3mVa9zMyfh/WljurAt+FdVoXREC0rCOCHqWIF5RP
 gq6zJWwRfDcXg5v7hjc5rwllEq/SBkjSGTfsKamq809EY3Uc8hn6XS79+EaLKFby3F
 myomM7EhdJBZQ==
X-KAS-Sym: v3:f51bdf72230551df:CKdKPk+MRhofm102B9PBN/o6GFG/B8/mRZuXBYP+vtxsx
 tXwM2153I3SqRspQ/WerfwIh9pPwQ9k1xt9oULiLHU0f+P350HZcJCzpYk2s8ZDd4DV44S2Ukd3
 mE1OyMR4SRyg8EBye0Nxuai7dglCWPgZs8aoRHtRt4PkHPyYwYBW0xt3PlDlJF9Py+uyE5j6rc2
 m6lxYF+1MQe2GFsM/Ni5mnsfqus4voPmKiR93+RuSDHY1d9+3waYNuDu4hotZMjw0uVd/B7DdXw
 wP/lPZPBhV5yBuvPRnkf47nxZq/Ph47vECpzsHH2xEKtgm3l74ZYdVip0UmjwvhvZoaE+STA==:
 /ivuAC79PfF4kdnt8TNiy/OY6XE4uso9MN1wpyhJ/1ftaOwV8adjLoaEy/sneKg0mcrjoBi5KtY
 aUpBgO5/DVqPyFwLwh6cN77Ih352jJfFdTdgfxleSasVJ3TPPLG5IawXf/unEtkO/rme00IIGIO
 QIU5FJ58LfZohD1VW2N25wS6Qm8pinYcpWlluFAjNgO5i/H0KbudWJx8mCimcGfZt6h8FmtE4al
 P9xCyB5+yxYgLAzK+raWWC7EzkxUfVbpB6Z6ZtNNxZPRtVRXBBh/HWV1ui/IIfii0XDcnVs2FP+
 2ryrLB8WUuCXIcbGvVNVmVpMzlhr5+YjttaWo0cebrdoRiTOLywvq68musVDhMo3hatbLw+5lds
 rfoFWJKDmPOgUGK1p0aX8UsbF+jF9T1WjnrgKICaWv0gjFbyEGiRWxykMImTakcXIwrOFM0U92P
 RjxGscdpg06uPSgJKw7kAFupLRDIdfKP03WLaOgmFgmIDNoNXmh75efrgspv6BoplR7XWMmmzJ+
 mr3rJV1uRmx8roOdxwmjEvgTbgEgipCty8V09N420ZoXQy+LsT/yCzS5MAXqKtVXNIpUXir1XGF
 aBxFTFlPJsPW1dArYfeX1Bi04qHnRIAySfl9L5z6GfU=
Received: from fli4l.lan.fli4l (p54a1b917.dip0.t-ipconnect.de [84.161.185.23])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 5CD30A4C5C32;
 Wed,  9 Dec 2026 07:38:29 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:53256)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xbBJs-0000000044B-47bC;
 Wed, 09 Dec 2026 07:38:29 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Cc: Gregory Dymarek <gregd72002@gmail.com>
Date: Wed,  9 Dec 2026 07:38:27 +0100
Message-ID: <20261209063828.203173-2-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209063828.203173-1-bernd@kuhls.net>
References: <20261209063828.203173-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: -
Subject: [Buildroot] [PATCH 2/3] package/sofia-sip: bump version to 1.13.20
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

https://github.com/freeswitch/sofia-sip/compare/v1.13.19...v1.13.20

Removed patch which is included in this release.

This bump is a prerequisite for the bump of freeswitch to version 1.11.5.

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/0acb77d87589e9106c5c1cbe854b0ffc20d74f06

 ...001-Fix-build-error-with-OpenSSL-4.0.patch | 42 -------------------
 package/sofia-sip/sofia-sip.hash              |  2 +-
 package/sofia-sip/sofia-sip.mk                |  2 +-
 3 files changed, 2 insertions(+), 44 deletions(-)
 delete mode 100644 package/sofia-sip/0001-Fix-build-error-with-OpenSSL-4.0.patch

diff --git a/package/sofia-sip/0001-Fix-build-error-with-OpenSSL-4.0.patch b/package/sofia-sip/0001-Fix-build-error-with-OpenSSL-4.0.patch
deleted file mode 100644
index cc1d11f7f6..0000000000
--- a/package/sofia-sip/0001-Fix-build-error-with-OpenSSL-4.0.patch
+++ /dev/null
@@ -1,42 +0,0 @@
-From b21b4cc7d0dd4c3eae1a98a3fa38f4cdb2e5a385 Mon Sep 17 00:00:00 2001
-From: Ravi Kant Sharma <ravi.kant.sharma@canonical.com>
-Date: Fri, 17 Jul 2026 16:41:11 +0200
-Subject: [PATCH] Fix build error with OpenSSL 4.0
-
-Upstream: https://github.com/freeswitch/sofia-sip/commit/3cc785eeb186d6103ea628d15ec4915f1a59be1b
-
-Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
----
- libsofia-sip-ua/stun/stun.c | 2 +-
- m4/sac-openssl.m4           | 2 +-
- 2 files changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/libsofia-sip-ua/stun/stun.c b/libsofia-sip-ua/stun/stun.c
-index 22ca7c7..aa4b574 100644
---- a/libsofia-sip-ua/stun/stun.c
-+++ b/libsofia-sip-ua/stun/stun.c
-@@ -1368,7 +1368,7 @@ int stun_tls_callback(su_root_magic_t *m, su_wait_t *w, su_wakeup_arg_t *arg)
-     /* openssl initiation */
-     SSLeay_add_ssl_algorithms();
-     SSL_load_error_strings();
--    ctx = SSL_CTX_new(TLSv1_client_method());
-+    ctx = SSL_CTX_new(TLS_client_method());
-     self->sh_ctx = ctx;
- 
-     if (ctx == NULL) {
-diff --git a/m4/sac-openssl.m4 b/m4/sac-openssl.m4
-index 289d3e1..76ba9f2 100644
---- a/m4/sac-openssl.m4
-+++ b/m4/sac-openssl.m4
-@@ -30,7 +30,7 @@ else
-       	HAVE_OPENSSL=0
-       	AC_MSG_WARN(OpenSSL crypto library was not found))
- 
--      AC_CHECK_LIB(ssl, TLSv1_method,,
-+      AC_CHECK_LIB(ssl, TLS_method,,
-       	HAVE_TLS=0
-       	AC_MSG_WARN(OpenSSL protocol library was not found))
-      ],[AC_MSG_WARN(OpenSSL include files were not found)],[#include <openssl/safestack.h>])
--- 
-2.47.3
-
diff --git a/package/sofia-sip/sofia-sip.hash b/package/sofia-sip/sofia-sip.hash
index e852c92000..a42415b09a 100644
--- a/package/sofia-sip/sofia-sip.hash
+++ b/package/sofia-sip/sofia-sip.hash
@@ -1,4 +1,4 @@
 # Locally computed
-sha256  99389b574dfcff5775b260dd9ef1bdd2bcb5a42e655bd229d477e488e658064f  sofia-sip-1.13.19.tar.gz
+sha256  151d990e3e289825421fe1d75287b3f1c9be162bda448cb591b563c34b6a6096  sofia-sip-1.13.20.tar.gz
 sha256  e1c0890440efe31b6cd2ee2abf895eb917c787799f079133f5809414d90d5d60  COPYING
 sha256  b402ae58cf355b33be8fa023f704a039e3d41ecaccd2bbcda43ca31d703e4556  COPYRIGHTS
diff --git a/package/sofia-sip/sofia-sip.mk b/package/sofia-sip/sofia-sip.mk
index c0d15878fc..8cd4bd2744 100644
--- a/package/sofia-sip/sofia-sip.mk
+++ b/package/sofia-sip/sofia-sip.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-SOFIA_SIP_VERSION = 1.13.19
+SOFIA_SIP_VERSION = 1.13.20
 SOFIA_SIP_SITE = $(call github,freeswitch,sofia-sip,v$(SOFIA_SIP_VERSION))
 SOFIA_SIP_INSTALL_STAGING = YES
 # Fetched from github, no pre-generated configure script provided
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
