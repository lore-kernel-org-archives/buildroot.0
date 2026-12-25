Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67522606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 10:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=I51RMYvP;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=FPIN0mc7
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A19A340A77;
	Fri, 25 Dec 2026 10:21:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VIydccMnlIlG; Fri, 25 Dec 2026 10:21:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E1F9E406D8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798194078;
	b=RYfP/qvyvZO3nj6zRcgQ3qZ+EMGnyn1H84k7OC+2APcR31j+QTloCBm5ayI2g6HxY8FE
	 1iyb8U91rs2LG3kz9Ya9x2/ZO0A60wZzrvs11R1AUCeqwMjBck+L6RQr72NQYTkRbAuke
	 kx7/2p884myjZI3HUPE2gfxOyTHEuXTy5ZrqbK4Qn2PIeTIa4C7LHkIg8XZy3R+bTCkWJ
	 70TP8CUS10LAeGY8RT0rQraZAltrBFo9YRaEGUHjJgmeEXRSUDgGDPXEhq9uKbkIVBNNO
	 uNWwbq+fyfUzEo1X2MtqmUJ2C8i7H+hrrOR5WPlGJZQJu3sr7xmY3Njc1ZFYjySYf0w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798194078;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=aqBiqHK/TZqy2vzAF4f8t3A38TzoJmCXdCbSqZjW13A=;
	b=qmNOootFo1m0mUJSkernRy7Xl38T/nSE4Ps0kJBW5fJIAW59A7PJUTGZjKvoVRRbPjxg
	 NUGxLxOO4XSfN0xGkjMSWvmJ9W+NOwSSPYFRI4oJ3r8RXGMg+uSdq9umEyWr8oaGv14QA
	 nmEAUVdQq/o/Jn/7+P87wH5hTtqsYUgcV8VCQb8s5SucSCQirUgncMLLtnkLPSjJjcE+k
	 YOTC38LV2PnL4QhbzoK+BfmGwoB1bSlh9JsfvMvbaMfWEo+e2b++4Sdzvsnl20++6yW7I
	 RFLJ/bsJo3LKu2/+tMFCxz/2O2YMPrbN3//y3er25eiqFC0yd74I/s7Qc6vdD4XyM4g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798194078;
	bh=aqBiqHK/TZqy2vzAF4f8t3A38TzoJmCXdCbSqZjW13A=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=I51RMYvPfx6cmECuH1+xTD9fTOlXPEFoM7noru4gP/I2R8i8fTs60X/mYPcivfm/A
	 7UN1k7ZST3AWbE3jFRR7Dcr2yPJR7mq6i6wwO9I+kl+3Vmfb1ofjwcJIlsZXqacuWi
	 hUrV8XPkF76NszbY//wecfe9yj15IaAO1TJFsVgbjM26Ek0CKC43tRB0W+Cyx741CD
	 ekwsF1oXcBmgQfUtyVh5hjrcKDIqF4Q/MNKa2T4/AahldyiPNOU0YAYCHs6gk01H4+
	 VoW5BHDELOPSt6U/0czt0Cvi3raKaYLFvO8RzKK8eCIIaFPdHArZn/NkPI1QGVWLsJ
	 K3SfFqiiVaXxg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E1F9E406D8;
	Fri, 25 Dec 2026 10:21:17 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3D813345
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 10:21:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3AEF880DFA
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 10:21:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h0llwFC1p2ze for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 10:21:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 21AEF80DEC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=FPIN0mc7
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 21AEF80DEC
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 10:21:13 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h2QAxvmm7ct6mh2QAxEiYX; Fri, 25 Dec 2026 11:21:10 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798194070; bh=KGRF6sQAd7SKuqOIcBcaw7ZKnhZ9fAIqp3tchtYEOVE=;
 h=From:To:Subject:Date:MIME-Version;
 b=FPIN0mc7fMfHChU9kPiEdYaj8TcUq3lPUG3FSH7qkGqrCsiCC2YRvCA8vRhhGe6WN
 dUkOVZK3ZPyKPhbsn8npny+l2XqN7iENtDiPD1go5wu8HuIIB6y0wrOiPq8rQD2Pao
 dUOja273+UP1YgVF8/KhI9pJdhzJ4oI/Re+3fX+GTQkqJsZG5SOw7xl4aoDbxcOtlz
 p6hJUkHfbCGSDj/ZtlIO5hQ13N+mVJMP4U6ik78lwlGuEUAeZsmzUbyBqeuTDRc2AO
 vnVe35kSrt3NIV8e/Th52WXQevszKkVv9KgXMi0aIwApYllmTC+Bq3kM16/ds5URzK
 Agx4IutmKtFuQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Fri, 25 Dec 2026 11:20:37 +0100
