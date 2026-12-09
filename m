Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24EC3606A338
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 13:30:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jwYrU8oX
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E94984047E;
	Wed,  9 Dec 2026 13:30:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nG-lh4hh_c_e; Wed,  9 Dec 2026 13:30:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 339D540497
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796823011;
	b=JLEd7IxjMFT/hFux/1UF2P1XOR5cH84fFmjva6X4++ca0QHMzb5F0Xn5uwBCmPtEyAvu
	 ShB8FcWDHD3dk2fYN1K5sZobJ3QCaPS2tDbNGWOhuUMUwKR0pQgnGoeBUZ+TOLSxZO1WR
	 Qq55Vxs0IvlugZQz2hUse6DJlnGoF48twsD1f1mBb6j+3J0CYUKImQmLyQ/v6T6tRFG7Z
	 0rcCeq7Wh6kQTiczSLumOYDBgaGTOBrYVWZmU2TIvQIcAk6TiigzijH2FAKdJgGaViWkk
	 AzT2Vv8LrznvoYfo+ImFtQiAjuUWZs1R6Ibstoon0EQe3jgvuZlMq7I8FGidTfebZDQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796823011;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Date:Message-ID:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Ct/PdjSvbptGDueogYgU9erDnkDE0AHGfzECq/TkRgM=;
	b=VzBktWcuFURh3Qa6tNFSN4IYE6xEdEGQYR3hrMdvNM+b1ZnEQCUODmybTXOvk6lw3T+m
	 H2d8p/d/9CdBLmb9o4byx9LuxntDxNVE8SLNiYJMzs3WhR7iI3Dt05dzxkqK8OSRaP4o+
	 F2naxNqqUhRC2SuRhUa6Iyx03AyhTEi7ebRlKrme+svhRzJuztszptooCz/4+reNO6CaK
	 uR/gKnH0PlU0lVWLjmuoGzHsQw2ybqz5P4pwu24iiY6l/IOUboonSt3Z7oMEmmrF0bJuP
	 AbSJb/mRzlgSo7OEknJ29ITOi92b90d5E8yaz/7mNzN01kNxnJU3xi9jyUkENINk3kA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796823011;
	bh=Ct/PdjSvbptGDueogYgU9erDnkDE0AHGfzECq/TkRgM=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:From;
	b=jwYrU8oX6Lt1+UdrvIPWpRmaSm9UNDnd9qMvJYx3PZvjGClf42Q5G3QC+SXQqNmeW
	 xReG2R1qKkq+EpuemzCOU2sAt80/mKbWE4VN1xpq9SDBoN/uT0AptJ2F1tWXnmLpWi
	 6vx+ZsNVocZYDveVDfr4luJXGA6v0ClUeMkVUA5fz4+7L9tV8OLFNXiNjqYqUdcgcB
	 Xw93b9WlclTCZ/dGFPnoz69Bqx5it3vvuiZ0t2XO+6A7/cSgn/U3xi4Z7m3p5/0EfS
	 EmTpikvVnA3hzyVNtR+nLIotYp6baWZoTU8vO0Bg/01zk04JCrf6sGIWainhoFt2do
	 FGbKTXwEmxG3w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 339D540497;
	Wed,  9 Dec 2026 13:30:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0DF82372
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 13:30:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E7F0860877
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 13:30:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 68ALlVAYJEfc for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 13:30:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 42BCC6085A
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 42BCC6085A
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 13:30:08 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id BB3C92C821B4
 for <buildroot@buildroot.org>; Wed, 09 Dec 2026 14:30:06 +0100 (CET)
To: buildroot@buildroot.org
Date: Wed,  9 Dec 2026 14:29:52 +0100
Message-ID: <20261209132954.1096396-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/gst1-rtsp-server: drop libcgroup
 dependency
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

libcgroup is only used in example code which we don't build.

Fixes: baa771466406 ("package/gst1-rtsp-server: disable examples and tests")
Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>
---
 package/gstreamer1/gst1-rtsp-server/gst1-rtsp-server.mk | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/package/gstreamer1/gst1-rtsp-server/gst1-rtsp-server.mk b/package/gstreamer1/gst1-rtsp-server/gst1-rtsp-server.mk
index 58b7c30dc5..ba4cf2c867 100644
--- a/package/gstreamer1/gst1-rtsp-server/gst1-rtsp-server.mk
+++ b/package/gstreamer1/gst1-rtsp-server/gst1-rtsp-server.mk
@@ -35,10 +35,6 @@ else
 GST1_RTSP_SERVER_CONF_OPTS += -Dintrospection=disabled
 endif
 
-ifeq ($(BR2_PACKAGE_LIBCGROUP),y)
-GST1_RTSP_SERVER_DEPENDENCIES += libcgroup
-endif
-
 ifeq ($(BR2_PACKAGE_GST1_PLUGINS_BAD),y)
 GST1_RTSP_SERVER_DEPENDENCIES += gst1-plugins-bad
 endif
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
