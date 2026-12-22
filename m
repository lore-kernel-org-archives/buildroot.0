Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7C98606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 08:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EqKZMx5s;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=nBk53um3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7086B406BE;
	Tue, 22 Dec 2026 08:40:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6nehWdkoZj1b; Tue, 22 Dec 2026 08:40:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 88F5E40693
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797928821;
	b=meapM43P3/yZt2GpW+31v02m2ciNJ+GE24I710IUHt+c5VJeGe5NLMHcs7ZOe3C/QLYl
	 iXbZU7satcz/J7BA0zgzU4SYFFoY0Rhr2jM0pkNzh/vmDUX3W+OdwfISPZuwSXnybpc4k
	 oE3ijh5nLWZ8pg5SGyB4MPhULHDdXtx/tEMtBOh+E8oNP1ihow5UpScygrLW/qqXOB6K+
	 RPi/Zk7Kc3xm8nc1ovl1SZQx4oeIqaIZcUYDeS0fb+tLc8/5oMACmoHgzsfKH7kLN47qh
	 HRQOxhJ+R6apa2SP3q9UMof6NgYsmiMCHi+e5K3TsPKxXSAcw9MRhyrBwSBxsW0Y82w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797928821;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=AVPwIrFixrLmg1HYV164mzfIlUnyrMG37u3k6n8HNv0=;
	b=jBU+OHAe4Y8SA0DC0Uvoihu6hwFc2pBk3PBVEfUh0B35OqZfMyquHpuf4WpA79pyn4rY
	 N3Tg21qI85xYJpmyQb5KSPJyVbnsPzpwfCGSnx+Vo93CoWOjTgerr1opAyWoLFlB5sHQX
	 xOhXTzA2fLiyDOBs//Dh0YnyTgLtqmya/Fmna7Z0OMe1PdOHlJ7sXm7ZzfbL4tXYv7mDH
	 d8zesgq4ZYoO032aJ76nKQMFMb5Z0winSulyWOfkegUdaxagk3d70sF0z7ajUNmUjNKDx
	 zR8CYbo97UrmDlFFeI/Ebm+uBS4WVVJKVHpY5Mn1lc+KUJD8wQuB9gB2I+W+Vzjv0Yg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797928821;
	bh=AVPwIrFixrLmg1HYV164mzfIlUnyrMG37u3k6n8HNv0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EqKZMx5sjjUMGwOWSapRVuSZNy8aViZQgPAgHJRX1zGKkDat9Di1zJfpuw5P4ZpBl
	 P+rQ7KJseSCmbhyj5cLIBY7qkOfaRqq64/AMlob61INc+pmy4g3BnCspx3lMNJgazo
	 B1ChaL5iGY6yW/ezNXXSVh32r2vg0c5jG9p8ycP3Lh67EQBpUXVNftFp/OzuBCep0V
	 vOPMOt7x3bjXq2kgXzrmyBoyBC7xOO0gsTuHBlcAbJJfByFn+LpGS0mw1K94Z6s2Z2
	 ruP1LhD0062uYpKgdIXkuAgi4N6YPPe8rNngwy3sPfcqXbmLAaL7SNFYAvs/zMHoFc
	 pnd81vLU5YdMA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 88F5E40693;
	Tue, 22 Dec 2026 08:40:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 239E51A6
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:40:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 213A26080F
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:40:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xw5dH5Rl_pZM for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 08:40:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EEDC460816
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.131;
 helo=smtpcmd04131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=nBk53um3
Received: from smtpcmd04131.aruba.it (smtpcmd04131.aruba.it [62.149.158.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EEDC460816
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:40:16 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id fvPsx6cqLtleFfvPsxIbMU; Tue, 22 Dec 2026 09:40:16 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797928816; bh=1nM/pU9n5A6ZWgbs5HnEFq8cePxU0/SX+IiNlmQ6r9E=;
 h=From:To:Subject:Date:MIME-Version;
 b=nBk53um3zmOu3qSubzMQA1554/VvIVNXjoKYD7yUpTs54H7K5jzcsqqlPu8/1O95v
 hG0tKzXqyiU/1PUcMSBtxdCvlhoX7uyjzSzC1MSbv+bvsHw6rwhaEkgRll8pliyiAu
 w/DdCuGB70FpO633fKMbE5tXdkK7gGvOvKkgjqe2rPRwBjg2Q0oV29N03YF85Ze+Yn
 FulzchkdknrYZ182eJ4oSZIl8MjOaSb6UPhQQLaw9UKX1CKNfcLXi9jpeWFOYDekZJ
 8kBqrE2WyVhWOQDS+I8/0IJrNIgql22AzdNFF/4u6QkFd29PC6sGJeGYVALrXGrT3Z
 wiAcTUAexsHww==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Mario Rugiero <mrugiero@gmail.com>
Date: Tue, 22 Dec 2026 09:39:41 +0100
Message-ID: <20261222083950.198742-12-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
References: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIg5hxlw4AZAbQgNL4xKCZfjFzgFqesvdTuU3kgJyYesCUitwM2dP+PBoT9uwatRVJNmbuXMhhOSrzkdtF9rPCXxGNNfAkUtOfIsL1NOj5m5nQwzk99V
 IrGBc+mK/+xWM0jzQ3i/3fPC0sG0rN0oHgNpDzp9ETMLufeMcZiWSIT2PLe81GODoPu+fZmZJwhNYjK9vPYx8ynT3escp9HK3+uPLN/erT1xIyZt7Ht0eKwB
 qszvElXJDv7oJuTDpfgSQA==
Subject: [Buildroot] [PATCH 12/16] package/ratpoison: fix build with GCC 15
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

GCC 15 defaults to C23, which the getopt implementation bundled with
ratpoison predates. When the C library does not define
__GNU_LIBRARY__, e.g. musl, getopt.h declares getopt() without a
prototype, which C23 treats as taking no arguments:

  ./getopt.h:108:12: error: conflicting types for 'getopt'; have 'int(void)'

getopt.c also uses old-style function definitions, which C23 removed.
Upstream has had no commit since 2021, so build with -std=gnu17 when
using GCC >= 15, as done for other packages.

Fixes:
https://autobuild.buildroot.org/results/368d6300fb094c90df7f85f0b42a231769d3f4bb

Assisted-by: Claude Code
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/ratpoison/ratpoison.mk | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/package/ratpoison/ratpoison.mk b/package/ratpoison/ratpoison.mk
index 27cca8499e..97b3113b94 100644
--- a/package/ratpoison/ratpoison.mk
+++ b/package/ratpoison/ratpoison.mk
@@ -18,6 +18,12 @@ RATPOISON_CONF_OPTS = \
 
 RATPOISON_DEPENDENCIES = xlib_libX11
 
+# The bundled getopt implementation predates C23: it declares getopt()
+# without a prototype and uses old-style function definitions
+ifeq ($(BR2_TOOLCHAIN_GCC_AT_LEAST_15),y)
+RATPOISON_CONF_ENV += CFLAGS="$(TARGET_CFLAGS) -std=gnu17"
+endif
+
 ifeq ($(BR2_PACKAGE_XLIB_LIBXRANDR),y)
 RATPOISON_DEPENDENCIES += xlib_libXrandr
 RATPOISON_CONF_OPTS += --with-xrandr
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
