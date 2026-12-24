Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8162D606A31F
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 00:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bPvLEQ+f;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=NwJiw0V9
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5E7D560BB9;
	Thu, 24 Dec 2026 00:05:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xyfqBa43b7DC; Thu, 24 Dec 2026 00:05:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7E27D60BC6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798070758;
	b=cwKs//OyRToVO6IE3qV7pXr04hB9g7lK4MFbn4R1AsKhDua8CByhQUkt99aw6UovxE/E
	 83N6vZ23yf0Gl5fnmRkauolHd/18Qg9AAmRaZoneUeRMsRStTdt3vy54tPJ4VSDULUOkd
	 eb0Gsfc9NdLO83ZrnKcH4TQjfoy1rUXx/4yptWijS5v4Hwra/wGSwmYzweZkehEb9bwLr
	 aU9MCgEDTCGx6gCYzdOPOfD3Ms8IBBDKCx5dqKSOPGcDtDcpIJUWxZ5AKUK/GQRh26XkZ
	 2h/JnRpIbwRmqNsSZgWMOuQisOIwErCwV0J3Xi9qokDE6la3E7j1tlNsDNTAbjFeXgA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798070758;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=wIoSLWb+QohTUuiYcEjJ3PcQ4TbvvMOJa3XX92dz5vU=;
	b=VDmNat0km+5kTDOq/N5qbkWiNAMRyTOfv3CemuDT/lKgWffYHKhrpk7eLiUWzhuhmgJB
	 6+OjjXRU8tI4ku0qnX2N+phOzsVoqJ05ntvj0SI86C+9Z7xHLcKt+1WFcxZuZI/1k14BN
	 l/6V8CI1D9Oc4W/5o+nPu6+zhRzvOcaXZFuJSXhIJ5rWZFsn0tnRDMxU4QGkiy0NMgGq2
	 HE2QyuWPqAwIPh/3iTBZ+YWJj7hkDUGSKzbiFoYIT5/obDeqabxqvZ0YrCutzvSUJ+uS7
	 PkjY1vMWvNxB4p6JbpeFGxCAf74KZO+5xHrHhjRlj8mpr/TbWd6o1RTx3bdU/icuN4A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798070758;
	bh=wIoSLWb+QohTUuiYcEjJ3PcQ4TbvvMOJa3XX92dz5vU=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bPvLEQ+fDMgzPZ+Puo/6o+16kj449LHlwYCrTuThSm2ShrI4fqZwmTOESu9Tb2Lnv
	 hn00m0h+ASHhjVB0TWvjn31sM4i+mJzCJsdsAXmBRIrtZXVihhQUkm8LV4LeqBF3Oc
	 /5KkQW0NI+eRfhblB8RBAS2t8kHYYZ6RRJOmHCjI7PWxeEusq9qpNDp0Jo1VSy2/32
	 +fX/nRrTl6zwFFx6PCN0ZRUrq7Mppy1GHwE79cXmgwl295twK/wPiLl8fteUeGtLtn
	 ijathtNzRdjefdDx41r7UkmY8wg/hPJJeibCLabHzqhM3sO+edH/AgIQBjbKzrJZLG
	 h8JCBjKptDnZw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7E27D60BC6;
	Thu, 24 Dec 2026 00:05:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C6FC42A8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:05:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B88BF400FF
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:05:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eeb-_D_Vlf2S for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 00:05:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 961484008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.102;
 helo=smtpcmd02102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=NwJiw0V9
