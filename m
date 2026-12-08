Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E625606A31D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 13:17:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mMmGwf/M;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=p0ANTkpD
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 06E72405CB;
	Tue,  8 Dec 2026 13:17:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CB4ApXcGUucz; Tue,  8 Dec 2026 13:17:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C58904059B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796735872;
	b=izG0YqBvI09cxqoTDM9c6qRPzZ2fMMftk2Hj0dIEzDsH+9L0p63tbdppAdQLDTWlRyDZ
	 kEMX1FNSbnpJWfGAJNJibDQm+QQiDjMAcYFvViE9vcwlVdkkFiwCJ+AksAQKNQQ+aq525
	 WPl5XwvIeKPNhDAK/jz7W15/+42RZm3MRESIhe5jCn2qAMPDQa1vwwr/3ydCuNmPED34c
	 M+ybXQ5EntM+SHDgyevjqoMixsJDlXJ1isWHF5201eV8MyDA+vrZpCr/LDIORje3vxTdC
	 GlrrPRMI+TglpYaRr7prMO4P0d1Fz+kj99S2N7RcBrtrfXMyiGLJRbvnUcrcaztgJxw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796735872;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=+QnXPdtcKvzbUIDcOhbsEI16v182yBBpCepKljsrl0w=;
	b=pbELF+0rnbnlJX35e2u1XSSmP82mnRA09COiTVcPU4nCThFr/9nfQwsT63mu5i0GHrj9
	 aHWjdfrX5PV0rdqdnXxobI/yg9GPPZbM5iExbOTze2/ykhdzvwP9qpAGjNgnmFtLCnb4U
	 8EY3FzZ/mqL9MTBpcoymXkM5iBs677lUtk4QYm/Ti6TzxZJG85bXZ2cXnTKJAmxfJ0T+O
	 rXzVqqpSwA5ocD9LWqbAFqr4Z7bzexJ22kf78pqt62QVPbm6NFkUSK14Vlinh+CLXgXkm
	 wLpYlNgMmF4GFJ4J3ZhOvPA5UsaIkjwcGDisoSpNRIDyuYVxrh+HCHunX8mZC1LYzig==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796735872;
	bh=+QnXPdtcKvzbUIDcOhbsEI16v182yBBpCepKljsrl0w=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=mMmGwf/M2jX8XGRTKGSemobjtUNoJ5bfQP6rnWt925PuIMk03HHl80SVHkYalBWbx
	 eflZBtJSygRrYqqyHNZVqKPO17EuUI7NMnYKWr5p0pCJRenr+g/7b7AzDd8feMjV08
	 ZsKiJjmap/xuoiSrDt6nJLYQdkKoOqli1BaCFcr0dysBkRLrJyQihmXgbX876py/bu
	 bb9MBckAC0H8/VcXvxiAlPvrPffyEb7f9zolZRFHnl1JOo1k5zBRcGtDW0BdfbLxZe
	 u4VXTib+h7JqXkXkRim7gspYt71isF8jvVY/hY8lrkdqF6AGaTFpRJgWOPjc/W9x81
	 CUeO73cbAmm1Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C58904059B;
	Tue,  8 Dec 2026 13:17:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 33DAE37D
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 13:17:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 25B9580DC8
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 13:17:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z4JfPFTnYeyA for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 13:17:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A21AE80D45
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62b; helo=mail-ej1-x62b.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=p0ANTkpD
Received: from mail-ej1-x62b.google.com (mail-ej1-x62b.google.com
 [IPv6:2a00:1450:4864:20::62b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A21AE80D45
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 13:17:50 +0000 (UTC)
Received: by mail-ej1-x62b.google.com with SMTP id
 a640c23a62f3a-c5578d07096so126156266b.1
 for <buildroot@buildroot.org>; Tue, 08 Dec 2026 05:17:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1796735868; x=1797340668; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=s6UuiuexplAJA9ptpyolssd2DDUl7GElKKSbGVlvoV4=;
 b=p0ANTkpDAfvhJ8BNaJb8oFSQToSa9SmhGs0lrBcbDrnrt5nviixN3gYqkGDAps+tQx
 MH+Z/4zUYSiXTsqfntZiqyZ+eeGTkU3Auid3ONyJkG/YOtfdC1F9XDH5NtWrDeG+1PUk
 iSVmhxrEZl4Sy9Lk6VZdrwNhjKCTH7rRoNIfHR3OcactddtUoPkEP+QobsLddDOIc8G5
 cRUbtMnvm83N1ITeb0cGFuiPgKIB3K28q9yu9Kjk5HTGL1uDw/7+xd2pCUYBoqzQYtFu
 5vvkS9h9YdHcryPwp9Pam3UdSJhlPreEfKRcfngZDJ3Ph7bdp4PuY8bVBuD55SnXk6mY
 pJfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796735868; x=1797340668;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=s6UuiuexplAJA9ptpyolssd2DDUl7GElKKSbGVlvoV4=;
 b=TlYHbnKCN2EUuiH4HBSF/XKHidhWFZjHYD+L1OlCjfYsc/R+d3+m8AzuwSrNYDC8+H
 XMsDkFOyji1L3dKRDGgjg95skPYHOc5HUBpnH71iME6FlBfmo06nAnzrJfyJFbi2TvQn
 fE/JHJRLXJw3VkPzEn4hn5n1dhW22Gl+GQ0p2TI+KWPRubuN/yqGFeNqzq8Ke/YS6Sdw
 CPZtwOM8t/1e5O+TqGE7zQjWZ9Cp9HHp5eYoHxhDXk5IuPjiwxoMQ8KVsjjxbsdXe64G
 uXt2HkOvVhGS1gir5Ul3C/j6LU6fipdel5pJeUpfVGeEs5ZiohI/++czaaiZmQYqjgDg
 I94g==
X-Gm-Message-State: APuU4Z/P3hL+Ox1ndUSycsTN03z38WhtAwgBKzfOf1WHJL4EPabyLfE1
 Zh8hOSZimIHLKS1HTiittaKlu1BJ/y4CrWlCsCRNfKXK5Z3TgWbGEBpihITxgA==
X-Gm-Gg: AZFdTZeQJ577IlxVPppxQW8COghvBVSrCGuRK5zPBeIgPwY9eJ9ghUyU4eTUBBdFI/j
 zb4ksVP3brTXLVyv54ltnTZwpdkT2aAmW0xh9mSOedz+LDF/0MfBzY1kDQVLcGb5Xh6zy4IqH8i
 r11OW4Opx4PtTpfmOqVAiRxcGZejNntahCkhVCVdz3UK50pUUFxB+dTtBScjE1J+GDPZ6aykWP3
 W23G2bJdVGMJUOXG9N6+N14Pi61yhWqMtkXfjV6VtIE+2aT0AUVN2XnBByWDKDndDaSrkeOtg6c
 smV3rN4/3W9E2OTZJDacb6G2y128KU5kwzVY3oFgw2BjWnVyj5254GjmtaSgaB6gFerdsAT1Ect
 Lsx6CdIT2P26QyjPzmRUVSVpq26Tw7W+eaLAKogx8hAxe8sV4J/axvCv4XFa7dJU3PWRe0ZfEOd
 2NSCbSSJyh2rl+5aixi37aNJ+8Obr1oThZ6+ivLuzNHPlS36Eg4xBUgdSkE8KXEQLKstn/TjdwF
 L9uvKZt9ZH1QbJnDJnJdBCWsVRMAjse9iN9yS+BQbFS1pjj4zlkL6qHRwSXZaH7Ngn7XwQ0EGUZ
 S4LKZwt2HdaQDBd8boVb9FYGd5qV/+bYZUo+m9G9Y2yPhbUU7uGLW7W5HEJ4/LTAvhbKCImVSkA
 493rPydae
X-Received: by 2002:a17:906:4756:b0:c55:7331:add1 with SMTP id
 a640c23a62f3a-c55770abafcmr132732466b.28.1796735868031; 
 Tue, 08 Dec 2026 05:17:48 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5502199ccdsm323864966b.80.2026.12.08.05.17.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 05:17:47 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Tue,  8 Dec 2026 14:17:46 +0100
Message-Id: <20261208131746.4146943-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/bird: bump to version 2.20.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: =?UTF-8?q?Adrien=20Gallou=C3=ABt?= <adrien@gallouet.fr>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The BIRD project moved to https://bird.nic.cz/, and the old download
location now returns 403 Forbidden:

HTTP ERROR response 403 Forbidden [https://bird.network.cz/download/bird-2.15.1.tar.gz]

So switch BIRD_SITE, and the URL in the help text, to the new
location, and bump to the latest 2.x release while at it. 2.20.1 fixes
several crashes and buffer handling issues in BGP, RIP, RPKI and the
filter code.

Drop both patches, which are included in this release:
- 0001-configure.ac-fix-build-with-autoconf-2.70.patch, and with it
  BIRD_AUTORECONF
- 0002-BFD-Fix-missing-keyword-declarations.patch

The netlink code now uses the extended ACK support (NETLINK_EXT_ACK,
NLM_F_CAPPED, NLM_F_ACK_TLVS, NLMSGERR_ATTR_MSG), which appeared in the
kernel headers of Linux 4.12, so the build fails with older headers:

sysdep/linux/netlink.c:87:35: error: 'NETLINK_EXT_ACK' undeclared (first use in this function)

Add a dependency on BR2_TOOLCHAIN_HEADERS_AT_LEAST_4_12, with the
corresponding comment.

The README license file changed (new home page and URLs, reflowed GPL
notice), the license itself is still GPL-2.0+.

https://gitlab.nic.cz/labs/bird/-/blob/v2.20.1/NEWS

This is not caused by a Buildroot commit: the package has downloaded
from bird.network.cz since it was added.

Fixes:
https://autobuild.buildroot.org/results/4406a09011725469abee4c3b83729a457a244aa6

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
This is meant for master. For the maintenance branches, the earlier
patch that only switches the download site is the one to backport:
https://patchwork.buildroot.org/project/buildroot/patch/20261027210620.2197343-1-yegorslists@googlemail.com/

 .checkpackageignore                           |  1 -
 ...gure.ac-fix-build-with-autoconf-2.70.patch | 33 -------------------
 ...BFD-Fix-missing-keyword-declarations.patch | 31 -----------------
 package/bird/Config.in                        |  7 +++-
 package/bird/bird.hash                        |  4 +--
 package/bird/bird.mk                          |  7 ++--
 6 files changed, 10 insertions(+), 73 deletions(-)
 delete mode 100644 package/bird/0001-configure.ac-fix-build-with-autoconf-2.70.patch
 delete mode 100644 package/bird/0002-BFD-Fix-missing-keyword-declarations.patch

diff --git a/.checkpackageignore b/.checkpackageignore
index 2920fee580..9b89fee574 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -201,7 +201,6 @@ package/benejson/0002-Use-print-as-a-function-for-Py3-compatibility.patch lib_pa
 package/berkeleydb/0001-cwd-db_config.patch lib_patch.Upstream
 package/berkeleydb/0002-atomic_compare_exchange.patch lib_patch.Upstream
 package/bind/S81named Shellcheck lib_sysv.Indent lib_sysv.Variables
-package/bird/0001-configure.ac-fix-build-with-autoconf-2.70.patch lib_patch.Upstream
 package/bmx7/0001-Fix-schedule.c-378-36-error-SIOCGSTAMP-undeclared.patch lib_patch.Upstream
 package/bmx7/0002-Fix-linking-error.patch lib_patch.Upstream
 package/bmx7/0003-Reorder-includes-to-avoid-ethhdr-collision.patch lib_patch.Upstream
diff --git a/package/bird/0001-configure.ac-fix-build-with-autoconf-2.70.patch b/package/bird/0001-configure.ac-fix-build-with-autoconf-2.70.patch
deleted file mode 100644
index c1adf48424..0000000000
--- a/package/bird/0001-configure.ac-fix-build-with-autoconf-2.70.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-From aa5bc6d2e59c5257d777a45ee4a0e0a784c44244 Mon Sep 17 00:00:00 2001
-From: Fabrice Fontaine <fontaine.fabrice@gmail.com>
-Date: Fri, 5 Nov 2021 20:58:41 +0100
-Subject: [PATCH] configure.ac: properly evaluate ac_test_CFLAGS
-
-Since autoconf 2.69 and
-https://git.savannah.gnu.org/cgit/autoconf.git/commit/?id=76754e04fce5f6a7701bec57b057020585df2ae3
-ac_test_CFLAGS is set to ${CFLAGS+y} instead of ${CFLAGS+set}.
-
-Just test that ac_test_CFLAGS is not empty, to support both cases.
-
-Signed-off-by: Fabrice Fontaine <fontaine.fabrice@gmail.com>
-Signed-off-by: Arnout Vandecappelle (Essensium/Mind) <arnout@mind.be>
----
- configure.ac | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/configure.ac b/configure.ac
-index 64181d29..b4b3fcfb 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -114,7 +114,7 @@ AC_SEARCH_LIBS([clock_gettime], [rt posix4],
- AC_CANONICAL_HOST
- 
- # Store this value because ac_test_CFLAGS is overwritten by AC_PROG_CC
--if test "$ac_test_CFLAGS" != set ; then
-+if ! test "$ac_test_CFLAGS" ; then
-   bird_cflags_default=yes
- fi
- 
--- 
-2.33.0
-
diff --git a/package/bird/0002-BFD-Fix-missing-keyword-declarations.patch b/package/bird/0002-BFD-Fix-missing-keyword-declarations.patch
deleted file mode 100644
index 29ec8abf7b..0000000000
--- a/package/bird/0002-BFD-Fix-missing-keyword-declarations.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-From e5b582868c5fa7e185a12023784adc8df7b8c7a2 Mon Sep 17 00:00:00 2001
-From: Ondrej Zajicek <santiago@crfreenet.org>
-Date: Thu, 9 Jan 2025 00:30:37 +0100
-Subject: [PATCH] BFD: Fix missing keyword declarations
-
-Some keywords were missing for BFD-only build.
-
-Upstream: https://gitlab.nic.cz/labs/bird/-/commit/c386369645e584facaad88ec292f2fe0bc70d974
-[tperale: backport v2.15.1]
-Signed-off-by: Thomas Perale <thomas.perale@mind.be>
----
- proto/bfd/config.Y | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/proto/bfd/config.Y b/proto/bfd/config.Y
-index 1a7474b0..70b09ad8 100644
---- a/proto/bfd/config.Y
-+++ b/proto/bfd/config.Y
-@@ -21,8 +21,8 @@ extern struct bfd_config *bfd_cf;
- 
- CF_DECLS
- 
--CF_KEYWORDS(BFD, MIN, IDLE, RX, TX, INTERVAL, MULTIPLIER, PASSIVE,
--	INTERFACE, MULTIHOP, NEIGHBOR, DEV, LOCAL, AUTHENTICATION,
-+CF_KEYWORDS(BFD, MIN, IDLE, RX, TX, INTERVAL, MULTIPLIER, PASSIVE, ADDRESS,
-+	INTERFACE, MULTIHOP, NEIGHBOR, DEV, ALL, LOCAL, AUTHENTICATION,
- 	NONE, SIMPLE, METICULOUS, KEYED, MD5, SHA1, IPV4, IPV6, DIRECT,
- 	STRICT, BIND)
- 
--- 
-2.49.0
diff --git a/package/bird/Config.in b/package/bird/Config.in
index 5e32194c2f..e9c8679cb9 100644
--- a/package/bird/Config.in
+++ b/package/bird/Config.in
@@ -1,6 +1,7 @@
 config BR2_PACKAGE_BIRD
 	bool "bird"
 	depends on BR2_USE_MMU # fork()
+	depends on BR2_TOOLCHAIN_HEADERS_AT_LEAST_4_12 # NETLINK_EXT_ACK
 	help
 	  BIRD Internet Routing Daemon
 
@@ -9,7 +10,7 @@ config BR2_PACKAGE_BIRD
 	  use configuration interface and powerful route filtering
 	  language
 
-	  http://bird.network.cz/
+	  https://bird.nic.cz/
 
 if BR2_PACKAGE_BIRD
 
@@ -83,3 +84,7 @@ config BR2_PACKAGE_BIRD_STATIC
 	  Enable Static protocol.
 
 endif
+
+comment "bird needs a toolchain w/ headers >= 4.12"
+	depends on BR2_USE_MMU
+	depends on !BR2_TOOLCHAIN_HEADERS_AT_LEAST_4_12
diff --git a/package/bird/bird.hash b/package/bird/bird.hash
index a781e314df..1cc51134d2 100644
--- a/package/bird/bird.hash
+++ b/package/bird/bird.hash
@@ -1,2 +1,2 @@
-sha256  48e85c622de164756c132ea77ad1a8a95cc9fd0137ffd0d882746589ce75c75d  bird-2.15.1.tar.gz
-sha256  94c53c84320078920ac1f0d49c81a4e9004512f534521a58bdf145acbcbc2cd2  README
+sha256  553dca02a9b324e3787b1d71334896d7f4afe00dad4c758c401a532bb3e86be2  bird-2.20.1.tar.gz
+sha256  84f7198340dba2b8fb4db2f23c9ef645350761d436ff2be6fd323c7da785675f  README
diff --git a/package/bird/bird.mk b/package/bird/bird.mk
index 34d7912954..1598b9c919 100644
--- a/package/bird/bird.mk
+++ b/package/bird/bird.mk
@@ -4,8 +4,8 @@
 #
 ################################################################################
 
-BIRD_VERSION = 2.15.1
-BIRD_SITE = https://bird.network.cz/download
+BIRD_VERSION = 2.20.1
+BIRD_SITE = https://bird.nic.cz/download
 BIRD_LICENSE = GPL-2.0+
 BIRD_LICENSE_FILES = README
 BIRD_CPE_ID_VENDOR = nic
@@ -14,9 +14,6 @@ BIRD_DEPENDENCIES = host-flex host-bison
 
 BIRD_CONF_ENV += CFLAGS="$(TARGET_CFLAGS) -D_GNU_SOURCE"
 
-# 0001-configure.ac-fix-build-with-autoconf-2.70.patch
-BIRD_AUTORECONF = YES
-
 ifeq ($(BR2_PACKAGE_BIRD_CLIENT),y)
 BIRD_CONF_OPTS += --enable-client
 BIRD_DEPENDENCIES += ncurses readline
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
