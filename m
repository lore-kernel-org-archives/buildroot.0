Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61F02606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 16:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lD3Gsxwr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=dJhpDHAI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6041040606;
	Mon, 28 Dec 2026 16:10:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yFivSYLrEizT; Mon, 28 Dec 2026 16:10:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7A6DE4055D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798474220;
	b=nLe+62FLRRXcCSgf41/qWj5XLy28xWJkxaqp03hyOWaCid5ug+eeLAMkVERC2NxTIKi/
	 ydhljvqNVi/Jexcr4QMV6XOGxf15HYv2pR/8F2mc5vwNCiOnubwBwqk4hTVxLtDiqIpeV
	 bn6r2PgWIyuKfa40iAIFMguUtiL1jlKXk2PXQl3FvVvMdPCIgzBoJr1x7FJrn+0exDafV
	 j8RTEdoIs3M9fj/BC/Qd1ZV+Au48KG90MdVyKm0vzY/GjqQ6NBubuxItM3lhhLoX1Ogtc
	 tiN5GlGrGz01DXiUuEBWHxwLp6Z6MIR0yIrvJKP7x1SIXvNs0u9yzSnBimaCu6s/1XQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798474220;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=EcyRKIUeXCNi0fk9ZQ8AmRZ0kuhVM4dOwaLYl9QL1Eg=;
	b=PmNXB6mVPrJvHkdZtovLn0hoGD0EYCrWzczuG7qfRkb4yPau7uYQV9sF6H4VF2ea7EqI
	 Z7ThTAZPPx1HXwTpy/iMg01SGF8Hga9LrHa7u6L5tsknC+zjFUNO6A4WEiVVni2LQGd0D
	 1+Azf69SRo0vxYbCm5plsyPvwVeF0qGo45BAf2+SZQrez+G7q/557HOabAFNZvw9gHzHt
	 GdkJ04zAf3svYlv4t4riZtM1iT2K5mE1ZzI3smOPnyzl1VFZEFfqQiSeCAH6SGgrx3Vy3
	 uDPWn4ll+u/d9pYCoNWtKLFnl2/jg3fcMPGafHqoxpBLOt4QjnYA5m2LA2LVk19zoYg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798474220;
	bh=EcyRKIUeXCNi0fk9ZQ8AmRZ0kuhVM4dOwaLYl9QL1Eg=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=lD3Gsxwr7OlFcD6/AL39XkJ1Q9MK47PWqPIsmF0QJ/8n0YLOhEiJieT2ke21KiEFt
	 C8cjziKh5G4AsPx4gP2A8wXSrlPCV67qZoufpWLFQrI2ZQJY3Rsi4pCSZq4N0QjCzb
	 i4WRJjsfbdBZaZaFqeJ5LTAA9oYXxdtRG1ysrhoUBGnvwUGDZn2Am7otDQ5AmsRqvs
	 IbGuh9wcAG5sD1s3StSo/6i3uvAjA8vhro8fMAm6dXdFu9CtdXeCBVD6jfo+TETund
	 LxyptjV69EgcOjqvgEOlq2j3VC12/3OA3YTOKIxasvsUZBNSsGb5SfpqmKDOwFvxtT
	 zi5kZI1u7/fGg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7A6DE4055D;
	Mon, 28 Dec 2026 16:10:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5A921A0F
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:10:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4086160615
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:10:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bccT0w1kfG-4 for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 16:10:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 1111660601
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.132
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.132;
 helo=smtpdh18-1.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=dJhpDHAI
Received: from smtpdh18-1.aruba.it (smtpdh18-1.aruba.it [62.149.155.132])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1111660601
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:10:10 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id iDIWxLFIlFYYXiDIWxZmnC; Mon, 28 Dec 2026 17:10:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798474208; bh=qOVUbC+6k16kq+VdOwu3Nb4C2eAvY61lpy5cp3i+3Zo=;
 h=From:To:Subject:Date:MIME-Version;
 b=dJhpDHAIUGaWwth2ZDXMwChYbm+lnJI/F/6ENhGVOYVyJJ+3D6KYolzTuuQ1OkW/e
 1G04IGY8DuYxVyf4ncl5Q6VrDj8ZDq/OrIoNQ8hMTKduHU9DaxGt68+hpJj7JbtD62
 AgHTRoE5Tq1wk8dkUANdNK84a3S8/N02ExrHfm2qLL795eUQ9XXNVvGDhiq0zzOA7l
 JPbfRu3OICEM4tb4niq9E86oiCc1TtYWjbPNIiJtmt6kkLTeHycUS/ozutOa3nCQ1P
 IRBwurrLl160f8Gt1tadUGhLHRAqZLvSbhAM6MrW5mAwEo8OJibQnUdT/FOPw1d5n8
 TiMmdi83tbmHw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 28 Dec 2026 17:10:08 +0100
Message-ID: <20261228170951.1736486-03-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfELRpSMnhJO01lC18+wPyoY6K5E3hImi9lNmT1h7gTmDY+3k0R+U/mGGN32JD7x961Au7qY+90wqbhKzsj+ot3PvX01L0CRb6wuMIJHiUCEd68oZLdIB
 8c4NXYpdA/ue1ngYCkklQJlrsaM/vt5KFv9UTGNsIUq1q1uqrrRn9yboDg+0nDvpM9mgZjsheI+YfbNw0jpbBK3oD2phBl23Q9HtNogWBaeaH2oPuo27syB2
 3iFhwVKs6zniZPmWlZtBAeXdPMMlAQrLcN00oGMTpAA=
Subject: [Buildroot] [PATCH] package/libnvme: bump to version 1.17.1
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Bug fix release: accept space-separated EUI-64 sysfs attributes and drop
meson conditionals for versions older than the minimum required.

Release notes:
https://github.com/linux-nvme/libnvme/releases/tag/v1.17.1

Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/libnvme/libnvme.hash | 2 +-
 package/libnvme/libnvme.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/libnvme/libnvme.hash b/package/libnvme/libnvme.hash
index d01e094cf7..782c111006 100644
--- a/package/libnvme/libnvme.hash
+++ b/package/libnvme/libnvme.hash
@@ -1,3 +1,3 @@
 # Locally calculated sha256 checksums
-sha256  a73e9d3d14bbd7d9d5c79c6d470bf136e94c76d89ce2dfbc384945ad9467d8d0  libnvme-1.17.tar.gz
+sha256  4e935f8d23df7f4a77eec1d84b200ea862c051fc08c6981316d73b882e9689c2  libnvme-1.17.1.tar.gz
 sha256  dc626520dcd53a22f727af3ee42c770e56c97a64fe3adb063799d8ab032fe551  COPYING
diff --git a/package/libnvme/libnvme.mk b/package/libnvme/libnvme.mk
index 619f169ef6..52f44c6cf7 100644
--- a/package/libnvme/libnvme.mk
+++ b/package/libnvme/libnvme.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-LIBNVME_VERSION = 1.17
+LIBNVME_VERSION = 1.17.1
 LIBNVME_SITE = $(call github,linux-nvme,libnvme,v$(LIBNVME_VERSION))
 LIBNVME_LICENSE = LGPL-2.1
 LIBNVME_LICENSE_FILES = COPYING
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