Received: from smtpcmd02102.aruba.it (smtpcmd02102.aruba.it [62.149.158.102])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 961484008F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:05:54 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gWL9xqBNJkTaPgWLCxQvGa; Thu, 24 Dec 2026 01:05:54 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798070754; bh=5TunRngCqCcddJWSLKtbG6wbyd1rQJCmNkuuX0isLYM=;
 h=From:To:Subject:Date:MIME-Version;
 b=NwJiw0V9p+4AlYNTggO97dXvK7MHn+vllQgCV4zpUlIdZUdk5V5B0CEBzvrr4fctf
 TJaiHhGZlzpxxJYM0StXotC3lGF6jIlBzsVVPOMQJ586lLhivdHgErKJwUO7YX8CMu
 NOcQ/xmrAWxM0gA/SaoANT1rkU2c63/i5w78S54PiF6W5Q4syuN6IGJA2qKijHSbok
 tAcE0HocAkCzluuNAnPkTHD4mdbcNiiWQpa+A4trZOzrrrzsagnoszYGDOu75JcJuV
 QsflgAl4AiP/hCq7yDYGNPOPsZpdFBlhwEaDdKsYXWUjkghTypTU834/GcOk3CxnjK
 4p5TavxLZSOLw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Matt Flax <flatmax@flatmax.org>
Date: Thu, 24 Dec 2026 01:05:43 +0100
Message-ID: <b0859f0881d69aa1bbb125e970e2e1541d349050.1798070684.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <f5362e8da78003abbb8f03bd3c475f4ff821194a.1798070684.git.giulio.benetti@benettiengineering.com>
References: <f5362e8da78003abbb8f03bd3c475f4ff821194a.1798070684.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLisPmQzolvJXOVK0kCsbPZviwJJ3nLgrJt3eWPl2DFjXNuYGTg0IERCkGSIYzwXT1kn6rnk1dM/1bTaMMRBtjHx5JSOP3GBm3OAq3tA9XHp0vaQ6oS/
 19X6b7ZqBNbNd9FTqOxPYbKTBC4KUy1aqSYpFZ8O+KOBKk/ECrohoGQjny77dKcfpqOoYdBTj3ZMwaPvlRh4Q6OxpPCguVl0tTuj/wHlkhzeHzMwaNR5C+s/
 /b2G/w8Eyt0AiBqnUwRs5rJ9JKY3RWK+IiOuvflL0vWXFhpkHSAgDjuYs4Zvev87
Subject: [Buildroot] [PATCH 08/10] package/gtkiostream: fix JACK build with
 musl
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

On musl, NULL expands to nullptr in C++. Casting it to int in
Thread::running() fails on 64-bit targets when compiling
JackPortMonitor.C.

Compare the thread handle with zero as the GLib implementation already
does. This also matches the value used to clear the pthread handle.

Fixes:
https://autobuild.buildroot.org/results/237c9251a263525928532ffb161ea12c09a6484e

Fixes: fab48302865e ("package/gtkiostream: new package")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...02-Thread.H-compare-thread-with-zero.patch | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 package/gtkiostream/0002-Thread.H-compare-thread-with-zero.patch

diff --git a/package/gtkiostream/0002-Thread.H-compare-thread-with-zero.patch b/package/gtkiostream/0002-Thread.H-compare-thread-with-zero.patch
new file mode 100644
index 0000000000..514f1aa5b5
--- /dev/null
+++ b/package/gtkiostream/0002-Thread.H-compare-thread-with-zero.patch
@@ -0,0 +1,27 @@
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Subject: [PATCH] Thread.H: compare the thread handle with zero
+
+In C++ musl defines NULL as nullptr. Casting it to int fails on
+64-bit targets when building the JACK backend.
+
+The pthread code already clears the thread handle by assigning zero.
+Use the same comparison as the GLib implementation.
+
+Upstream: https://github.com/flatmax/gtkiostream/pull/26
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+diff --git a/include/Thread.H b/include/Thread.H
+--- a/include/Thread.H
++++ b/include/Thread.H
+@@ -255,11 +255,7 @@
+     \return true if running, false if stopped.
+     */
+     bool running() {
+-#ifndef USE_GLIB_THREADS
+-        return thread!=(int)NULL;
+-#else
+         return thread!=0;
+-#endif
+     }
+ };
+ 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