Message-ID: <20261225102048.829656-3-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225102048.829656-1-giulio.benetti@benettiengineering.com>
References: <20261225102048.829656-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIQ6aAdEW+NtZswSmCpmvR+hZaXwRkV6gxTxFbMgbJoCbFayVdJGNNd862zziSNuhsKHsEJsd1+plksAvgCnNwiJ2O8QBNn2kcB8cdP/vOPGKp2AVSqK
 3aIas568oPTwkAufZpZYxxWToO1gOXDqIXjEDKqEW0SmDEfzV6+yy5oP7b8//xKLZpKbOfsjFVoOiskzrzhcKbApGFh+y0RZoqluI2Nxy/XS7ebFs9iEiOBh
 4Szj1+Rpj96A1F2SkOLH9PPsl1jRcmqvaZRRFjGXvvXiOgQ3qyuXiCspe1c2Nj+v
Subject: [Buildroot] [PATCH 03/10] package/lsb-release-minimal: propagate
 coreutils dependencies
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Without BusyBox, lsb-release-minimal selects coreutils and the
util-linux binaries. Both require an MMU and coreutils also needs wchar.
Selecting it without wchar breaks the build in gnulib's wcrtomb
replacement.

Keep lsb-release-minimal available when BusyBox supplies the applets.

Fixes:
https://autobuild.buildroot.org/results/7b2f8c9f137f8fa5d5b27e1105d86e284a75b8e3

Fixes: dda14242c8b5 ("package/lsb-release-minimal: new package")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/lsb-release-minimal/Config.in | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/package/lsb-release-minimal/Config.in b/package/lsb-release-minimal/Config.in
index 9e8da4d447..f47273604a 100644
--- a/package/lsb-release-minimal/Config.in
+++ b/package/lsb-release-minimal/Config.in
@@ -1,5 +1,7 @@
 config BR2_PACKAGE_LSB_RELEASE_MINIMAL
 	bool "lsb-release-minimal"
+	depends on BR2_PACKAGE_BUSYBOX || BR2_USE_MMU # coreutils, util-linux binaries
+	depends on BR2_PACKAGE_BUSYBOX || BR2_USE_WCHAR # coreutils
 	select BR2_PACKAGE_COREUTILS if !BR2_PACKAGE_BUSYBOX # runtime (cat, cut, tr)
 	select BR2_PACKAGE_UTIL_LINUX if !BR2_PACKAGE_BUSYBOX
 	select BR2_PACKAGE_UTIL_LINUX_BINARIES if !BR2_PACKAGE_BUSYBOX # runtime (getopt)
@@ -7,3 +9,7 @@ config BR2_PACKAGE_LSB_RELEASE_MINIMAL
 	  Minimal fake lsb-release that uses os-release.
 
 	  https://codeberg.org/gioele/lsb-release-minimal
+
+comment "lsb-release-minimal needs a toolchain w/ wchar"
+	depends on !BR2_PACKAGE_BUSYBOX && BR2_USE_MMU
+	depends on !BR2_USE_WCHAR
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
